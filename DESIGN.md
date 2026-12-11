# Fake News Buster 2.0: iOS design guide

Figma: https://www.figma.com/design/zfaHxV2sSX2ugSCtJxAeb8 (page "App screens")

Figma shows how it should look. This file says how to build it. Sample articles, sources and dates in the mockups are made up.

## Build first

Get basic functionality working before anything else:

1. **Home:** type or paste, then "Fact check".
2. **Checking:** progress and Cancel.
3. **Results:** the claims returned by the API. Show them without verdicts until the backend provides them, marked "Not verified yet".

Verdicts, sources and the Details sheet follow once the backend supports them.

**Later, not now:** saved history and its sidebar. Do not add the history button, storage or sidebar yet.

## Rules

1. **Use native SwiftUI first.** Custom components are a pain to update. Tint system controls instead of rebuilding them.
2. **Only two custom components:** `ClaimCard` and `VerdictChip`. Screens may be split into subviews that use native controls.
3. **System font (SF Pro) with text styles**, never fixed sizes, so Dynamic Type works.
4. **Never rely on color alone.** Every verdict has a symbol and a label.
5. **No overall score or confidence percentage.** Show the evidence and let people judge.
6. **Never show a source the backend did not return.**

## Colors

Add these to the asset catalog.

| Name | Hex | Use |
|---|---|---|
| `ink` | #171A17 | Main text, selected card border |
| `muted` | #5F685F | Secondary text |
| `accent` | #4F7A5B | Links, text box border, tint |
| `buttonSage` | #2F4F3A | Prominent button |
| `paper` | #F4F8F5 | Flat background, source rows |
| `rule` | #E1ECE3 | Dividers, search field |
| `surface` | #FFFFFF | Cards, text box, lists |

Screen background: a vertical `LinearGradient`, white (0) to #D3E5D6 (0.55) to white (1).

### Verdicts

These greens are deliberately brighter than the app's sage so results stand out.

| Verdict | SF Symbol | Card fill | Border and chip | Chip text |
|---|---|---|---|---|
| Supported | `checkmark` | #CFF7DA | #0A8F3C | White |
| Mixed evidence | `circle.lefthalf.filled` | #FFF0C2 | #E0A100 | `ink` |
| Contradicted | `xmark` | #FFDEDB | #D92D20 | White |
| Not enough evidence | `questionmark` | `surface` | Chip #E7E4E9, no border | `ink` |
| Opinion (not checked) | none | none | none | "Opinion · not checked" in `muted` |

## Components

### VerdictChip

A `Label` (symbol, number, verdict name) in a capsule. `.caption.weight(.semibold)`, padding 10 horizontal and 5 vertical.

### ClaimCard

- Padding 14, spacing 10, corner radius 18, border 1.5 (2.5 in `ink` when selected).
- Claim in `.title3`, then the chip.
- The whole card is one button. Minimum height 44.
- Limit the claim to 4 lines, with no limit at accessibility text sizes. No fixed or maximum height.

```swift
enum Verdict { case supported, mixed, contradicted, insufficient, opinion }

@Environment(\.dynamicTypeSize) private var dynamicTypeSize

Text(claim)
    .lineLimit(dynamicTypeSize.isAccessibilitySize ? nil : 4)
```

Keep each verdict's color, symbol and label on the `Verdict` enum, in one place.

## Native mapping

| Design | SwiftUI |
|---|---|
| Fact check | `Button` with `.buttonStyle(.glassProminent)`, `.tint(.buttonSage)`, large, full width |
| Paste | `PasteButton` (system label, leave as is) |
| Text box | `TextEditor` with a placeholder overlay, radius 24 |
| Checking | `ProgressView` |
| All claims button | `.toolbar` item |
| Details | `.sheet` with `.presentationDetents([.medium, .large])` |
| Sources | `List` with `Section`s |
| History (later) | Native `List` with `Section`s and `.searchable`, no custom drawer |
| Back | The system back button |

## Screens

### 1. Home

- Header: detective logo (48 pt) with "Fake News Buster" beside it.
- Headline: "What do you want to check?"
- Subtitle: "A post, a quote or a whole article. See what holds up, with sources."
- Text box placeholder: "Type or paste a claim". Limit 20,000 characters, show the count once there is text.
- "Fact check" is disabled while the box is empty.

### 2. Checking

"Checking…", "Separating factual statements from opinion.", and a Cancel button that cancels the request.

### 3. Results

- Title "Results", the article's name, then "We checked N statements. Tap a card to see why."
- Sentences in their original order. Opinions appear as plain text.
- If there is only one claim, open its details right away.

### 4. Details sheet

In this order:

1. Verdict with symbol and color.
2. Why, in two or three plain sentences, visible without scrolling.
3. The quoted claim, up to 3 lines, with "Show more".
4. Sources under "Supports" and "Disputes". Each has publisher, date and a one-line summary, and opens in an in-app Safari view.
5. "AI-generated. Check the sources."

Open at `.large` for accessibility text sizes. For "Not enough evidence", say what was searched and why it fell short.

### 5. History (later, not part of the MVP)

Saved past checks, grouped by date, each row with the claim and its verdict. Needs on-device storage such as SwiftData.

Plan: build it as the native list. A slide-out sidebar like the Claude app's is a possible later addition, but it would be custom, since a regular iPhone has no native drawer.

## Data the screens need

The API currently returns `id`, `claim` and `originalSentence`. The design also needs:

- A verdict and explanation for each claim.
- Sources: publisher, date, URL, summary, and whether each supports or disputes.
- A way to show opinion sentences, either returned by the API or derived from the original text.

## Accessibility

- VoiceOver reads a card as the verdict, then the claim.
- Test the largest Dynamic Type sizes on every screen.
- Respect Reduce Motion and Reduce Transparency.

## Not designed yet

- All claims list
- Errors, offline, and no claims found
- Filled and disabled states on Home
- Dark mode
- App icon (the detective may need simplifying at small sizes)

## Open decisions

- Minimum iOS version (26 or 27). The Figma components come from the iOS 27 kit.
- The supported green (#0A8F3C) gives about 4.2:1 contrast with white, just under the 4.5:1 target for small text. #087A33 would pass.
