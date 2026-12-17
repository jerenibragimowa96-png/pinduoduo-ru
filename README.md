# Pinduoduo RU — starter

This is an early Flutter starter project for Android.

## Current status
- Custom red-and-white home screen.
- Opens the Pinduoduo website in an in-app WebView.
- Basic back and reload controls.
- Russian explanatory text.

## Not implemented yet
- Automatic Chinese-to-Russian translation.
- Favorites, search history, or account features.
- Production signing and release testing.

This is an independent project and is not affiliated with or endorsed by Pinduoduo.

## Build
Install Flutter and Android tooling, then run:

```bash
flutter pub get
flutter create --platforms=android --project-name pinduoduo_ru_starter .
flutter build apk --debug
```

The APK output is normally `build/app/outputs/flutter-apk/app-debug.apk`.
