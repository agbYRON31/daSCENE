---
name: SimplyWealth
description: Built for advisors. Simple for clients. A ruled paper ledger where the client's questions are set in Caslon and every live answer is inked in green.
colors:
  paper: "#efede6"
  paper-raised: "#f7f6f2"
  ink: "#1b1b18"
  ink-secondary: "#57564f"
  ink-faint: "#5f5d55"
  hairline: "rgba(60, 50, 20, 0.16)"
  ledger-green: "#1e5a3e"
  ledger-green-deep: "#17482f"
  on-green: "#ffffff"
  selection: "rgba(30, 90, 62, 0.2)"
  dark-paper: "#1a1a19"
  dark-paper-raised: "#232322"
  dark-ink: "#f2f2f2"
  dark-ink-secondary: "#b4b3ad"
  dark-ink-faint: "#9c9b95"
  dark-hairline: "rgba(255, 255, 255, 0.12)"
  dark-green-fill: "#2a7a57"
  dark-green-text: "#6fcfa2"
  dark-selection: "rgba(111, 207, 162, 0.25)"
typography:
  display:
    fontFamily: "Libre Caslon Text, New York, ui-serif, Georgia, serif"
    fontSize: "clamp(38px, 4.2vw, 54px)"
    fontWeight: 400
    lineHeight: 1.06
    letterSpacing: "-0.015em"
  headline:
    fontFamily: "Libre Caslon Text, New York, ui-serif, Georgia, serif"
    fontSize: "clamp(28px, 3vw, 38px)"
    fontWeight: 400
    lineHeight: 1.12
    letterSpacing: "-0.01em"
  question:
    fontFamily: "Libre Caslon Text, New York, ui-serif, Georgia, serif"
    fontSize: "clamp(22px, 2.2vw, 31px)"
    fontWeight: 400
    lineHeight: 1.18
    letterSpacing: "-0.005em"
  figure:
    fontFamily: "Libre Caslon Text, New York, ui-serif, Georgia, serif"
    fontSize: "26px"
    fontWeight: 400
    lineHeight: 1
    fontFeature: "tnum, lnum"
  formula:
    fontFamily: "Libre Caslon Text, New York, ui-serif, Georgia, serif"
    fontSize: "17px"
    fontWeight: 400
    lineHeight: 1.4
    fontFeature: "lnum"
  wordmark:
    fontFamily: "Libre Caslon Text, New York, ui-serif, Georgia, serif"
    fontSize: "22px"
    fontWeight: 400
    lineHeight: 1
  lede:
    fontFamily: "Source Sans 3, -apple-system, BlinkMacSystemFont, Segoe UI, system-ui, sans-serif"
    fontSize: "18px"
    fontWeight: 400
    lineHeight: 1.55
  body:
    fontFamily: "Source Sans 3, -apple-system, BlinkMacSystemFont, Segoe UI, system-ui, sans-serif"
    fontSize: "17px"
    fontWeight: 400
    lineHeight: 1.55
  answer:
    fontFamily: "Source Sans 3, -apple-system, BlinkMacSystemFont, Segoe UI, system-ui, sans-serif"
    fontSize: "15px"
    fontWeight: 400
    lineHeight: 1.55
    fontFeature: "tnum, lnum"
  label:
    fontFamily: "Source Sans 3, -apple-system, BlinkMacSystemFont, Segoe UI, system-ui, sans-serif"
    fontSize: "13.5px"
    fontWeight: 400
    lineHeight: 1.55
  tag:
    fontFamily: "Source Sans 3, -apple-system, BlinkMacSystemFont, Segoe UI, system-ui, sans-serif"
    fontSize: "11.5px"
    fontWeight: 400
    letterSpacing: "0.04em"
  button:
    fontFamily: "Source Sans 3, -apple-system, BlinkMacSystemFont, Segoe UI, system-ui, sans-serif"
    fontSize: "16px"
    fontWeight: 600
    lineHeight: 1
rounded:
  media: "2px"
  control: "3px"
spacing:
  xs: "8px"
  sm: "12px"
  md: "16px"
  lg: "24px"
  gutter: "clamp(16px, 4vw, 56px)"
  section: "clamp(48px, 7vw, 80px)"
  container: "1240px"
