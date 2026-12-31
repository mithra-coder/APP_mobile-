# MarabuBridge — `Source-Code/`

The **MarabuBridge** Flutter application lives here (`package: marabu_bridge`, Android ID: `com.example.marabu_bridge`).
All `flutter` commands run from this folder.

## Project Structure

```text
Source-Code/
├── android/
│   ├── app/
│   │   ├── build.gradle.kts        # Android app config & APK signing setup
│   │   └── src/main/
│   │       ├── AndroidManifest.xml # App label: MarabuBridge
│   │       └── kotlin/com/example/marabu_bridge/MainActivity.kt
│   ├── key.properties.example      # Copy to key.properties for release signing
│   └── settings.gradle.kts
├── lib/
│   ├── core/app_constants.dart     # App name, package ID, storage keys
│   ├── models/bridge_item.dart     # Offline-serializable domain model
│   ├── providers/                  # State management modules (ready to extend)
│   ├── routes/app_routes.dart      # AppTab navigation destinations
│   ├── screens/
│   │   ├── home_screen.dart
│   │   ├── explore_screen.dart
│   │   ├── saved_screen.dart
│   │   └── about_screen.dart       # App info & persisted theme switcher
│   ├── services/local_storage_service.dart
│   ├── theme/app_theme.dart        # Material 3 light & dark themes
│   ├── utils/                      # Helper utilities (ready to extend)
│   ├── widgets/empty_state_view.dart
│   ├── app.dart
│   └── main.dart
├── test/widget_test.dart
├── web/
└── pubspec.yaml
```

## Common Commands

```powershell
cd Source-Code
flutter pub get
flutter analyze
flutter test
flutter run -d chrome --web-port=8080
flutter run
```

## APK & App Bundle Generation

Release builds use `android/key.properties` when present, and safely fall back to debug signing so local APK builds work out of the box.

```powershell
cd Source-Code
flutter build apk --release
flutter build appbundle --release
```

Outputs:
- APK: `build/app/outputs/flutter-apk/app-release.apk` → copy to `../apk/marabu_bridge-1.0.0.apk`
- AAB: `build/app/outputs/bundle/release/app-release.aab` → copy to `../apk/marabu_bridge-1.0.0.aab`

For signed Play Store releases:
1. Copy `android/key.properties.example` to `android/key.properties`.
2. Fill in your keystore credentials (never commit `key.properties` or `.jks`/`.keystore` files).
