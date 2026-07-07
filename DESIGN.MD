---
version: alpha
name: warm-editorial-design-system
description: A warm, editorial minimalism built on a near-black espresso ink against pure white, lifted by a single metallic gold accent and a soft parchment-cream surface. Chrome all but disappears — no bright colors, no gradients, no loud shadows — so that gold reads as genuinely precious because it is the only saturated color anywhere in the system. Corners are gently rounded rather than sharp or fully pill-shaped, type is confident and slightly condensed at display sizes, and every surface change (ink → white → cream) does the work that borders and shadows do in louder systems. Designed to work identically as a native app UI and as a marketing landing page — the same tokens describe a button, a card, a hero section, or a pricing table.

colors:
  ink: "#1F1A13"
  ink-soft: "#3A332A"
  ink-muted: "#6B6255"
  canvas: "#ffffff"
  parchment: "#F4EFE3"
  parchment-deep: "#EAE2D0"
  gold: "#A37E36"
  gold-soft: "#C6A667"
  gold-tint-10: "rgba(163, 126, 54, 0.10)"
  gold-tint-16: "rgba(163, 126, 54, 0.16)"
  hairline: "#E7E1D4"
  hairline-on-dark: "rgba(255, 255, 255, 0.14)"
  success: "#4B6C4F"
  warning: "#A37E36"
  error: "#9C4A3C"
  overlay-scrim: "rgba(31, 26, 19, 0.55)"

typography:
  display-hero:
    fontFamily: "serif-display, 'Playfair Display', Georgia, serif"
    fontSize: 56px
    fontWeight: 600
    lineHeight: 1.08
    letterSpacing: -0.4px
  display-lg:
    fontFamily: "serif-display, 'Playfair Display', Georgia, serif"
    fontSize: 40px
    fontWeight: 600
    lineHeight: 1.15
    letterSpacing: -0.2px
  h1:
    fontFamily: "sans-editorial, 'Inter', -apple-system, sans-serif"
    fontSize: 30px
    fontWeight: 600
    lineHeight: 1.2
    letterSpacing: -0.2px
  h2:
    fontFamily: "sans-editorial, 'Inter', -apple-system, sans-serif"
    fontSize: 24px
    fontWeight: 600
    lineHeight: 1.28
    letterSpacing: -0.1px
  h3:
    fontFamily: "sans-editorial, 'Inter', -apple-system, sans-serif"
    fontSize: 19px
    fontWeight: 600
    lineHeight: 1.3
    letterSpacing: 0
  lead:
    fontFamily: "sans-editorial, 'Inter', -apple-system, sans-serif"
    fontSize: 20px
    fontWeight: 400
    lineHeight: 1.5
    letterSpacing: 0
  body:
    fontFamily: "sans-editorial, 'Inter', -apple-system, sans-serif"
    fontSize: 16px
    fontWeight: 400
    lineHeight: 1.6
    letterSpacing: 0
  body-sm:
    fontFamily: "sans-editorial, 'Inter', -apple-system, sans-serif"
    fontSize: 14px
    fontWeight: 400
    lineHeight: 1.55
    letterSpacing: 0
  label:
    fontFamily: "sans-editorial, 'Inter', -apple-system, sans-serif"
    fontSize: 13px
    fontWeight: 600
    lineHeight: 1.3
    letterSpacing: 0.6px
    textTransform: uppercase
  caption:
    fontFamily: "sans-editorial, 'Inter', -apple-system, sans-serif"
    fontSize: 12px
    fontWeight: 400
    lineHeight: 1.4
    letterSpacing: 0.1px
  button-label:
    fontFamily: "sans-editorial, 'Inter', -apple-system, sans-serif"
    fontSize: 15px
    fontWeight: 600
    lineHeight: 1.2
    letterSpacing: 0.2px
  stat-display:
    fontFamily: "sans-editorial, 'Inter', -apple-system, sans-serif"
    fontSize: 34px
    fontWeight: 700
    lineHeight: 1.1
    letterSpacing: -0.2px

rounded:
  none: 0px
  xs: 6px
  sm: 10px
  md: 14px
  lg: 20px
  xl: 28px
  pill: 9999px
  full: 9999px

