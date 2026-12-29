# Flutter Widget Showcase

![Flutter Widgets Complete Reference](docs/images/flutter_widgets_reference.png)

A Flutter app with live examples of widgets in 18 categories, built for learning, interview preparation and as a starting point for new projects.

## Features

- One screen per category, with working demos
- Short interview notes beside the demos
- Feature-based folder structure
- Light and dark theme
- No third-party packages

## Categories

| # | Category | # | Category |
|---|---|---|---|
| 1 | Button | 10 | Navigation |
| 2 | Text & Typography | 11 | Dialog & Overlay |
| 3 | Layout | 12 | Animation |
| 4 | Row & Column | 13 | Styling & Decoration |
| 5 | Stack & Position | 14 | Sliver |
| 6 | Scrolling | 15 | Cupertino |
| 7 | Input & Form | 16 | State & Utility |
| 8 | Image & Media | 17 | Responsive & Adaptive |
| 9 | Card & Material | 18 | Accessibility |

`VideoPlayer` and `CameraPreview` are explanation cards only.

## Project structure

```text
lib/
├── main.dart
├── app/                 # MaterialApp
├── core/
│   ├── theme/           # Light and dark theme
│   └── widgets/         # Shared DemoCard
├── data/
│   ├── models/          # WidgetCategory
│   └── category_data.dart
└── features/            # One folder per category
test/
└── widget_test.dart
```

## Getting started

Requires a recent stable Flutter SDK (3.44 or newer is recommended).

```bash
git clone https://github.com/rathodchiraga/flutter_widget_showcase.git
cd flutter_widget_showcase
flutter pub get
flutter run
```

If the repository has no platform folders (`android/`, `ios/` and so on), create a new project with `flutter create --empty flutter_widget_showcase` and add the `lib/` and `test/` files to it.

### Optional setup

- `Image.asset` demo: add `assets/images/sample.png` and declare it in `pubspec.yaml`.
- Network images: Android release builds need the `INTERNET` permission, and macOS needs the `com.apple.security.network.client` entitlement.

## Checks

```bash
flutter analyze
flutter test
```

## Adding a demo

1. Create a screen under `lib/features/<name>/`.
2. Register it in `lib/data/category_data.dart`.

## Author

Chirag Rathod ([@rathodchiraga](https://github.com/rathodchiraga))