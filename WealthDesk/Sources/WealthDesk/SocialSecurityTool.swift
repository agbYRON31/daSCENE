import Charts
import SwiftUI
import WealthCore

/// "When should I claim Social Security?": the monthly benefit at every claiming age from 62 to 70 and, for a
/// second age, the lifetime totals and the age where waiting catches up. Every benefit comes from the audited
/// ss_claiming calculator; the catch-up age and the benefits given up come from ss_breakeven. Ages are whole
/// years here (Advisor Mode's calculator also takes months). Mirrors socialSecurityTool() in web/app.js.
struct SocialSecurityTool: View {
    @EnvironmentObject var state: AppState
    static let key = "client.ss"

    static let fields: [ClientField] = [
        .init(id: "b", label: "Year you were born", range: 1943...2000, step: 1),
        .init(id: "pia", label: "Monthly benefit at full retirement age", range: 0...6000, step: 10),
        .init(id: "c", label: "Claim at age", range: 62...70, step: 1),
        .init(id: "cm", label: "…and months", range: 0...11, step: 1, blank: "0"),
    ]
    static let compareField = ClientField(id: "c2", label: "Compare with age", range: 62...70, step: 1)

    struct Pair { let early: ClientCalc; let eAge: Int; let late: ClientCalc; let lAge: Int; let be: ClientCalc? }

    /// The benefit at the typed claiming age, or at `age` (whole years either way).
    static func run(_ state: AppState, age: Int? = nil) -> ClientCalc? {
        state.clientRun(key, "ss_claiming", fields, overrides: age.map { ["c": String($0), "cm": "0"] } ?? ["cm": "0"])
    }

    static func compareAge(_ state: AppState) -> Int? {
        guard let v = try? Engine.parseNumber(state.clientRaw(key, "c2"), percent: false), v >= 62, v <= 70 else { return nil }
        return Int(v.rounded())
    }

    /// The typed age and the comparison age, earlier first, with the break-even between them.
    static func pair(_ state: AppState) -> Pair? {
        guard let c = run(state), c.ok, let age2 = compareAge(state), let age1 = Int(c.inputs["c"] ?? "") , age1 != age2,
              let k = run(state, age: age2), k.ok else { return nil }
        let (early, eAge, late, lAge) = age1 < age2 ? (c, age1, k, age2) : (k, age2, c, age1)
        let be = state.clientRun("client.ss.be", "ss_breakeven", [], overrides: [
            "e": String(eAge), "a1": String(early.v(0)), "l": String(lAge), "a2": String(late.v(0))])
        return Pair(early: early, eAge: eAge, late: late, lAge: lAge, be: be)
    }

    /// 80.37 → "80 and 4 months"; 67 → "67".
    static func ageWords(_ x: Double) -> String {
        var y = Int((x + 1e-9).rounded(.down)), m = Int(((x - Double(y)) * 12).rounded())
        if m == 12 { y += 1; m = 0 }
        return m == 0 ? "\(y)" : "\(y) and \(m) month\(m == 1 ? "" : "s")"
    }

    /// 60 → "5 years"; 26 → "2 years and 2 months".
    static func monthsWords(_ mo: Double) -> String {
        let total = Int(mo.rounded()), y = total / 12, m = total % 12
        return [y > 0 ? "\(y) year\(y == 1 ? "" : "s")" : "", m > 0 ? "\(m) month\(m == 1 ? "" : "s")" : ""]
            .filter { !$0.isEmpty }.joined(separator: " and ")
    }

    private func field(_ id: String) -> ClientField { Self.fields.first { $0.id == id }! }

    var body: some View {
        let key = Self.key
        let c = Self.run(state)
        ToolLayout(question: ClientSpec.title(.socialSecurity), eyebrow: true) {
            VStack(alignment: .leading, spacing: 0) {
                Rectangle().fill(Color.wealthInk).frame(height: 1)
                SliderBox(key: key, field: field("b"), unit: "")
                MoneyBox(key: key, id: "pia", label: "Monthly benefit at full retirement age", suffix: "/ mo")
                Text("It's on the Social Security statement, at ssa.gov/myaccount.")
                    .font(.callout).foregroundStyle(.secondary).padding(.top, 8)
                SliderBox(key: key, field: field("c"), unit: "yrs")
                SliderBox(key: key, field: Self.compareField, unit: "yrs")
            }
        } results: {
            if let c, c.ok {
                answer(c)
            } else {
                Text("Type in your numbers to see the answer.").font(.wealthAnswer(40)).foregroundStyle(Color.wealthInk)
                    .fixedSize(horizontal: false, vertical: true)
                NeedsInput(calc: c)
                Button("Use an example: born 1962, $2,400 at full retirement age, 62 or 70") {
                    for (k, v) in ["b": "1962", "pia": "2,400", "c": "62", "c2": "70"] { state.setClient(key, k, v) }
                }
            }
        }
    }

