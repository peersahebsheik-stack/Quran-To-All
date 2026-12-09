QURAN TO ALL - ANDROID PROJECT (OFFLINE)

This project packages the supplied Quran To All web app and its local Quran/translation data
inside an Android WebView app. Once installed, the local app content and data files are
available offline. Features that depend on external services (for example online fonts or
remote audio, if any) still require internet.

BUILD APK:
1. Install Android Studio on a computer.
2. Extract this ZIP.
3. In Android Studio choose File > Open and select the extracted "QuranToAllAndroid" folder.
4. Allow Android Studio to sync Gradle and install the required Android SDK (API 35).
5. Select Build > Build Bundle(s) / APK(s) > Build APK(s).
6. When complete, click "locate" in the build notification. The APK is normally at:
   app/build/outputs/apk/debug/app-debug.apk
7. Transfer the APK to your Android phone, tap it, and allow "Install unknown apps" if Android asks.

APP DETAILS:
- App name: Quran To All
- Package: com.qurantoall.app
- Minimum Android: 6.0 (API 23)
- Local Quran/translation files are bundled in app/src/main/assets/www.

NOTE:
This is an Android Studio project, not a prebuilt APK. A signed release APK should be generated
from Android Studio before public distribution.
