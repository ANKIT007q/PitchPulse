# PitchPulse Pro — Flutter Android + Web prototype

This is a premium dark-themed cricket platform prototype.

## Included screens
- Home dashboard with featured match, match cards, news headlines and pitch/weather preview
- Live match list
- News categories for retirement, player statements, team news and injury updates
- Match discussion UI with local-only sample messages
- Stats / match intelligence page
- Match detail/report screen

## Important limitations
This is a **UI prototype**, not a production live-cricket service.
- Match scores and headlines are sample/demo content, not real or current.
- Chat messages are stored only in the app's local screen state; other users cannot see them.
- Weather, pitch analysis, news, scorecards, commentary and statistics are placeholders.
- Hindi/English content selection is not yet wired to translated data.
- No Firebase authentication, backend, push notifications, moderation service or cricket API is configured.
- For public release, use licensed data providers and verified news sources, add server-side chat moderation, privacy controls and app-store compliance.

## Requirements
Install Flutter and Android Studio:
- Flutter: https://docs.flutter.dev/get-started/install
- VS Code: https://code.visualstudio.com/
- Android Studio: https://developer.android.com/studio

## Run in Chrome
From this folder:
```bash
flutter doctor
flutter create .
flutter pub get
flutter run -d chrome
```

## Run on Android
Connect a phone with USB debugging enabled, or start an emulator:
```bash
flutter devices
flutter run
```

Build APK:
```bash
flutter build apk --release
```
APK output:
`build/app/outputs/flutter-apk/app-release.apk`

Build web:
```bash
flutter build web --release
```
Web output:
`build/web`

## Suggested next implementation steps
1. Choose a licensed cricket API and map its fixtures, live scores, scorecards and commentary.
2. Add Firebase Auth + Firestore/Realtime Database for profiles, favourites and match chat.
3. Add server-side chat rules, moderation, reporting and rate limits.
4. Integrate a weather provider and venue metadata; label forecast timestamps.
5. Add a verified editorial/news CMS with original links, timestamps and Hindi/English publishing workflow.
6. Add analytics, testing, privacy policy, accessibility and production deployment.
