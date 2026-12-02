# Product

<!-- impeccable:product-schema 1 -->

## Platform

web

(A native macOS app, built from the same engine and catalog, ships alongside the website. The landing page and web app are `WealthDesk/web/`; the Mac app is `WealthDesk/Sources/`.)

## Users

Financial advisors who use SimplyWealth live, in a meeting, with a client sitting across from them. The advisor works in Advisor Mode (calculators, market brief, stock research) and turns the screen toward the client for Client Mode, a set of plain-language questions with sliders and charts. Secondary audience: the client, who sees only Client Mode and needs to understand it without jargon.

## Product Purpose

Show clients what changes when the numbers change: what saving more adds up to, when claiming Social Security pays off, what a market drop does to a mix. Success is an advisor answering a "what if" on the spot, in a form the client actually follows, and the client leaving the meeting understanding their own trade-off.

## Positioning

- Independent and educational. It illustrates hypotheticals; it never recommends, predicts returns, or tells anyone what to do.
- Transparent: every calculator shows its formula, assumptions and sources, and the math is checked against an independent audit.
- Private by construction: no accounts, no analytics, nothing typed is stored or sent. It is not a CRM and asks for no personal details.
- Not affiliated with or endorsed by Morgan Stanley or any other firm.

## Operating Context

- Used in client meetings on a laptop or shared screen, and while preparing for them.
- Advisor flow: Market Brief → Calculators / Stock research → Present to client, which carries the advisor's numbers into the matching Client Mode tool.
- Client Mode has eight questions: How much could I save? · Am I on track for retirement? · When should I claim Social Security? · What if markets fall? · Compare two plans · Taxes & purchasing power · Market brief · Going on Medicare.
- Market data (RoRo Composite, Treasury yields, quotes) is delayed or latest published, rebuilt each weekday after the US close.

## Capabilities and Constraints

- 116 calculators across growth, retirement, portfolio and risk, tax, Medicare, fees, stocks and bonds, statistics and economics.
- RoRo Composite: a risk-on / risk-off score from −100 to +100 across three horizons, from 60 public series (FRED: 18; Yahoo Finance: 42 delayed closes). Not a forecast; not validated as a predictor of returns.
- Live at www.simplywealth.website (static site on Vercel; the app is `app.html`, the landing page is the site root). wealthdesk-app.vercel.app redirects there and must keep working.
- No user data leaves the browser except a ticker symbol typed into Stock research.
- Feedback goes to an anonymous Google Form; no contact email is published.

## Brand Commitments

- Name: SimplyWealth (one word, capital S and W). The internal code name WealthDesk stays in folder and module names only.
- Tagline: "Built for advisors. Simple for clients." Headline in use: "Show clients what changes."
- Voice: plain, factual, specific numbers; no hype, no "it's not X, it's Y" constructions.
- Every surface carries the disclaimer: educational illustrations, not investment, tax or legal advice; independent, not affiliated with Morgan Stanley; don't enter real client information unless the firm has approved the tool.

## Evidence on Hand

- Real product: the live app, its screenshots (`WealthDesk/web/media/*.jpg`) and two films (`WealthDesk/videos/SimplyWealth_ProductFilm_4K.mp4`, `SimplyWealth_Walkthrough_4K.mp4`; a 1080p walkthrough and poster in `WealthDesk/web/media/`).
- The accuracy audit (`WealthDesk/docs/ACCURACY_AUDIT.md`): 116 calculators, about 2,000 cases, 0 failures.
- No testimonials, customer names, usage numbers, pricing or press. The owner chose not to mention early usage. Do not fabricate any of these.

## Product Principles

1. Show the change, not a verdict: every surface makes a trade-off visible and leaves the decision with the advisor and client.
2. The math is inspectable: formulas, assumptions and sources are always one click away.
3. Nothing about the client leaves the room.
4. Built for the meeting: fast to a useful answer, readable across a desk, calm under scrutiny.
5. Say only what is true and checked.
