# Quran to All — Flutter starter project

A starter application scaffold for a free Quran reading and Tajweed learning platform.

## Current prototype includes
- App branding and language selection screen
- 30 language options in the selection list
- Home dashboard
- Initial Tajweed syllabus navigation
- Placeholder screens explaining planned modules

## Important: not production-ready
This starter does **not** yet contain the complete Quran text, translations, recitation audio, authentication, cloud sync, daily streak storage, quizzes, or finished localisation. The language list is a selection scaffold; translating the entire interface and educational content is a separate task.

Before public release:
1. Integrate a trusted, verified Uthmani Quran text source.
2. Obtain suitable licences for translations and recitation audio.
3. Have Tajweed lessons reviewed by qualified Quran/Tajweed teachers.
4. Implement actual localisation for every supported language.
5. Add tests for Arabic shaping, right-to-left layout, diacritics and verse numbering.
6. Add privacy policy, accessibility, offline storage and release signing.

## Run locally
Install Flutter SDK, then from this folder run:

```bash
flutter pub get
flutter run
```

## Build Android APK
```bash
flutter build apk --release
```
Output: `build/app/outputs/flutter-apk/app-release.apk`

## Build web
```bash
flutter build web --release
```
Output: `build/web/`

## iOS
Build on macOS with Xcode:
```bash
flutter build ios --release
```
An Apple Developer account and App Store review are required for App Store distribution.