components:
  button-primary:
    backgroundColor: "{colors.ledger-green}"
    textColor: "{colors.on-green}"
    typography: "{typography.button}"
    rounded: "{rounded.control}"
    padding: "14px 22px"
  button-primary-hover:
    backgroundColor: "{colors.ledger-green-deep}"
    textColor: "{colors.on-green}"
  button-ghost:
    backgroundColor: "{colors.paper}"
    textColor: "{colors.ink}"
    typography: "{typography.button}"
    rounded: "{rounded.control}"
    padding: "14px 22px"
  button-ghost-small:
    backgroundColor: "{colors.paper}"
    textColor: "{colors.ink}"
    rounded: "{rounded.control}"
    padding: "10px 16px"
  header:
    backgroundColor: "{colors.paper}"
    textColor: "{colors.ink}"
    height: "64px"
  question-row:
    textColor: "{colors.ink}"
    typography: "{typography.question}"
    padding: "15px 2px"
  question-row-hover:
    textColor: "{colors.ledger-green}"
  sample-answer:
    textColor: "{colors.ledger-green}"
    typography: "{typography.answer}"
    width: "minmax(180px, 250px)"
  ledger-row:
    textColor: "{colors.ink}"
    typography: "{typography.body}"
    padding: "16px 0"
  ledger-total:
    textColor: "{colors.ledger-green}"
    typography: "{typography.figure}"
  footer:
    textColor: "{colors.ink-faint}"
    typography: "{typography.label}"
    padding: "28px 0 48px"
---

# Design System: SimplyWealth

## Overview

**Creative North Star: "The Ruled Ledger"**

SimplyWealth is set like a well-kept ledger on warm paper. Questions and figures are written in a book face, Libre Caslon Text, at regular weight; everything that explains, labels or instructs is in Source Sans 3. Structure comes from lines, not boxes: a 2px ink rule opens every list, and hairlines close each row. The single colour is a deep ledger green, and it marks only what is live: a link, a computed answer, the primary action, a total.

The public pages (landing, privacy, terms) are flat and unboxed. Depth is never simulated; grouping comes from rules, measure and alignment. Figures are typeset, not decorated: tabular, lining numerals, right-aligned in a fixed column so a reader can scan totals the way they would on a statement. Density is calm, with one idea per row and generous row padding (15–16px) between hairlines.

The app workspace (`app.html`, styled from `styles.css`) shares the palette, the fonts and the green, and carries a quieter macOS-derived dialect for working controls: segmented controls, a toolbar, flat bordered panels at 4px corners. Client Mode returns to the ledger voice, with Caslon answer heads at 40–44px.

**Key Characteristics:**
- Warm paper ground, near-black ink, one green for anything live.
- Caslon for questions, headings and figures; Source Sans for everything else.
- A 2px ink rule opens each list; 1px hairlines separate rows.
- Square-ish corners (2–3px) and no shadows on public pages.
- Numbers in tabular lining figures, right-aligned in a fixed column.
- Light and dark themes from the same token names; dark follows the system unless `data-theme` pins it.

## Colors

A two-ink palette on warm paper: near-black for reading, deep green for anything that is live, computed or actionable.

### Primary
- **Ledger Green** (`ledger-green`): The only accent. Primary button fill, links, sample answers in the question index, the worked-calculation total, focus rings, the favicon. In dark mode it splits in two: **Dark Green Fill** (`dark-green-fill`) for button fills, and **Dark Green Text** (`dark-green-text`), a lifted mint, for green words on dark paper so they stay readable.
- **Ledger Green Deep** (`ledger-green-deep`): Primary button hover in both themes.

### Neutral
- **Paper** (`paper` / `dark-paper`): Page ground everywhere. Warm, slightly yellowed in light; a near-neutral charcoal in dark.
- **Raised Paper** (`paper-raised` / `dark-paper-raised`): The app's content pane; reserved on the landing page.
- **Ink** (`ink` / `dark-ink`): Body text, questions, headings, the 2px opening rules (`--rule` equals ink).
- **Ink Secondary** (`ink-secondary` / `dark-ink-secondary`): Lede, section paragraphs, ledger descriptions, formulas.
- **Ink Faint** (`ink-faint` / `dark-ink-faint`): Column labels, the `sample` tag, the trust line, footer. Still passes 4.5:1 on paper.
- **Hairline** (`hairline` / `dark-hairline`): Every 1px row and section divider, the header underline, the ghost button border.
- **Selection** (`selection` / `dark-selection`): Text selection tint, a translucent green.

