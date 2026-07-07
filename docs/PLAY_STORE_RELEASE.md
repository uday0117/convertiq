# Play Store Release Checklist

## 1. Firebase setup

1. Create a Firebase project at [Firebase Console](https://console.firebase.google.com/).
2. Add an Android app with package name `com.ukrsolutions.convertiq`.
3. Download `google-services.json` and place it in `android/app/google-services.json`.
4. Run FlutterFire configuration:

```bash
dart pub global activate flutterfire_cli
flutterfire configure
```

This replaces placeholder values in `lib/firebase_options.dart`.

Enable **Analytics** and **Crashlytics** in the Firebase console.

## 2. AdMob setup

Ad unit IDs are configured in `lib/core/config/ad_constants.dart`:

| Placement | Unit ID |
|-----------|---------|
| App ID | `ca-app-pub-1451522103593938~3331415507` |
| Banner | `ca-app-pub-1451522103593938/4376903866` |
| Interstitial | `ca-app-pub-1451522103593938/9513680473` |
| Native (home) | `ca-app-pub-1451522103593938/8388301060` |
| Rewarded premium | `ca-app-pub-1451522103593938/1635190459` |

Link your AdMob app to Firebase in the AdMob console for better reporting.

Use test device IDs during QA. Replace ad unit IDs with test IDs while developing if needed.

## 3. Release signing

1. Generate an upload keystore:

```bash
keytool -genkey -v -keystore android/upload-keystore.jks -keyalg RSA -keysize 2048 -validity 10000 -alias upload
```

2. Copy `android/key.properties.example` to `android/key.properties` and fill in credentials.
3. Keep `upload-keystore.jks` and `key.properties` out of version control.

## 4. Build release APK/AAB

```bash
flutter clean
flutter pub get
flutter build appbundle --release
```

Output: `build/app/outputs/bundle/release/app-release.aab`

## 5. Play Console requirements

- [ ] App name: **Convertiq**
- [ ] Short and full description
- [ ] Screenshots (phone + 7-inch tablet recommended)
- [ ] Feature graphic (1024 x 500)
- [ ] App icon (512 x 512)
- [ ] Privacy policy URL (required for apps with ads)
- [ ] Data safety form (declare Analytics, Crashlytics, AdMob data collection)
- [ ] Content rating questionnaire
- [ ] Target audience and ads declaration
- [ ] Category: Finance

## 6. Pre-submission QA

```bash
flutter test
flutter analyze
flutter build appbundle --release
```

Manual checks:

- Currency conversion online and offline
- Historical rates chart loads
- Banner and native ads render on home screen
- Interstitial shows when opening rate history (with cooldown)
- Rewarded ad unlocks 24h ad-free mode in Settings
- Theme switching works
- Crashlytics receives test crash (debug builds only after enabling collection)

## 7. Versioning

Update in `pubspec.yaml`:

```yaml
version: 1.0.0+1
```

- `1.0.0` = versionName (user-visible)
- `1` = versionCode (increment every Play Store upload)

## 8. Store listing tips

- Highlight live exchange rates, offline support, and rate history chart.
- Mention that ads support free access; rewarded ads unlock temporary ad-free mode.
- Include supported currencies (Frankfurter API coverage).