    struct Bar: Identifiable { let id: Int; let benefit: Double }
    struct Point: Identifiable { let id = UUID(); let age: Int; let total: Double; let series: String }

    @ViewBuilder private func answer(_ c: ClientCalc) -> some View {
        let age1 = Int(c.inputs["c"] ?? "") ?? 0
        let born = c.inputs["b"] ?? ""
        let fra = c.v(2)
        let pia = (try? Engine.parseNumber(c.inputs["pia"] ?? "", percent: false)) ?? 0
        let bars: [Bar] = (62...70).compactMap { a in
            guard let r = Self.run(state, age: a), r.ok else { return nil }
            return Bar(id: a, benefit: r.v(0))
        }
        let age2 = Self.compareAge(state)
        let p = Self.pair(state)
        let bold = { (s: String) in Text(s).fontWeight(.semibold).foregroundColor(Color.wealthInk) }
        let when = c.v(3) < 0 ? "before" : (c.v(3) > 0 ? "after" : "at")
        let sub: Text = Text("That's ") + bold(Format.percent(c.v(1))) + Text(" of the ") + bold(Usd.whole(pia))
            + Text(" full benefit, which starts at ") + bold(Self.ageWords(fra)) + Text(" for someone born in \(born)")
            + Text(when == "at" ? "." : ", so \(age1) is \(Self.monthsWords(abs(c.v(3)))) \(when) it.")
        VStack(alignment: .leading, spacing: 6) {
            Text("Claiming at \(age1) would pay about \(Usd.whole(c.v(0))) a month.").font(.wealthAnswer(40))
                .foregroundStyle(Color.wealthInk).fixedSize(horizontal: false, vertical: true)
                .accessibilityAddTraits(.isHeader)
            sub.font(.system(size: 18)).foregroundStyle(.secondary).fixedSize(horizontal: false, vertical: true).frame(maxWidth: 600, alignment: .leading)
        }
        ChartCard(title: "Monthly benefit by claiming age",
                  note: "Each bar is the monthly benefit for claiming at that age. Full retirement age for someone born in \(born) is \(Self.ageWords(fra)). Claiming later never pays more after 70.") {
            Chart(bars) { b in
                BarMark(x: .value("Claiming age", String(b.id)), y: .value("Monthly benefit", b.benefit))
                    .foregroundStyle(b.id == age1 ? Color.wealthAccent : (b.id == age2 ? Color.orange : Color.wealthAccent.opacity(0.28)))
            }
            .chartYAxis { moneyAxis() }
            .chartXAxisLabel("Claiming age")
            .frame(height: 220)
        }
        if let p {
            compare(p, age1: age1, bold: bold)
        } else if age2 == nil {
            Text("Choose an age to compare with to see the total collected over a lifetime and where waiting catches up.")
                .font(.callout).foregroundStyle(.secondary).fixedSize(horizontal: false, vertical: true)
        }
        SocialSecurityMethod(calcs: [c] + ((p?.be?.ok ?? false) ? [p!.be!] : []))
    }