### Named Rules
**The Live Ink Rule.** Green means live: something you can click, or a number the app computed. Static prose, headings and labels are never green.

**The One Accent Rule.** There is no secondary or tertiary brand colour. The app's status colours (red, orange, blue, a brighter green) exist only for chart and state signals inside the workspace, never on public pages.

## Typography

**Display Font:** Libre Caslon Text 400, self-hosted (with New York, ui-serif, Georgia)
**Body Font:** Source Sans 3, variable 200–900, self-hosted (with -apple-system, Segoe UI, system-ui)

**Character:** A bookish old-style serif for the questions a client would ask out loud and for the figures that answer them, paired with a plain, open humanist sans for the explanation. The serif is only ever used at weight 400; emphasis comes from size, not bold.

### Hierarchy
- **Display** (400, clamp 38–54px, 1.06, -0.015em, `text-wrap: balance`): The landing headline only, wrapping to about four lines in a 400px column.
- **Headline** (400, clamp 28–38px, 1.12, -0.01em, max 22ch): Section heads on public pages.
- **Question** (400, clamp 22–31px, 1.18, -0.005em): Each client question in the question index.
- **Figure** (400, 26px, line-height 1, tabular lining): Values in the worked ledger; the total steps up to 34px in green.
- **Formula** (400, 17px, 1.4, lining, `sup` at 0.7em): The written-out calculation beside each figure.
- **Wordmark** (400, 22px; 20–21px on legal pages and the app): The name in Caslon, no logo mark.
- **Lede** (400, 18px, 1.55, max 34ch, ink secondary): The two-sentence intro under the headline.
- **Body** (400, 17px, 1.55, max 62ch): All running text on public pages. The app workspace runs at 15px/1.45.
- **Answer** (400, 15px, tabular lining, green, right-aligned): Sample answers in the question index.
- **Label** (400, 13.5px, ink faint, sentence case): Column heads over a ruled list ("Client questions" / "Sample answers"), notes under it, the footer.
- **Tag** (400, 11.5px, 0.04em, ink faint, lowercase): The `sample` marker after a computed figure.

### Named Rules
**The Spoken-Question Rule.** Anything phrased the way a client would say it, or any figure that answers it, is set in Caslon. Instructions, labels and buttons are Source Sans.

**The Regular-Weight Serif Rule.** Caslon is never bolded. Hierarchy comes from the clamp sizes above; only Source Sans takes weight 600 (buttons, ledger terms).

**The Lining Figures Rule.** Every computed number uses `font-variant-numeric: tabular-nums lining-nums`, so columns align and old-style figures never appear in data.

## Layout

A single centred container (1240px max) with a fluid side gutter (clamp 16–56px). The first viewport is a two-column grid: a fixed reading column of 300–400px on the left, the question index filling the right, with a clamp 40–88px gap. Below it, full-width bands are separated by a hairline and padded at clamp 48–80px top and bottom.

Rows inside ruled lists use a grid of text plus a fixed right column for values: 180–250px for sample answers, 160px for ledger figures, 240px for ledger terms. The gap between columns is 24px throughout. Legal pages use a narrower 760px column with a 24px gutter (16px under 480px).

Responsive behaviour is two steps. At 900px every two-column band stacks to one column, the worked ledger moves its formula onto a second line, and measures are released. At 560px question rows stack (answer below question, left-aligned, slide disabled), and primary buttons go full width.

## Elevation & Depth

Public pages are completely flat: no box-shadows, no gradients, no layered surfaces. Hierarchy is built from rule weight (2px ink opens a list, 1px hairline divides) and from type size. The one framed object, the walkthrough video, gets a 1px outline in a translucent edge colour, not a shadow.

The app workspace uses two small shadows for working controls only, carried over from its macOS styling:

### Shadow Vocabulary
- **Control lift** (`box-shadow: 0 1px 2px rgba(0,0,0,.12), 0 0 0 .5px rgba(0,0,0,.06)`; dark `0 1px 2px rgba(0,0,0,.5), 0 0 0 .5px rgba(255,255,255,.08)`): The selected segment of a segmented control and the workspace's small toolbar buttons.
- **Menu** (`box-shadow: 0 8px 28px rgba(0,0,0,.22), 0 0 0 .5px var(--hair)`): Dropdown menus that float over content.

