# Prajna Sutra — Flutter App Setup Guide

## Prerequisites
- Windows 11, 64-bit
- VS Code installed
- Flutter SDK installed
- Android Studio installed  
- flutter doctor shows all green ✅
- Xiaomi Pad 6 connected via USB with USB Debugging ON

---

## Step 1 — Open Project in VS Code

1. Copy this entire `prajna_sutra_flutter` folder to your Desktop
2. Open VS Code
3. File → Open Folder → Select `prajna_sutra_flutter`

---

## Step 2 — Install Dependencies

Open VS Code Terminal (Ctrl + `) and run:

```bash
flutter pub get
```

Wait for all packages to download. Takes 2-3 minutes.

---

## Step 3 — Add Your Claude API Key

Open `lib/services/claude_service.dart`

Find this line:
```dart
static const _apiKey = 'YOUR_CLAUDE_API_KEY';
```

Replace with your actual Claude API key:
```dart
static const _apiKey = 'sk-ant-api03-...your key here...';
```

Get your key from: console.anthropic.com

---

## Step 4 — Connect Xiaomi Pad 6

1. On Xiaomi Pad 6:
   - Settings → About tablet
   - Tap "MIUI version" 7 times (enables Developer Options)
   - Settings → Additional settings → Developer options
   - Enable "USB Debugging"
   - Enable "Install via USB"

2. Connect Pad 6 to laptop via USB cable

3. On Pad 6 — tap "Allow" when USB Debugging popup appears

4. In VS Code terminal, verify connection:
```bash
flutter devices
```
You should see your Xiaomi Pad 6 listed.

---

## Step 5 — Run the App

```bash
flutter run
```

App will build and install on your Pad 6. First build takes 3-5 minutes.

---

## Step 6 — Build Release APK (for distribution)

```bash
flutter build apk --release
```

APK file will be at:
```
build/app/outputs/flutter-apk/app-release.apk
```

Transfer this APK to your Pad 6 and install.

---

## Folder Structure

```
prajna_sutra_flutter/
├── lib/
│   ├── main.dart              ← App entry point
│   ├── theme.dart             ← Colors, fonts, theme
│   ├── models/
│   │   └── models.dart        ← Newsletter, Quiz, Glossary models
│   ├── data/
│   │   └── newsletters.dart   ← All 11 newsletters + flashcards
│   ├── services/
│   │   ├── app_state.dart     ← State management + local storage
│   │   ├── claude_service.dart ← Claude AI integration
│   │   ├── tts_service.dart   ← Text-to-speech
│   │   └── notification_service.dart ← Push notifications
│   ├── screens/
│   │   ├── onboarding_screen.dart
│   │   ├── main_shell.dart    ← Bottom navigation
│   │   ├── home_screen.dart   ← Home with filter and cards
│   │   ├── reader_screen.dart ← Article reader
│   │   ├── quiz_screen.dart   ← Quiz with Korean heart
│   │   ├── score_screen.dart  ← Score with confetti
│   │   ├── library_screen.dart ← Library + date-wise archive
│   │   ├── learn_screen.dart  ← Flashcards + Glossary + Analytics
│   │   └── settings_screen.dart
│   └── widgets/
│       └── newsletter_card.dart
├── android/
│   └── app/src/main/AndroidManifest.xml
└── pubspec.yaml
```

---

## Phase 2 — Gmail Integration (After basic app works)

Add these packages to pubspec.yaml:
```yaml
google_sign_in: ^6.2.1
googleapis: ^13.2.0
```

Then implement Gmail OAuth flow in settings_screen.dart.

---

## Common Issues

**Issue: `flutter pub get` fails**
Solution: Check internet connection. Run: `flutter doctor`

**Issue: App not found on device**
Solution: Re-enable USB Debugging on Pad 6. Try different USB port.

**Issue: Build fails with Gradle error**
Solution: Run `flutter clean` then `flutter pub get` then `flutter run`

**Issue: AI Summary not working**
Solution: Check Claude API key in `claude_service.dart`. Check internet.

**Issue: Notifications not showing**
Solution: Allow notification permission when app asks. Check Settings → Notifications.

---

## Notification Schedule (Auto-scheduled on app start)

| Time | What |
|------|------|
| 5:00 AM | Morning flashcards |
| 6:00 AM | Unread newsletter count |
| 9:00 AM | Unread newsletter count |
| 12:00 PM | Unread newsletter count |
| 6:00 PM | Unread + streak reminder |
| 9:00 PM | Night flashcards |
| After 9PM | Complete silence |
| Sat 8AM | ET Wealth reminder |

---

## Features Working Out of Box

✅ All 11 newsletters with real content
✅ Quiz (5 questions, min 4/5 to pass)
✅ Korean heart on correct answer
✅ Shake animation on wrong answer
✅ Score screen with confetti
✅ Flashcards with flip animation
✅ Glossary with colored words
✅ Analytics + Badges
✅ Local storage (streak, points, progress persist)
✅ TTS audio (reads articles aloud)
✅ AI Summary (needs Claude API key)
✅ Flower celebration when all done
✅ Real push notifications
✅ Dark theme

## Coming in Phase 2 (after Flutter setup)

⏳ Gmail OAuth auto-fetch
⏳ Gallery picker for magazine photos
⏳ Background audio
⏳ Play Store publish
