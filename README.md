# convertiq

Convertiq is a Flutter currency converter with live rates, historical charts, offline support, Firebase Analytics/Crashlytics, and AdMob monetization.

## Features

- Live currency conversion with debounced updates
- Historical exchange rate charts and statistics
- Offline caching and connectivity awareness
- Theme modes (system, light, dark)
- Shimmer loading skeletons and screen animations
- Firebase Analytics and Crashlytics
- AdMob banner, interstitial, native, and rewarded ads
- Rewarded ad unlocks 24-hour ad-free mode

## Development

```bash
flutter pub get
flutter run
flutter test
flutter analyze
```

## Play Store release

See [docs/PLAY_STORE_RELEASE.md](docs/PLAY_STORE_RELEASE.md) for Firebase setup, signing, and submission steps.

## Ad unit IDs

Configured in `lib/core/config/ad_constants.dart` for the Convertiq AdMob account.

