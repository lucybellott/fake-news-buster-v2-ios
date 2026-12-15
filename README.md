# Fake News Buster 2.0: iOS

A native iOS app that helps people check what they read online. Paste in a post, a quote or a whole article, and the app picks out the factual claims, shows a verdict and a short reason for each one, and sets personal opinions aside instead of judging them.

**Goal:** make verification accessible and transparent, and encourage critical thinking instead of telling people what to believe.

**Where it stands:** verdicts come from an AI model's own knowledge, with no web search yet, so the app does not show sources and a verdict can be wrong or out of date. Search-backed verdicts with real sources are the next big step.

**Links:** [Figma mockups](https://www.figma.com/design/zfaHxV2sSX2ugSCtJxAeb8) · [Design guide](DESIGN.md) · [Backend API](https://github.com/lucybellott/fake-news-buster-v2-api)

<table>
  <tr>
    <td align="center"><img src="docs/screenshots/home.png" width="200" alt="Home screen with text typed into the claim box"></td>
    <td align="center"><img src="docs/screenshots/results.png" width="200" alt="Results screen with a False, a False and a True claim card"></td>
    <td align="center"><img src="docs/screenshots/details.png" width="200" alt="Details sheet explaining why a claim is false"></td>
    <td align="center"><img src="docs/screenshots/history.png" width="200" alt="History screen listing past claims with their verdicts"></td>
  </tr>
  <tr>
    <td align="center">Paste or type</td>
    <td align="center">Verdicts</td>
    <td align="center">Why</td>
    <td align="center">History</td>
  </tr>
</table>

## Roadmap

- [x] Paste or type text and check it
- [x] A verdict and short summary for each claim
- [x] A details sheet with the full explanation and the original sentence
- [x] A note when the text contains personal opinions, which are not fact-checked
- [x] History of checked claims, saved on the device
- [ ] Search-backed verdicts with real sources (needs backend support)
- [ ] Accounts and a server database, so history follows you across devices
- [ ] Article URL and screenshot input
- [ ] Share extension

## Features

- **Check any text.** Type or paste up to 20,000 characters, with Paste and Clear buttons.
- **Claim cards.** Each factual claim gets a verdict (True, Partly true, False or Not enough evidence), shown with a symbol and a label as well as a color, plus a one-line summary.
- **Details.** Tap a card to see why, and the sentence from your text it came from.
- **History.** Every checked claim is saved on the device. Open it from the button in the top left of Home. Claims are grouped by date, searchable, and open the same details sheet. Swipe to delete.
- **Opinions are left alone.** If the text has any personal opinion, a short note says it was not fact-checked.
- **Honest about uncertainty.** When the evidence is thin, or the event is too recent, the verdict is "Not enough evidence" and not a guess.

## Tech

- Swift and SwiftUI, iOS 26 or later, iPhone, portrait.
- MVVM with `@Observable` view models.
- Swift concurrency (`async`/`await`) and `URLSession`, with `Codable` models.
- SwiftData for on-device history, one record per claim.
- No third-party dependencies.
- Native SwiftUI components first, including `List`, `.searchable`, `PasteButton` and the system toolbar. Only two custom ones: `ClaimCard` and `VerdictChip`.
- Text styles that scale with Dynamic Type, and VoiceOver labels on the cards.

## Project structure

```
FakeNewsBuster/FakeNewsBuster/
├── Home/        text entry, Paste and Clear, and the Home view model
├── Checking/    progress while the request runs
├── Results/     the list of claim cards
├── Details/     the sheet with the full explanation
├── History/     saved claims: the searchable list and its rows
├── Components/  ClaimCard and VerdictChip
├── Models/      Claim, Verdict, Extraction and SavedClaim (the SwiftData model)
├── Networking/  the API client and its configuration
└── Theme/       the background gradient
```

Colors live in the asset catalog (`Assets.xcassets`), named as in the design guide.

## Getting started

Requires Xcode 27 and the iOS 26 SDK.

1. Start the backend from the [API repo](https://github.com/lucybellott/fake-news-buster-v2-api). It needs a Gemini API key and runs on port 3000.
2. Open `FakeNewsBuster/FakeNewsBuster.xcodeproj` in Xcode.
3. Pick an iPhone simulator and press Run (Cmd+R).

The app calls `http://localhost:3000`, set in `Networking/APIConfig.swift`. That works in the simulator. To run on a physical device, change it to your computer's address.

## Design

The designs are in [Figma](https://www.figma.com/design/zfaHxV2sSX2ugSCtJxAeb8), and [DESIGN.md](DESIGN.md) explains how to build them: the screens, colors, type and accessibility rules. The sample articles in the mockups are made up.
