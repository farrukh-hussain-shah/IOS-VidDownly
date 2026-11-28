# Vid Downly iOS

SwiftUI port of the Vid Downly Android app. Prototype scope: Splash → Language → Onboarding → Home (bottom tabs) → Settings, plus one shared platform screen (Facebook, Instagram, LinkedIn, Threads...) with Browse, paste-link Download and Generate Tags / Posts.

Current state:
- The chosen language applies to the whole app (9 languages, always left-to-right). The Language screen previews the tapped language instantly; English uses the en_US locale.
- Download and Generate use mock data (`Features/Generate/MockGenerator.swift`). The real API will be added with its key kept out of git.
- No ads.

## Run locally

```bash
git clone https://github.com/farrukh-hussain-shah/IOS-VidDownly.git
cd IOS-VidDownly
open VidDownly.xcodeproj
```

Pick the `VidDownly` scheme and an iPhone simulator, then Run (⌘R). Xcode 16 or newer, iOS 16+ target. The simulator needs no signing; for a real iPhone, choose your team under Signing & Capabilities.

`VidDownly.xcodeproj` is committed, but `project.yml` is the source of truth: CI runs XcodeGen on every push to `main` and commits the regenerated project. New Swift files dropped into the existing folders are picked up automatically. Put build settings (bundle id, team, deployment target) in `project.yml`, not only in Xcode, or the next regeneration will replace them. To regenerate yourself: `brew install xcodegen && xcodegen generate`.

## Structure

```
VidDownly/
  App/            entry point, root view, router, launch options
  Core/
    Storage/      Pref property wrapper + AppPrefs (same role as Android AppPrefs)
    Localization/ AppLanguage + LocalizationManager (in-app language switch, always left-to-right)
  Theme/          AppColors, AppFont, Dimens (design is 375pt wide, every size uses .scaled)
  Components/     shared UI: PrimaryButton, AppToggle, RadioMark, TopBar, HowToCarousel, LoadingDialog, GIFImage, Toast...
  Features/       one folder per screen: Splash, Language, Onboarding, Main, Home, Platform, Generate, Settings
  Resources/      Assets.xcassets, Fonts, Gifs, Localization (*.lproj)
VidDownlyUITests/ flow tests that also capture screenshots
```

## Conventions

- Sizes come straight from Figma (375 × 812) and go through `.scaled`, e.g. `.padding(16.scaled)`. Fonts use `AppFont.urbanist(.semiBold, 14)` which scales the same way.
- Colors only from `AppColors`. No hex values inside views.
- Persistent values only through `AppPrefs`.
- Strings through `"key".localized`. Keys match the Android `strings.xml` names where they exist.
- Layout direction is forced to left-to-right for every language, including Arabic and Urdu.

## CI

`.github/workflows/ios.yml` builds the app, boots an iPhone 17 Pro Max simulator (status bar fixed at 10:45) and runs `DesignMatchTests` in English. It captures 12 screens (Language, Onboarding 1-3, Home, In Progress, Player, Settings, Facebook screen, Generate Tags, Generate result). `scripts/compare_designs.py` then builds one image per screen with the Figma frame from `Design/figma`, the app screenshot and a difference view, plus a match % table (shown in the workflow summary). Everything is published to the `ci-report` branch (`comparisons/`) and as the `ui-test-report` artifact.

Launch arguments used by tests: `-resetState` clears saved preferences, `-language <code>` forces a language.
