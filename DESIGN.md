# Fake News Buster 2.0: iOS design guide

Figma: https://www.figma.com/design/zfaHxV2sSX2ugSCtJxAeb8 (page "Screens")

Figma shows how it should look. This file says how to build it. Sample articles, sources and dates in the mockups are made up.

## Build first

The core flow, all built:

1. **Home:** type or paste, then "Fact check".
2. **Checking:** progress and Cancel.
3. **Results:** the claims returned by the API, each with its verdict and a short summary.
4. **Details:** tap a card to see why.
5. **History:** past claims saved on the device.

Sources follow once the backend supports them.

**Later, not now:** a slide-out sidebar, which would be custom UI, and history that syncs across devices, which needs accounts and a server database.

## Rules

1. **Use native SwiftUI first.** Custom components are a pain to update. Tint system controls instead of rebuilding them.
2. **Only two custom components:** `ClaimCard` and `VerdictChip`. Screens may be split into subviews that use native controls.
3. **System font (SF Pro) with text styles**, never fixed sizes, so Dynamic Type works. The app name on Home uses a heavy weight with slightly tight tracking (`.weight(.heavy)`, `.tracking(-0.5)`) in the dark green.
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
| True | `checkmark` | #CFF7DA | #087A33 | White |
| Partly true | `circle.lefthalf.filled` | #FFF0C2 | #E0A100 | `ink` |
| False | `xmark` | #FFDEDB | #D92D20 | White |
| Not enough evidence | `questionmark` | `surface` | Chip #E7E4E9, no border | `ink` |

## Components

### VerdictChip

A `Label` (symbol and verdict name, no number) in a capsule. `.caption.weight(.semibold)`, padding 10 horizontal and 5 vertical.

### ClaimCard

- Padding 14, spacing 10, corner radius 18, border 1.5.
- Claim in `.title3`, then the chip, then the claim's short `summary` in `.subheadline` and `muted` (two lines at most), with a chevron at the trailing edge.
- The whole card is one button that opens the details sheet. Minimum height 44.
- Limit the claim to 4 lines, with no limit at accessibility text sizes. No fixed or maximum height.

```swift
enum Verdict { case supported, mixed, contradicted, insufficient }

@Environment(\.dynamicTypeSize) private var dynamicTypeSize

Text(claim)
    .lineLimit(dynamicTypeSize.isAccessibilitySize ? nil : 4)
```

Keep each verdict's color, symbol and label on the `Verdict` enum, in one place.

## Native mapping

| Design | SwiftUI |
|---|---|
| Fact check | `Button` with `.buttonStyle(.glassProminent)`, `.tint(.buttonSage)`, large, full width |
| Paste | `PasteButton` with `.labelStyle(.iconOnly)` |
| Clear | `Button(role: .destructive)`, bordered capsule, shown only when there is text |
| Text box | `TextEditor` with a placeholder overlay, radius 24 |
| Checking | `ProgressView` |
| History button | `.toolbar` item (`line.3.horizontal`, labeled "History"), pushes the History screen |
| Details | `.sheet` with `.presentationDetents([.medium, .large])` |
| Sources | `List` with `Section`s |
| History | Native `List` with `Section`s and `.searchable`, no custom drawer. SwiftData stores one `SavedClaim` per claim |
| Back | The system back button |

## Screens

### 1. Home

- Toolbar: the History button in the top left.
- Header: detective logo (48 pt) with "Fake News Buster" beside it.
- Headline: "What do you want to check?"
- Subtitle: "A post, a quote or a whole article. See what holds up, and why."
- Text box placeholder: "Type or paste a claim". Limit 20,000 characters, show the count once there is text.
- Under the box: Clear (only when there is text) and an icon-only Paste button.
- "Fact check" is disabled while the box is empty. There is no keyboard "Done" button: dragging the form down or tapping "Fact check" dismisses the keyboard.

### 2. Checking

"Checking…", "Separating factual statements from opinion.", and a Cancel button that cancels the request.

### 3. Results

- Title "Results", then "We checked N statements."
- One card per claim, in the order they appear in the text, each with its verdict chip and short summary.
- If the text had any personal opinion, a small note at the bottom says "Personal opinions aren't fact-checked." Opinions are not listed or counted.
- An empty result shows "No claims found".

### 4. Details sheet

In this order:

1. Verdict chip.
2. The claim as a title.
3. "Why": the longer `explanation`, two to four plain sentences.
4. "In your text": the original sentence, italic, up to 3 lines, with "Show more" when it is long.

Sources, with publisher, date and a one-line summary, come once the backend supports them.

Open at `.large` for accessibility text sizes.

### 5. History

Opened from the toolbar button on Home. A native pushed screen with a large "History" title and a search field.

- Every claim from a finished check is saved on the device automatically, one row per claim. Opinions and empty results are not saved, and the pasted text is not stored.
- Rows are grouped under Today, Previous 7 days and Earlier, newest first. A row has the claim, its verdict chip and the time (the date for older items).
- Tapping a row opens the same details sheet as Results. Swipe a row to delete it.
- Search filters claims by text. With no history it shows "No history yet".

A slide-out drawer like the Claude app's would be custom UI and is not planned. On an iPhone a native sidebar collapses into a pushed list or a tab bar, so a pushed screen is the native equivalent. Saving to a server needs accounts and a database, which is future work.

## Data the screens need

The API returns `id`, `claim`, `originalSentence`, `verdict`, `summary` and `explanation` for each claim, plus `hasOpinions` for the whole text. The design also needs, once the backend supports them:

- Sources: publisher, date, URL, summary, and whether each supports or disputes.

## Accessibility

- VoiceOver reads a card as the verdict, the claim, then the summary. The History button is labeled "History".
- Test the largest Dynamic Type sizes on every screen.
- Respect Reduce Motion and Reduce Transparency.

## Not designed yet

- Errors and offline states (the app shows a plain alert for now)
- Dark mode (the app is locked to light)
- Login and sign-up, for when history moves to a server
- App icon (the detective may need simplifying at small sizes)

## Open decisions

- iOS 26 is the minimum. The Figma components come from the iOS 27 kit.
- The supported green is #087A33. The earlier #0A8F3C gave about 4.2:1 contrast with white, under the 4.5:1 target for small text.
