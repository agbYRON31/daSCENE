# SimplyWealth 2.0

A native macOS app for financial education and illustration. Independent software: not affiliated with, endorsed by, or approved by Morgan Stanley or any other firm.

- **Client Mode:** eight plain-language tools (savings growth, retirement, when to claim Social Security, what if markets fall, comparing two plans, taxes and purchasing power, the market brief, and going on Medicare).
- **Advisor Mode:** four destinations. **Market Brief** (the landing page: the RoRo Composite's overall reading, as-of date and three horizon scores, with factors, history and methodology one click deeper), **Stock research** (one ticker: overview, financials, valuation and filings tabs), **Calculators** (116 calculators with formulas, assumptions, Excel equivalents and sources; most-used first, everyday math folded away, all searchable) and **Client Mode**. Retirement, portfolio stress, growth and Social Security claiming calculators have **Present to client**, which opens the matching Client Mode tool with the same numbers. Tools: Treasury yields and quotes, a scientific calculator, session scenarios and history.
- **Privacy by design:** calculators open blank. Typed numbers live in memory only and are erased on quit. Nothing typed is ever transmitted. Scenario files (optionally AES-256 password-protected) and PDF reports are written only when the user chooses, where they choose. The app is sandboxed: network client access and user-selected files only.
- **Accuracy:** every calculator is independently audited (`docs/ACCURACY_AUDIT.md`), and the shipped engine is checked against the reference on every build (`wdcheck`).

Documents: `docs/QA_REPORT.md` (what was tested, what wasn't), `docs/ACCURACY_AUDIT.md`, `docs/DATA_SOURCES.md`, `docs/INSTALL.txt`.

## Build

Requires only the Xcode Command Line Tools (Swift 5.9+), macOS 13+.

```bash
./build_app.sh            # audit, universal build, self-tests, sandboxed signing, dist/SimplyWealth.app + .dmg + .zip
open "dist/SimplyWealth.app"
```

During development: `swift run WealthDesk` (app) and `swift run wdcheck` (self-test).

## Web version (Windows, Linux, phones)

`web/` is a browser version for people without a Mac. The site opens on a landing page (`welcome.html`, built as `index.html`) with the one-minute walkthrough; the app itself is `app.html` (`index.html` in the source), laid out like the Mac app: the start screen, Advisor Mode (sidebar, 101 calculators listed, with 15 classroom ones such as Okun's law left out of the list and search but still reachable by link, Calculator, Markets, RoRo Composite, session scenarios and history) and Client Mode. It reads the same `catalog.json` and `taxdata.json`, and `web/engine.js` is a line-by-line port of `Sources/WealthCore`.

How it's checked:

| Check | What it proves |
| --- | --- |
| `web/check.mjs` | The web `wdcheck`: every catalog example matches its Python-computed expected value (Monte Carlo included: same SplitMix64 stream), plus parser and IRS bracket checks. |
| `web/parity.mjs` | Thousands of generated inputs per run across all 116 calculators (variations, every input style, invalid and edge-case entries) give the same field errors, rule errors, outputs and tables as the Swift engine (`swift run wdparity`). |
| `web/scenario-check.mjs` | Scenario files, plain and password-protected, open both ways between the web and the app. |

Browsers can't reach Yahoo, FRED or Treasury.gov directly, so RoRo and Markets on the web come from a scheduled build: each weekday after the US close, GitHub Actions runs the app's own engine (`roro fetch/build/meta/markets`) on a Mac runner and publishes the results with the site. The Mac app still fetches live and lets you add watchlist symbols. PDF reports use the browser's print dialog. Preferences (favorites, tax year, calculator mode) are kept in the browser; calculator inputs are memory-only and gone when the tab closes.

```bash
web/build.sh                  # self-test, then assemble dist/web
web/build.sh --full           # also parity, scenario interop, live RoRo and Markets data (needs Swift)
web/build.sh --full --serve   # then serve at http://localhost:8765
```

Pushing to `main` (or the weekday schedule) publishes it to GitHub Pages (`.github/workflows/wealthdesk-web.yml`).

## Stock research

One ticker at a time, facts and history only (no ratings, targets or recommendations).

- **Numbers:** `web/stock.js` (web), `Sources/WealthCore/Stock.swift` (Mac) and `tools/stock_reference.py` (an independent reference that spells out every rule) are checked against each other on saved public data in `Tests/stock_fixtures` by `node web/stock-check.mjs` (which also checks figures read straight from the 10-Ks and 10-Qs). Refresh the fixtures with `python3 tools/stock_fixtures.py`.
- **Chart studies:** 50- and 200-day moving averages, Bollinger bands (20 days, 2 standard deviations), Fibonacci retracement levels over the range shown, and 14-day RSI (Wilder). Computed identically in `web/stock.js`, `Stock.swift` (`ChartStudies`) and the Python reference, and checked against a published RSI worked example.
- **Data:** prices, dividends and splits from Yahoo's chart feed; financial statements (XBRL company facts) and the filing list from SEC EDGAR; SPY stands in for the S&P 500.
- **Lookup service:** browsers can't read those feeds, so the web version asks `api/stock.mjs`, a Vercel function at the repo root (GitHub Pages calls the Vercel one). The Mac app fetches prices from Yahoo itself and SEC data through the same service. The SEC asks automated tools to name a contact: set `SEC_CONTACT` in the Vercel project's environment variables; without it, the ticker list (and so fundamentals) is unavailable and only price data shows. Only the symbol is sent; nothing is stored or logged.
- **Local preview with the lookup:** `web/build.sh && node web/dev-server.mjs` (port 8766). Without `SEC_CONTACT` it offers just the fixture companies.

## How it fits together

| Piece | What it does |
| --- | --- |
| `tools/build_catalog.py` | **Single source of every calculator.** Defines fields, formulas, Excel templates, text, and computes each expected answer with an independent Python implementation. Writes `Resources/catalog.json`. |
| `Resources/taxdata.json` | Federal figures by tax year (currently 2026 and 2027): brackets, deductions, LTCG/NIIT thresholds, 401(k)/IRA limits, RMD table, estate/gift, each with its IRS sources and verification date. |
| `Sources/WealthCore` | Formula language (parser/evaluator), finance functions, tax lookups, projections (retirement timeline, Monte Carlo), input parsing, Excel grid export. |
| `Sources/WealthDesk` | SwiftUI app: sidebar + search, calculator view, charts, scenarios, history, menu-bar extra, pin-on-top, export/import. |
| `Sources/wdcheck` | Self-test: Swift must reproduce every Python-computed expected value, plus IRS bracket, RoRo-vs-Python parity, parser, calculator and market-data checks (381 checks). |

## RoRo port and parity

`Sources/WealthCore/RoRo` is a line-by-line port of `config.py`, `data.py` and `engine.py`, including pandas semantics (business-day alignment, forward-fill limits, `pct_change`, rolling windows, `ewm(adjust=True)`, banker's rounding).

`wdcheck` checks the port against the original Python engine. It runs both on a fixed data snapshot (`Tests/roro_fixture`, 2020–Jun 2026) as of two dates, and every value in the dashboard model must match the expected JSON the Python engine produced (`Tests/roro_expected*.json`). During the port the two engines also matched exactly on live data as of 15 dates from 2002 to 2026.

To change the model, edit `RoRoConfig.swift`, mirror the change in `tools/roro_reference/config.py`, and regenerate the expected files:

```bash
python3 -m venv .venv && .venv/bin/pip install pandas numpy
.venv/bin/python tools/roro_reference/py_model.py tools/roro_reference Tests/roro_fixture Tests/roro_expected.json
```

(`truncate.py` makes the 2022-06-16 snapshot; `compare.py` diffs two model files; `swift run roro fetch|build` is the Swift CLI.)

## Medicare

Five Advisor calculators in the **Medicare** category, plus the **Going on Medicare** Client Mode page:

- **Medicare premiums and IRMAA:** Part B and the Part D income surcharge for a modified AGI from two years earlier, per person and for the household, and the income room before the next tier.
- **IRMAA check for a Roth conversion or sale:** whether one-time income moves premiums into a higher tier two years later. The Roth conversion and capital gains calculators also show this as an extra output.
- **Medicare late-enrollment penalties:** Part B (10% per full 12 months) and Part D (1% of the national base beneficiary premium per month), each rounded to the nearest $0.10 as Medicare does.
- **HSA contributions when Medicare starts:** the six-month retroactive Part A rule and the prorated HSA limit, with any excess and the 6% excise tax.
- **Additional Medicare tax (0.9%):** Form 8959's wage and self-employment calculation against employer withholding.

The figures live in `taxdata.json` under each year's table (`medicare`, `hsa`, `addlMedicare`), from CMS's 2026 and 2027 premium fact sheets, CMS's Part D base beneficiary premium releases ($38.99 for 2026, $41.33 for 2027), IRS Rev. Procs. 2025-19 and 2026-24 (HSA limits) and the Form 8959 instructions. The selected tax year is also the premium year. `tools/audit.py` checks every case against CMS's printed rows and Medicare.gov's worked examples, and `wdcheck` checks both years' printed rows.

## Social Security

**Social Security benefit by claiming age** (Advisor) and **When should I claim Social Security?** (Client Mode) turn the benefit at full retirement age from the SSA statement into the monthly benefit at any claiming age from 62 to 70, using SSA's rules for people born in 1943 or later: full retirement age 66, rising two months a year to 67 for those born in 1960 or later; 5/9 of 1% less for each of the first 36 months early and 5/12 of 1% for each month beyond; 2/3 of 1% more for each month of delay, up to 70. The client page charts the benefit at every age, and, for a second age, the total collected by each age and where waiting catches up (from the existing break-even calculator). `tools/audit.py` counts the rules month by month and checks SSA's printed percentages at 62 and 70 for every birth year. Amounts are in today's dollars; taxes, the earnings test, the Medicare premium and spousal or survivor benefits aren't included.

## Tax data and the IRS

Every figure in `taxdata.json` was checked against the IRS documents listed in its `sources` on its `verifiedOn` date:

- **2026:** Rev. Proc. 2025-32, Notice 2025-67, Pub. 590-B App. B, and the IRS NIIT page.
- **2027:** Rev. Proc. 2026-35 (IR-2026-133, Nov 5, 2026) and Notice 2026-66 (IR-2026-136, Nov 12, 2026: 401(k) $25,500, catch-up $8,500, ages 60–63 $11,750; IRA $7,500, catch-up $1,100).

Each year also carries the AMT exemption, phase-out threshold (50% phase-out rate) and 28% breakpoint from its Rev. Proc.

`wdcheck` checks the bracket tables against the IRS's printed base amounts ("$206,583.50 plus 37%…") for every year and filing status, and the AMT figures against the printed threshold and complete-phaseout amounts.

**At launch** (at most once a day, toggle in Settings) the app reads the IRS.gov newsroom and inflation-adjustment pages. If the IRS has published a newer tax year or newer 401(k)/IRA limits than `taxdata.json` contains, it warns on every tax calculator and in Settings. To update:

1. Add a table for the new year from the new Rev. Proc. and retirement-limit notice, with `sources` and `verifiedOn`.
2. Add that year's base amounts and AMT amounts to the IRS checks in `Sources/wdcheck/main.swift`.
3. Run `./build_app.sh`.

The tax year defaults to the current calendar year. You can pick another year on any tax calculator or in Settings.

## Adding a calculator

1. Add a `calc(...)` entry in `tools/build_catalog.py` (example inputs are required: they become the self-test).
2. `./build_app.sh`. If the Swift and Python implementations disagree, the build stops.

Formula language: `+ - * / ^`, comparisons, `if(c,a,b)`, element-wise list math, and `fv pv pmt nper rate npv irr bondprice bondytm macdur bondconvexity min max abs sqrt ln exp floor ceil sum count avg sumproduct topsum median var sd cov corr dw normcdf norminv tcdf tinv fcdf binompmf binomcdf nan pi`, plus the scientific functions above plus tax-table lookups (`incometax margrate bracketroom stddeduction amtexemption amttax ltcgtax niitthreshold niitrate rmdfactor limit401k limitira giftexclusion estateexemption estaterate statetax statemarg stategaintax`).

## Data and privacy

Preferences only (no calculator inputs) are stored in the app's sandbox container. The only network calls are the Markets page (Treasury.gov and Yahoo Finance), the RoRo page (FRED and Yahoo), both on open or Refresh, Stock research (the looked-up symbol to Yahoo and to SimplyWealth's lookup service for SEC data, only when you look one up), and the daily IRS.gov check for newer tax figures; sources open in the browser only when clicked. Calculations only, not investment, tax or legal advice.
