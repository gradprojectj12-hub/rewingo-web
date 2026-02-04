# How to Install RewinGo App on Your Android Phone

There are two ways to get the app on your phone:

## Option 1: Direct Installation (For Testing) ⚡

This is the fastest way to test the app on your phone without publishing to Google Play.

### Step 1: Build the APK File

1. **Open terminal/command prompt** in your project directory:
   ```bash
   cd "d:\final project collage"
   ```

2. **Build the APK**:
   ```bash
   flutter build apk --release
   ```
   
   This will create an APK file at:
   `build\app\outputs\flutter-apk\app-release.apk`

### Step 2: Transfer APK to Your Phone

**Method A: Using USB Cable**
1. Connect your phone to your computer via USB
2. Enable "File Transfer" or "MTP" mode on your phone
3. Copy the APK file from:
   `d:\final project collage\build\app\outputs\flutter-apk\app-release.apk`
4. Paste it to your phone's Downloads folder

**Method B: Using Email/Cloud**
1. Upload the APK to Google Drive, Dropbox, or email it to yourself
2. Download it on your phone

**Method C: Using ADB (Advanced)**
```bash
flutter install --release
```
This directly installs the app if your phone is connected via USB with USB debugging enabled.

### Step 3: Install on Your Phone

1. **Enable Unknown Sources** (if not already enabled):
   - Go to Settings → Security (or Apps → Special Access)
   - Enable "Install unknown apps" or "Unknown sources"
   - Select the app you'll use to install (Files, Chrome, etc.)

2. **Open the APK file** on your phone:
   - Use a file manager app (Files, ES File Explorer, etc.)
   - Navigate to Downloads folder
   - Tap on `app-release.apk`
   - Tap "Install"
   - Wait for installation to complete
   - Tap "Open" to launch the app

### Step 4: Allow Camera Permission

When you first use the QR scanner:
- The app will request camera permission
- Tap "Allow" to enable QR scanning

---

## Option 2: Publish to Google Play Store 📱

This allows anyone to download your app from Google Play Store.

### Prerequisites:

1. **Google Play Developer Account** ($25 one-time fee)
   - Go to [play.google.com/console](https://play.google.com/console)
   - Sign up and pay the registration fee

2. **Complete App Setup** (see `GOOGLE_PLAY_REQUIREMENTS.md`):
   - Change Application ID (currently `com.example.wingo`)
   - Set up app signing
   - Create app icon and screenshots
   - Write app description
   - Create privacy policy

### Publishing Steps:

1. **Build App Bundle (AAB)**:
   ```bash
   flutter build appbundle --release
   ```
   This creates: `build\app\outputs\bundle\release\app-release.aab`

2. **Upload to Google Play Console**:
   - Go to [play.google.com/console](https://play.google.com/console)
   - Create a new app
   - Fill in all required information
   - Upload the AAB file
   - Complete content rating
   - Submit for review

3. **Wait for Approval** (usually 1-7 days)

4. **App Goes Live**:
   - Once approved, your app will be available on Google Play
   - Users can search for "RewinGo" and download it

---

## Quick Comparison

| Method | Time | Cost | Who Can Install |
|--------|------|------|-----------------|
| **Direct APK** | 5 minutes | Free | Only you (manual install) |
| **Google Play** | 1-2 weeks | $25 | Everyone (public) |

---

## Troubleshooting Direct Installation

### "Install blocked" or "Unknown sources" error:
- Go to Settings → Security → Enable "Unknown sources"
- Or Settings → Apps → Special Access → Install unknown apps

### "App not installed" error:
- Make sure you uninstalled any previous version first
- Check if you have enough storage space
- Try building a new APK: `flutter clean` then `flutter build apk --release`

### "Parse error" when opening APK:
- The APK file might be corrupted
- Rebuild the APK and try again

---

## Recommended: Start with Direct Installation

For testing and development:
1. ✅ Use **Direct APK installation** (Option 1)
2. ✅ Test all features on your phone
3. ✅ Fix any bugs
4. ✅ Then publish to Google Play (Option 2) when ready

---

## Need Help?

- **APK won't install?** Check Android version compatibility
- **App crashes?** Check logs with `flutter run` connected to phone
- **Want to publish?** See `GOOGLE_PLAY_REQUIREMENTS.md` for detailed steps