### Named Rules
**The Rules-Not-Boxes Rule.** Content is grouped by ruled lines, never by shadowed or filled cards. Where the app needs a container, it is a flat 1px bordered panel (4px corners, no shadow).

## Shapes

Corners are nearly square: 3px on buttons, 2px on media. The app's panels sit at 4px. Nothing is pill-shaped on public pages. Lines carry the structure: horizontal rules span the full column, never vertical dividers. Icons are inline SVG line strokes (1.6 stroke, round caps), used sparingly, such as the arrow in the primary button.

## Components

### Buttons
Quiet and solid, more a stamped label than a pill.
- **Shape:** near-square corners (3px).
- **Primary:** ledger green fill, white text, Source Sans 600 16px, 14px × 22px padding, optional 16px trailing arrow at an 8px gap. Hover deepens to ledger green deep. One per view, for the action the page is about.
- **Ghost:** paper ground, ink text, 1px hairline border; hover turns the border to ink. Used for the second action and for "Open Advisor Mode" in the header.
- **Small:** 10px × 16px, 15px text, for header placement.
- **Focus:** a 2px green outline at 3px offset, from the global `:focus-visible` rule.

### Header
A 64px bar with a hairline underneath: the Caslon wordmark left, one small ghost button right. No navigation menu. Legal pages use a 60px version.

### Question Index (signature component)
An unnumbered list under a 2px ink rule, headed by two faint sentence-case column labels. Each row is a single link: the client's question in Caslon on the left, a green computed sample answer in a fixed right column, followed by a faint `sample` tag when the figure is a sample. Rows are separated by hairlines and padded 15px × 2px.
- **Hover / focus:** the question turns green over 0.25s and the answer slides 6px toward it over 0.35s, both on `cubic-bezier(.16, 1, .3, 1)`. The slide stays inside the rule. Focus draws the outline inside the row (-2px offset).
- **Narrow:** under 560px the answer drops under the question, left-aligned, with no slide.
- **Reduced motion:** colour change only, no transitions.
- The order carries no meaning, so rows carry no numerals.

### Worked Calculation Ledger
A definition list opened by a 2px ink rule and a faint label row. Each row has three columns: a plain-language term, the formula written out in Caslon secondary ink, and the value in Caslon at 26px, right-aligned. The total row closes with a 2px ink rule, takes a 600-weight term, and sets its value at 34px in green. A short assumptions note sits beneath at 15px.

### Privacy Ledger
The same ruled list in two columns: a 600-weight term in a 240px column, a secondary-ink description up to 62ch. Under 900px the term sits above its description with a 4px gap.

### Footer Disclaimer
A hairline, then faint 13.5px paragraphs at a 70ch measure carrying the required disclaimer, and a link row in ink separated by middle dots. Required on every surface.

### Inputs / Navigation (app workspace)
The app uses a segmented control (fill-2 track, 7px corners, selected segment raised with the control lift) and a source-list sidebar on a slightly darker paper. Category navigation is a ruled list (hairline per row), not icon tiles.

## Do's and Don'ts

### Do:
- **Do** open every list or table with a 2px ink rule and separate its rows with 1px hairlines.
- **Do** set client questions, section heads and computed figures in Libre Caslon Text at weight 400.
- **Do** keep green for live things only: links, computed answers, totals, the primary button, focus.
- **Do** right-align figures in a fixed column with tabular lining numerals.
- **Do** label every sample figure as a sample, with the faint lowercase `sample` tag or a column label.
- **Do** define both themes from the same token names, with a separate lighter green for text on dark paper.
- **Do** use the house easing `cubic-bezier(.16, 1, .3, 1)` for state motion and drop it under `prefers-reduced-motion`.
- **Do** carry the disclaimer footer on every surface.

### Don't:
- **Don't** put shadows, gradients or filled cards on public pages; group with rules and spacing.
- **Don't** bold Caslon or use it for buttons, labels or instructions.
- **Don't** round corners beyond 3px on public pages, and never use pill buttons there.
- **Don't** introduce a second accent colour; status colours stay inside app charts and states.
- **Don't** use uppercase, letter-spaced labels above headings; column labels are sentence case at 13.5px.
- **Don't** use old-style or proportional figures in any computed value.