spacing:
  xxs: 4px
  xs: 8px
  sm: 12px
  md: 16px
  lg: 24px
  xl: 32px
  xxl: 48px
  section: 96px

components:
  button-primary:
    backgroundColor: "{colors.ink}"
    textColor: "{colors.canvas}"
    typography: "{typography.button-label}"
    rounded: "{rounded.pill}"
    padding: 14px 28px
  button-primary-active:
    backgroundColor: "{colors.ink-soft}"
    textColor: "{colors.canvas}"
    rounded: "{rounded.pill}"
  button-gold:
    backgroundColor: "{colors.gold}"
    textColor: "{colors.canvas}"
    typography: "{typography.button-label}"
    rounded: "{rounded.pill}"
    padding: 14px 28px
  button-secondary:
    backgroundColor: "transparent"
    textColor: "{colors.ink}"
    typography: "{typography.button-label}"
    rounded: "{rounded.pill}"
    borderWidth: 1px
    borderColor: "{colors.ink}"
    padding: 13px 27px
  button-on-dark:
    backgroundColor: "{colors.canvas}"
    textColor: "{colors.ink}"
    typography: "{typography.button-label}"
    rounded: "{rounded.pill}"
    padding: 14px 28px
  button-ghost:
    backgroundColor: "transparent"
    textColor: "{colors.gold}"
    typography: "{typography.button-label}"
    padding: 8px 0
  text-link:
    backgroundColor: transparent
    textColor: "{colors.gold}"
    typography: "{typography.body}"
    underline: on-hover-only
  input-field:
    backgroundColor: "{colors.canvas}"
    textColor: "{colors.ink}"
    typography: "{typography.body}"
    rounded: "{rounded.sm}"
    borderWidth: 1px
    borderColor: "{colors.hairline}"
    padding: 14px 16px
  input-field-focus:
    borderColor: "{colors.gold}"
    borderWidth: 1.5px
  card-surface:
    backgroundColor: "{colors.canvas}"
    textColor: "{colors.ink}"
    rounded: "{rounded.md}"
    borderWidth: 1px
    borderColor: "{colors.hairline}"
    padding: 24px
    shadow: "0 1px 2px rgba(31,26,19,0.04), 0 8px 24px rgba(31,26,19,0.04)"
  card-parchment:
    backgroundColor: "{colors.parchment}"
    textColor: "{colors.ink}"
    rounded: "{rounded.lg}"
    padding: 32px
  card-dark-feature:
    backgroundColor: "{colors.ink}"
    textColor: "{colors.canvas}"
    rounded: "{rounded.lg}"
    padding: 40px
  badge-gold:
    backgroundColor: "{colors.gold-tint-16}"
    textColor: "{colors.gold}"
    typography: "{typography.label}"
    rounded: "{rounded.pill}"
    padding: 4px 12px
  tag-outline:
    backgroundColor: "transparent"
    textColor: "{colors.ink-muted}"
    typography: "{typography.caption}"
    rounded: "{rounded.pill}"
    borderWidth: 1px
    borderColor: "{colors.hairline}"
    padding: 6px 14px
  divider-hairline:
    backgroundColor: "{colors.hairline}"
    height: 1px
  nav-bar:
    backgroundColor: "{colors.canvas}"
    textColor: "{colors.ink}"
    typography: "{typography.body-sm}"
    height: 72px
    borderBottom: "1px solid {colors.hairline}"
  nav-bar-transparent:
    backgroundColor: transparent
    textColor: "{colors.canvas}"
    height: 88px
  hero-section:
    backgroundColor: "{colors.canvas}"
    textColor: "{colors.ink}"
    padding: "{spacing.section} {spacing.lg}"
  hero-section-dark:
    backgroundColor: "{colors.ink}"
    textColor: "{colors.canvas}"
    padding: "{spacing.section} {spacing.lg}"
  stat-block:
    backgroundColor: transparent
    textColor: "{colors.ink}"
    typography: "{typography.stat-display}"
  progress-track:
    backgroundColor: "{colors.hairline}"
    rounded: 4px
    height: 6px
  progress-fill-gold:
    backgroundColor: "{colors.gold}"
    rounded: 4px
    height: 6px
  status-dot-complete:
    backgroundColor: "{colors.gold}"
    rounded: "{rounded.full}"
    size: 24px
  status-dot-empty:
    backgroundColor: transparent
    borderWidth: 1.5px
    borderColor: "{colors.hairline}"
    rounded: "{rounded.full}"
    size: 24px
  quote-block:
    backgroundColor: "{colors.parchment}"
    textColor: "{colors.ink}"
    typography: "{typography.lead}"
    rounded: "{rounded.lg}"
    padding: 40px
  pricing-card:
    backgroundColor: "{colors.canvas}"
    textColor: "{colors.ink}"
    rounded: "{rounded.lg}"
    borderWidth: 1px
    borderColor: "{colors.hairline}"
    padding: 32px
  pricing-card-featured:
    backgroundColor: "{colors.ink}"
    textColor: "{colors.canvas}"
    rounded: "{rounded.lg}"
    borderWidth: 1px
    borderColor: "{colors.gold}"
    padding: 32px
  footer:
    backgroundColor: "{colors.ink}"
    textColor: "{colors.parchment}"
    typography: "{typography.body-sm}"
    padding: 64px
  modal-sheet:
    backgroundColor: "{colors.canvas}"
    rounded: "28px 28px 0 0"
    padding: "28px 24px 40px"
  tab-bar:
    backgroundColor: "{colors.canvas}"
    borderTop: "1px solid {colors.hairline}"
    height: 64px
  tab-indicator:
    backgroundColor: "{colors.ink}"
    rounded: "{rounded.full}"
    size: 48px