    @ViewBuilder private func compare(_ p: Pair, age1: Int, bold: (String) -> Text) -> some View {
        let total = { (r: ClientCalc, start: Int, age: Int) in r.v(0) * 12 * Double(max(0, age - start)) }
        let even = (p.be?.ok ?? false) ? p.be!.v(0) : Double.nan
        let forgone = (p.be?.ok ?? false) ? p.be!.v(1) : p.early.v(0) * 12 * Double(p.lAge - p.eAge)
        let eName = "Claim at \(p.eAge)", lName = "Claim at \(p.lAge)"
        let points = (62...95).flatMap { a in
            [Point(age: a, total: total(p.early, p.eAge, a), series: eName), Point(age: a, total: total(p.late, p.lAge, a), series: lName)]
        }
        (Text("Waiting until \(p.lAge) instead of \(p.eAge) pays ") + bold(Usd.whole(p.late.v(0) - p.early.v(0)))
            + Text(" more a month. It gives up ") + bold(Usd.whole(forgone))
            + Text(" of checks first, and catches up in total at about age ") + bold(even.isNaN ? "—" : Self.ageWords(even)) + Text("."))
            .font(.system(size: 18)).foregroundStyle(.secondary).fixedSize(horizontal: false, vertical: true).frame(maxWidth: 600, alignment: .leading)
        ChartCard(title: "Total collected by age",
                  note: "Total benefits received by each age, before taxes and without cost-of-living raises. Where the lines cross, both choices have paid the same; past that age the later claim has paid more in total, before it the earlier one has.") {
            Chart {
                ForEach(points) { pt in
                    LineMark(x: .value("Age", pt.age), y: .value("Total", pt.total))
                        .foregroundStyle(by: .value("Choice", pt.series))
                        .lineStyle(StrokeStyle(lineWidth: 2.5))
                }
                if !even.isNaN {
                    RuleMark(x: .value("Even", even))
                        .foregroundStyle(Color.secondary)
                        .lineStyle(StrokeStyle(lineWidth: 1, dash: [3, 3]))
                        .annotation(position: .top, alignment: .leading) { Text("Even").font(.caption).foregroundStyle(.secondary) }
                }
            }
            .chartForegroundStyleScale([eName: p.eAge == age1 ? Color.wealthAccent : Color.orange,
                                        lName: p.lAge == age1 ? Color.wealthAccent : Color.orange])
            .chartYAxis { moneyAxis() }
            .chartXAxisLabel("Age")
            .chartXScale(domain: 62...95)
            .frame(height: 280)
        }
        PlainSection(title: "Total collected by age", note: nil) {
            VStack(alignment: .leading, spacing: 0) {
                HStack {
                    Text("By age"); Spacer()
                    Text(eName).frame(width: 140, alignment: .trailing); Text(lName).frame(width: 140, alignment: .trailing)
                }
                .font(.system(size: 13, weight: .semibold)).foregroundStyle(.secondary).padding(.vertical, 6)
                .overlay(alignment: .bottom) { Rectangle().fill(Color.wealthInk).frame(height: 1) }
                ForEach([75, 80, 85, 90, 95], id: \.self) { a in
                    let x = total(p.early, p.eAge, a), y = total(p.late, p.lAge, a)
                    HStack {
                        Text("\(a)"); Spacer()
                        Text(Usd.whole(x)).fontWeight(x > y ? .semibold : .regular).frame(width: 140, alignment: .trailing)
                        Text(Usd.whole(y)).fontWeight(y > x ? .semibold : .regular).frame(width: 140, alignment: .trailing)
                    }
                    .font(.system(size: 16)).monospacedDigit().padding(.vertical, 9)
                    .overlay(alignment: .bottom) { Rectangle().fill(Color.wealthRule).frame(height: 1) }
                }
            }
        }
    }
}

/// "What this leaves out, and how it's calculated", folded away at the end.
struct SocialSecurityMethod: View {
    let calcs: [ClientCalc]
    @State private var open = false

    var body: some View {
        DisclosureGroup(isExpanded: $open) {
            VStack(alignment: .leading, spacing: 14) {
                Text("Amounts are in today's dollars: cost-of-living raises would lift every one of them. Not included: taxes on benefits, the Medicare premium taken out of each check, the earnings test that holds back benefits for people still working before full retirement age, and spousal and survivor benefits, which can change the picture for married couples. Social Security rounds each check down to the dollar.")
                    .font(.callout).foregroundStyle(.secondary).fixedSize(horizontal: false, vertical: true)
                HowItWorks(calcs: calcs)
            }
            .padding(.top, 8)
        } label: {
            Text("What this leaves out, and how it's calculated").font(.system(size: 14, weight: .semibold)).foregroundStyle(.secondary)
        }
        .padding(.top, 10)
        .overlay(alignment: .top) { Rectangle().fill(Color.wealthRule).frame(height: 1) }
    }
}
