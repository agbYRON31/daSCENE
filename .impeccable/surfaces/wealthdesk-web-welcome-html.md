---
version: 1
slug: "wealthdesk-web-welcome-html"
primary_target: "WealthDesk/web/welcome.html"
related_targets: []
---

# Landing page (www.simplywealth.website root, `WealthDesk/web/welcome.html`)

Mode: Persuade. Audience: financial advisors deciding whether to try SimplyWealth in a client meeting. Action: Try a client scenario (opens How much could I save? with labeled sample numbers); secondary: Open Advisor Mode. Proof on hand: the live tools themselves, real computed sample figures, the one-minute walkthrough, the audit (116 calculators, about 2,000 cases, 0 failures). No testimonials or usage claims. Constraints: keep the established world (paper ground, deep green, Libre Caslon display, Source Sans text, flat, near-square corners, ruled lines); keep the privacy, feedback and disclaimer content; every figure shown is computed by the app and labeled as sample numbers.

## Direction contract

THESIS: The page is the index of conversations a client brings to the table. It refuses the category default of a headline over a product screenshot and a row of feature cards.

OWN-WORLD: Warm paper ground, deep green ink for anything live, near-black Libre Caslon for every question, Source Sans for everything else, hairline rules, a 2px ink rule opening each list, square corners, no shadows, no cards.

STORY: A visitor sees the eight questions their clients really ask, notices each already has a computed answer, believes the tool can answer them live in a meeting, and clicks one to try it.

FIRST VIEWPORT: Left column 400px: the headline (wraps to four lines at that measure), a two-sentence lede, Try a client scenario, a trust line. Right column: the eight questions, each phrased as the client asks it, set at up to 31px Libre Caslon in an unnumbered ruled list under a 2px ink rule (the order carries no meaning, so no numerals), each with a green answer in a fixed right column: seven computed from sample numbers and tagged "sample", and the markets row, which describes rather than shows the latest published reading (a static page would go stale) and is tagged "latest"; every row links into its tool. Open Advisor Mode sits in the header.

FORM: The client's questions, position 4 of 7 on my ordered list; seed:95b10805c72a4424.

FINISH: unreviewed and undocumented is unfinished; this build ends with the finish review, the verdict, DESIGN.md, and every shipping raster carrying its provenance

Signature interaction: hovering or focusing a question turns it green and slides its sample answer 6px toward it, staying inside the rule; the row is the link.

BUILD NOTE: The recorded build path is comp-first, but no reference-capable image generation was available, so this build was code-led from the chosen decision-page sketch (`.impeccable/mocks/decision/questions.html`), which serves as the critique reference. The user was told and proceeded by choosing that sketch.