---

## Overview

This is a **warm, editorial minimalism** built around a single rule: there are only two neutrals (near-black ink, white) and two warm supports (a metallic gold and a soft parchment cream) — nothing else is ever introduced as a UI color. Because gold is the *only* saturated color anywhere, it reads as genuinely precious the moment it appears, rather than being one of six competing accent hues. Everything else stays quiet: ink text on white, or white text on ink, with parchment as the one "in-between" surface used to create rhythm.

The system is built to describe **the same visual language across a native app and a marketing landing page** — a primary button, a card, a hero section, a pricing table, and a footer are all specified as tokens that translate directly whether they're rendered as native views or as HTML sections. Density is generous rather than compact: this is a considered, unhurried brand, not a dense utility tool, so whitespace, large type, and slow section rhythm are the default rather than the exception.

Corners are gently rounded — never sharp, never fully pill-shaped except on true actions (buttons, badges, status dots). Elevation is nearly invisible: a hairline border does almost all the separation work, with shadow reserved for a very soft ambient lift on floating surfaces. Depth otherwise comes from **surface-color alternation** (white → parchment → ink → white) the same way a Do's rhythm chapter breaks are used in print — the color change itself is the section break.

**Key Characteristics:**
- Two neutrals (ink `#1F1A13`, white `#ffffff`) plus two warm supports (gold `#A37E36`, parchment `#F4EFE3`) — no other hue is ever introduced as a UI color.
- Gold is reserved exclusively for the things that deserve attention: the one standout CTA, a badge, a link, a progress fill, a featured-tier border. It is never used for plain decoration.
- Full-pill buttons and badges contrast with gently-rounded (10–20px) cards and inputs — pill = "this is an action," soft-rounded rectangle = "this is content."
- Editorial serif display type paired with a clean, slightly condensed sans for everything functional — headlines feel considered, UI feels efficient.
- Shadows are nearly imperceptible (opacity ≤ 0.04) — separation comes from hairline borders and surface-color changes, not drop-shadow depth.
- Three surface "modes" — white canvas, parchment cream, ink-dark — are alternated deliberately to create section rhythm on long pages, and to create card hierarchy within a single screen.
- No gradients anywhere. Richness comes from photography/imagery and flat color-blocking, never from a gradient overlay.

## Colors

### Core Neutrals
- **Ink** (`{colors.ink}` — #1F1A13): The primary text color and the dominant "dark surface" fill. A warm near-black rather than pure black — softer, less clinical, closer to espresso or dark leather than to true `#000000`. Used for headlines, body text on light surfaces, primary button fills, nav text, and full dark sections (hero, footer, featured cards).
- **Ink Soft** (`{colors.ink-soft}` — #3A332A): One step lighter than ink — used for the pressed/active state of dark buttons, and for de-emphasized headings on dark surfaces where full white would be too bright.
- **Ink Muted** (`{colors.ink-muted}` — #6B6255): Secondary/supporting text on light surfaces — captions, helper text, muted labels, outline-tag text.
- **White** (`{colors.canvas}` — #ffffff): The dominant light background. Also used as text/fill color on dark surfaces (buttons-on-dark, footer accents).

### Warm Supports
- **Gold** (`{colors.gold}` — #A37E36): The single accent color in the entire system. Reserved for: the one primary "precious" call-to-action, active/selected states, links, badges, progress fills, and the border on a featured pricing tier. Never used as a plain background for large areas — always a small, deliberate touch.
- **Gold Soft** (`{colors.gold-soft}` — #C6A667): A lighter companion to gold — used for hover/lighter icon strokes or a secondary metallic detail where full-strength gold would be too heavy against its surroundings.
- **Gold Tint 10%** (`{colors.gold-tint-10}`) and **Gold Tint 16%** (`{colors.gold-tint-16}`): Soft washes used behind gold badges/pills and behind a selected list row — the tinted version of the accent for backgrounds, never the full-strength hex.
- **Parchment** (`{colors.parchment}` — #F4EFE3): The system's "second surface" — a warm off-white used to break up long sequences of pure white, to hold quote blocks and secondary cards, and as the footer background. Reads as paper/linen, not as gray.
- **Parchment Deep** (`{colors.parchment-deep}` — #EAE2D0): A slightly deeper parchment for a nested surface sitting on top of the regular parchment background (e.g., a card inside a parchment section).

### Structural
- **Hairline** (`{colors.hairline}` — #E7E1D4): The universal border/divider tone on light surfaces — warm-toned rather than cool gray, so it never looks "techy" against the ink/parchment palette.
- **Hairline on Dark** (`{colors.hairline-on-dark}` — rgba(255,255,255,0.14)): The equivalent divider for use on ink-dark surfaces.
- **Overlay Scrim** (`{colors.overlay-scrim}` — rgba(31,26,19,0.55)): Modal/drawer backdrop — tinted with the ink hue rather than pure black, so even the "darkening" effect stays on-brand.

### Semantic (used sparingly)
- **Success** (`{colors.success}` — #4B6C4F): A muted, desaturated green — confirmation states only. Deliberately quiet so it doesn't compete with gold as "the" accent.
- **Warning** (`{colors.warning}` — #A37E36): Shares the gold hex — in this palette, "needs attention" and "precious/featured" are allowed to be the same color, since there is no separate bright-yellow warning tone that would clash with the metal palette.
- **Error** (`{colors.error}` — #9C4A3C): A muted brick/rust red — form errors and destructive actions. Warm-toned to stay in the same temperature family as the rest of the palette rather than reading as a jarring, cold red.

### Brand Gradient
**No gradients.** Depth and richness are carried by photography (product/lifestyle imagery), the ink/parchment/white surface alternation, and the single gold accent — never by a gradient fill. If imagery is unavailable, a flat ink or parchment block is the correct substitute, not a gradient approximation of one.

## Typography

### Font Family
- **Display (serif)**: an editorial serif such as *Playfair Display* or *Georgia* for hero headlines and large display moments only. This is the one place the system allows a second typeface family — it signals "considered, crafted brand," not "software."
- **Functional (sans)**: a clean, slightly condensed grotesque such as *Inter* for everything else — section headings, body copy, UI labels, buttons, navigation. Keeps the interface legible and efficient underneath the more expressive display serif.
- Never mix the two within a single line of text; the serif is reserved for whole headline blocks, the sans for everything functional around it.

### Hierarchy

| Token | Size | Weight | Line Height | Use |
|---|---|---|---|---|
| `{typography.display-hero}` | 56px | 600, serif | 1.08 | Landing-page hero headline |
| `{typography.display-lg}` | 40px | 600, serif | 1.15 | Section headlines on long-form pages |
| `{typography.h1}` | 30px | 600, sans | 1.2 | App/screen title |
| `{typography.h2}` | 24px | 600, sans | 1.28 | Section title |
| `{typography.h3}` | 19px | 600, sans | 1.3 | Card / module title |
| `{typography.lead}` | 20px | 400, sans | 1.5 | Hero subcopy, pull-quotes |
| `{typography.body}` | 16px | 400, sans | 1.6 | Default paragraph text |
| `{typography.body-sm}` | 14px | 400, sans | 1.55 | Secondary/supporting copy |
| `{typography.stat-display}` | 34px | 700, sans | 1.1 | Large numeric readouts |
| `{typography.button-label}` | 15px | 600, sans | 1.2 | Button and CTA text |
| `{typography.label}` | 13px | 600, sans, uppercase | 1.3 | Eyebrow labels, category tags (0.6px tracking) |
| `{typography.caption}` | 12px | 400, sans | 1.4 | Fine print, meta text |

### Principles

- **The serif is a headline-only privilege.** It never appears in body copy, buttons, navigation, or UI chrome — the moment it would appear at a functional size, switch to the sans family instead.
- **Uppercase, tracked labels signal "eyebrow" content.** `{typography.label}` (13px, uppercase, +0.6px tracking) is the system's consistent way of introducing a section or category — always small, always wide-tracked, never used for anything the reader is meant to read at length.
- **Weight ladder is 400 / 600 / 700 — 500 is deliberately skipped.** Anything that needs to feel emphasized jumps straight to Semibold (600); Bold (700) is reserved for the one large numeric readout per view.
- **Negative tracking only at display sizes.** Headlines above 24px carry a slight negative letter-spacing (−0.1 to −0.4px) for a tighter, more considered headline; body and caption sizes use neutral or slightly positive tracking for readability.
- **Line-height loosens as size drops.** Display sizes sit at 1.08–1.15 (tight, confident); body text opens up to 1.55–1.6 (comfortable reading); this inverse relationship is intentional and should be preserved when adding new sizes.

### Note on Font Substitutes
- If Playfair Display isn't available, **Fraunces** or **Lora** are close editorial-serif alternatives with similar warmth.
- If Inter isn't available, **Söhne** or **General Sans** substitute cleanly — avoid anything with a very tall x-height, which fights the serif's more classical proportions.
- When substituting, keep the serif strictly for display sizes (≥30px) and the sans for everything else — the *pairing discipline* matters more than the exact typeface choice.

## Layout

### Spacing System
- **Base unit:** 4px, working increments at 8/12/16/24/32.
- **Tokens:** `{spacing.xxs}` 4px · `{spacing.xs}` 8px · `{spacing.sm}` 12px · `{spacing.md}` 16px · `{spacing.lg}` 24px · `{spacing.xl}` 32px · `{spacing.xxl}` 48px · `{spacing.section}` 96px.
- **Section vertical padding (landing page):** `{spacing.section}` (96px) top and bottom per full-width section — generous enough that each section feels like its own considered "page" within the scroll.
- **Card padding:** 24px for a standard card, 32–40px for a feature/pricing/quote card — larger surfaces get proportionally more internal air.
- **App screen padding:** 20–24px horizontal margin is the default content inset on any screen or contained layout.

### Grid & Container
- **Max content width:** ~1200px for marketing/landing content, ~640–720px for long-form reading blocks (quotes, editorial paragraphs) — text never runs full-width on large screens.
- **Column patterns:** single column on mobile everywhere; 2–3 column feature/pricing grids on desktop with 24–32px gutters; a hero section is always single-column, centered or left-aligned, never split into a busy multi-column layout.
- **App layout:** single-column stacked content is the default; card grids (2 columns) are the only departure, used for compact preview/summary items.

### Whitespace Philosophy
Whitespace is the system's primary luxury signal. A landing page should feel like it has "room to breathe" between every section — content is never crowded against the viewport edge, and no two unrelated elements sit closer than 24px apart. In-app screens are slightly denser than marketing pages (utility beats theater once someone is inside the product) but still keep at least 16px between distinct content blocks and never let two cards touch without a visible gap.

## Elevation & Depth

| Level | Treatment | Use |
|---|---|---|
| Flat | No shadow, hairline border only | Standard cards, list rows, nav bar |
| Ambient lift | `0 1px 2px rgba(31,26,19,0.04), 0 8px 24px rgba(31,26,19,0.04)` | Floating cards, dropdowns, popovers |
| Scrim overlay | `{colors.overlay-scrim}` behind a sheet/modal | Modals, drawers, lightboxes |

**Shadow philosophy.** Shadows never exceed ~4% opacity anywhere in this system — depth is suggested, not staged. The hairline border is doing most of the "this is a separate surface" work; shadow is reserved for genuinely floating elements (something visually lifted off the page, like a dropdown or modal), never applied to flat, in-flow cards just for decoration. There is no colored/tinted shadow anywhere — even on the ink-dark surfaces, any shadow used stays a neutral dark tone at very low opacity.

### Decorative Depth
- No blur/glassmorphism effects — surfaces are either fully opaque white, parchment, or ink; there is no frosted/translucent layer anywhere.
- Section-to-section depth comes from **surface color changes** (white → parchment → ink → white), not from shadow or elevation.
- The single gold accent is itself a depth cue: because it's rare, its appearance alone signals "this is the important thing on the screen" without needing extra visual weight.

## Shapes

### Border Radius Scale

| Token | Value | Use |
|---|---|---|
| `{rounded.none}` | 0px | Full-bleed imagery, edge-to-edge hero/feature bands |
| `{rounded.xs}` | 6px | Small inline chips, tag corners on dense UI |
| `{rounded.sm}` | 10px | Input fields, small utility buttons |
| `{rounded.md}` | 14px | Standard cards, list rows |
| `{rounded.lg}` | 20px | Feature cards, pricing cards, quote blocks, hero-adjacent panels |
| `{rounded.xl}` | 28px | Bottom sheets, large modal surfaces |
| `{rounded.pill}` / `{rounded.full}` | 9999px | Buttons, badges, tags, status dots, avatar/logo marks |

The rule of thumb: **content containers get a moderate, consistent round (10–20px scaling with size); actions and status indicators get a full pill or circle.** Nothing in the system uses a sharp 0px radius except genuinely edge-to-edge imagery or full-bleed color bands, where rounding would look like an accidental cutout rather than an intentional shape.

### Imagery Geometry
- **Photography** runs full-bleed and rectangular within hero/feature sections — never cropped into a rounded frame at large sizes.
- **Avatars, logo marks, and small iconographic imagery** are always perfect circles (`{rounded.full}`).
- **Product/detail imagery inside a card** picks up the card's own radius (`{rounded.md}`–`{rounded.lg}`) so the image never looks like it's fighting its container's shape.
- **No decorative image masks or diagonal crops** — the geometry vocabulary stays limited to "full-bleed rectangle," "rounded-rectangle-inside-a-card," and "circle" — nothing more elaborate.

## Components

### Buttons
- **`button-primary`** — Ink-filled, white text, full pill shape, generous horizontal padding (28px). The default action everywhere content lives on a white or parchment background.
- **`button-gold`** — Identical shape and weight to the primary button but filled with gold instead of ink. Reserved for the single most important action on a page or screen (e.g., the one landing-page "Start" or "Reserve" CTA) — never used alongside a primary button in the same view, so gold retains its "this is the one that matters" meaning.
- **`button-secondary`** — Transparent fill, 1px ink border, ink text, same pill shape and padding as primary. The paired "less important" action next to a primary or gold button.
- **`button-on-dark`** — White fill, ink text — the mirror of the primary button for use on ink-dark sections (hero-dark, footer, featured pricing card).
- **`button-ghost`** — No fill, no border, gold text only — used for tertiary, low-emphasis actions ("Learn more," "See details") where a full button would be too heavy.
- All buttons share one active-state rule: pressed/active state deepens the fill slightly (ink → ink-soft) rather than changing shape or introducing a new color.

### Cards
- **`card-surface`** — White fill, hairline border, moderate rounding (`{rounded.md}`), very soft ambient shadow. The default content container for any grouped information — list items, feature summaries, testimonial cards.
- **`card-parchment`** — Parchment fill, no border needed (the color shift against a white page is enough separation), larger rounding (`{rounded.lg}`) and more generous padding. Used to give a card more warmth/weight than the plain white default — good for testimonials, highlighted content, or a single standout feature among several plain ones.
- **`card-dark-feature`** — Full ink fill, white text, used for the one "flagship" feature or plan in a set — pairs naturally with `button-gold` or `button-on-dark` inside it.
- **`pricing-card`** vs **`pricing-card-featured`** — Standard tiers use the plain white card treatment; the featured/recommended tier switches to the full ink fill with a gold border, so the "recommended" plan is unmistakable without needing a "Most Popular" ribbon or badge to do the work.
- **`quote-block`** — Parchment background, large lead-style type, generous padding — used for testimonials or pull-quotes, always visually distinct from a regular content card by virtue of its surface color and larger type, not by adding decoration like quotation marks or borders.

### Badges, Tags & Indicators
- **`badge-gold`** — Small pill, tinted gold background (16% wash) with full-strength gold text — used to flag something new, featured, or currently active/in-progress.
- **`tag-outline`** — Transparent, hairline-bordered pill with muted ink text — used for neutral categorization (filters, topic tags) where gold's "this matters" signal would be misleading.
- **`status-dot-complete`** / **`status-dot-empty`** — A filled gold circle vs. an outlined hairline circle — the system's consistent way of showing binary progress/completion in a list (steps, checklist items, onboarding progress) without resorting to a green checkmark, keeping the palette closed.
- **`progress-track`** / **`progress-fill-gold`** — A thin hairline track with a gold fill — used for any linear progress indicator (loading, completion percentage, a multi-step form).

### Navigation & Structure
- **`nav-bar`** — White background, hairline bottom border, ink text — the default top navigation for both an app header and a marketing site header once the user has scrolled past the hero.
- **`nav-bar-transparent`** — No fill, white text — used only when the nav sits directly over a full-bleed hero photograph or ink-dark hero section, before any scroll has occurred.
- **`hero-section`** / **`hero-section-dark`** — The two hero registers: light (white background, ink text, for a calm/product-led opening) and dark (ink background, white text, for a more dramatic/editorial opening). A page picks one hero register and generally keeps subsequent full-bleed sections alternating around it.
- **`footer`** — Ink background, parchment-tinted text (softer than pure white, echoing the parchment surface elsewhere in the system) — always the final, darkest section of a page, closing the light→dark→light rhythm established across the rest of the layout.
- **`tab-bar`** / **`tab-indicator`** — For app contexts: a white bottom bar with a hairline top border, and a solid ink pill that indicates the active destination — the app equivalent of the gold accent's "this is the one that matters" role, but scoped to navigation state rather than color, since a five-way navigation choice doesn't need gold's rarity applied to it.

### Inputs & Forms
- **`input-field`** — White fill, hairline border, moderate rounding (`{rounded.sm}`), generous internal padding (14–16px) so text never feels cramped against the border.
- **`input-field-focus`** — The only state change on focus is the border shifting to gold at a slightly heavier weight (1.5px) — no background color change, no glow/shadow effect. This keeps focus states consistent with the "gold means attention" rule used everywhere else.
- **`modal-sheet`** — White surface, rounded only at the top (`{rounded.xl}`) when presented as a bottom sheet, sitting above the ink-tinted overlay scrim.

## Do's and Don'ts

### Do
- Treat gold as a finite resource — one primary gold action, one gold badge type, one gold focus state. If everything is gold, nothing is.
- Alternate white → parchment → ink → white across long pages to create rhythm; let the color change itself be the section divider instead of adding lines or shadows between sections.
- Pair the editorial serif only with large display type; keep every UI label, button, and paragraph in the functional sans.
- Keep buttons and badges fully pill-shaped, and keep cards/inputs at a moderate 10–20px round — preserve that shape distinction between "actions" and "content."
- Use a hairline border as the default separator before reaching for a shadow; reserve shadow for elements that are genuinely floating above the page (modals, dropdowns).
- Let the featured/flagship item in any set (a pricing tier, a product variant, a plan) become the one ink-dark card with a gold border, rather than adding a ribbon, star icon, or second accent color to mark it as special.

### Don't
- Don't introduce a second saturated accent color — if something needs a color beyond ink/white/parchment, the answer is gold, tinted gold, or one of the three muted semantic colors, never a new hue.
- Don't fill large areas with gold — it reads as a metal, a highlight, a signature — never as a background wash for anything bigger than a badge or a thin progress fill.
- Don't use pure black (`#000000`) anywhere; the palette's near-black is always the warm ink `#1F1A13`, even for things like a video-player or scrim background.
- Don't apply drop-shadows above roughly 4–6% opacity — if a surface needs more separation, add a border or shift its background color instead of deepening the shadow.
- Don't mix the serif display face into body copy, navigation, or buttons — it is a headline-only typeface.
- Don't round content cards into full pills, and don't leave buttons as sharp rectangles — the pill-vs-rounded-rectangle distinction is how the system separates "tap this" from "read this."

## Responsive Behavior

This system is meant to describe both a native app and a responsive marketing site, so two adaptation models apply depending on context.

### Landing Page / Web Breakpoints

| Name | Width | Key Changes |
|---|---|---|
| Mobile | ≤ 480px | Single-column sections; hero type drops to `{typography.h1}` scale; section padding tightens to ~48px vertical |
| Tablet | 481–834px | Single-column content with wider margins; 2-column feature/pricing grids collapse to 1 column |
| Small desktop | 835–1199px | 2–3 column grids appear; content max-width narrows proportionally |
| Desktop | ≥ 1200px | Full layout; content locks to the ~1200px max-width container; section padding at full `{spacing.section}` (96px) |

- Hero headline steps down from `{typography.display-hero}` (56px) → `{typography.display-lg}` (40px) around tablet → `{typography.h1}` (30px) on mobile.
- Section vertical padding steps down from 96px (desktop) → 64px (tablet) → 48px (mobile) — the rhythm compresses but never disappears entirely.
- Multi-column pricing/feature grids always collapse to a single column before 2-column, never straight to a cramped 2-column-on-mobile layout.

### App / Device Adaptation
- Safe-area insets are respected on every top-level screen; the bottom tab bar pads for the home-indicator/gesture area on devices that have one.
- Primary buttons run full-width inside app contexts (mobile-first tap targets) but shrink to intrinsic/pill width in web contexts where they sit inline with other content.
- Touch targets stay at a minimum of 44×44px for any icon-only control across both app and responsive-web contexts.

### Shared Principles
- Whichever context, the same rule governs scaling: **type and section spacing shrink together, radius and color relationships never change.** A button is still a full pill, a card is still 10–20px rounded, gold is still the only accent, at every single breakpoint and on every platform.

## Iteration Guide

1. Work on one component at a time; reference it by its token key (`{component.card-parchment}`, `{component.button-gold}`).
2. New states of an existing component (`-active`, `-focus`, `-featured`, `-empty`) are added as sibling entries under `components:`, never as one-off inline overrides.
3. Always reference `{token.refs}` in specs — never hardcode a hex value once a token exists for it.
4. Every new accent-worthy element must ask: "does this deserve gold?" If more than one element on the same screen would answer yes, only the single most important one keeps gold; the rest fall back to ink, a hairline border, or a muted semantic color.
5. Radius discipline: pick from `{rounded.sm}` → `{rounded.lg}` for containers based on their size, and `{rounded.pill}` for anything tappable/statusful. Never invent an in-between radius.
6. Shadows stay under ~6% opacity; if something needs more visual weight, change its surface color (white → parchment → ink) before increasing shadow strength.
7. When extending to a new surface type (e.g., an email template, a print piece), keep the three-surface rhythm (white/parchment/ink) and the single gold accent as the two rules that must never be broken — everything else can flex to the new medium.

## Known Gaps

- Dark-mode-as-a-setting (an inverted UI for users who prefer dark interfaces, as opposed to the intentional ink-dark *sections* already in the system) is not specified here and would need its own pass — the ink-dark sections in this system are a design choice, not an accessibility/preference mode.
- Data-visualization color needs (charts, graphs with more than one or two series) aren't covered — the palette's "one accent only" rule doesn't scale cleanly past a single data series without introducing additional hues, which would need a deliberate, separate decision.
- Iconography style (line weight, corner treatment of a custom icon set) is not specified — only color and container treatment for icons are covered here.
- Motion/transition timing and easing curves are not specified — this document covers static visual states only (default, active/pressed, focus, featured), not animation behavior.
- Accessibility contrast ratios between gold-on-white and gold-on-parchment should be verified for text use (gold as a small-text color, not just as a fill or icon color) before shipping, since metallic gold accents can sit close to AA contrast thresholds depending on exact text size and weight.