# Firebase Setup Steps for RewinGo App

Follow these steps to set up Firebase for your RewinGo app.

## 🚀 Quick Setup Guide

### Step 1: Create Firebase Project

1. Go to [Firebase Console](https://console.firebase.google.com)
2. Click "Add project"
3. Project name: **RewinGo** (or your preferred name)
4. Enable Google Analytics (optional but recommended)
5. Click "Create project"

### Step 2: Add Android App

1. In Firebase Console, click the **Android icon** (</>)
2. **Package name**: `com.example.wingo` (or your custom package name)
   - Find this in: `android/app/build.gradle` → `applicationId`
3. **App nickname**: "RewinGo Android"
4. **Debug signing certificate SHA-1** (optional for now)
5. Click **"Register app"**

### Step 3: Download Configuration File

1. Download `google-services.json`
2. **Place it in**: `android/app/` directory
3. **Important**: Replace the file if it already exists

### Step 4: Configure Android Build

1. Open `android/build.gradle` (project level)
2. Add to `dependencies`:
   ```gradle
   dependencies {
       classpath 'com.google.gms:google-services:4.4.0'
   }
   ```

3. Open `android/app/build.gradle`
4. Add at the **top** of the file:
   ```gradle
   plugins {
       id "com.google.gms.google-services"
   }
   ```

### Step 5: Install FlutterFire CLI (Recommended)

```bash
dart pub global activate flutterfire_cli
```

Then run:
```bash
flutterfire configure
```

This will automatically:
- Download configuration files
- Set up Firebase for both Android and iOS
- Generate the necessary code

### Step 6: Install Dependencies

```bash
flutter pub get
```

### Step 7: Set Up Firestore Database

1. In Firebase Console, go to **Firestore Database**
2. Click **"Create database"**
3. Choose **"Start in test mode"** (for development)
4. Select a location (choose closest to your users)
5. Click **"Enable"**

### Step 8: Set Security Rules

1. Go to Firestore Database → **Rules** tab
2. Copy the rules from `DATABASE_SETUP.md`
3. Paste and click **"Publish"**

### Step 9: Test the Setup

1. Run the app: `flutter run`
2. Try to sign up a new user
3. Check Firestore Console → **users** collection
4. You should see the new user document

---

## 📱 iOS Setup (Optional)

If you want to support iOS:

1. In Firebase Console, click **iOS icon**
2. **Bundle ID**: (from your iOS project)
3. Download `GoogleService-Info.plist`
4. Place in: `ios/Runner/` directory
5. Follow iOS setup instructions in Firebase Console

---

## 🔧 Manual Configuration (Alternative)

If you prefer not to use FlutterFire CLI:

### Android Configuration:

1. **Download `google-services.json`** from Firebase Console
2. Place in: `android/app/google-services.json`
3. Update `android/build.gradle`:
   ```gradle
   buildscript {
       dependencies {
           classpath 'com.google.gms:google-services:4.4.0'
       }
   }
   ```
4. Update `android/app/build.gradle`:
   ```gradle
   apply plugin: 'com.google.gms.google-services'
   ```

### Initialize Firebase in Code:

Update `lib/core/firebase/firebase_init.dart` with your Firebase config:

```dart
import 'package:firebase_core/firebase_core.dart';

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      // Web config
    } else if (Platform.isAndroid) {
      return const FirebaseOptions(
        apiKey: 'YOUR_API_KEY',
        appId: 'YOUR_APP_ID',
        messagingSenderId: 'YOUR_SENDER_ID',
        projectId: 'YOUR_PROJECT_ID',
        storageBucket: 'YOUR_STORAGE_BUCKET',
      );
    } else if (Platform.isIOS) {
      // iOS config
    }
    throw UnsupportedError('Platform not supported');
  }
}
```

**OR** use FlutterFire CLI which does this automatically!

---

## ✅ Verification Checklist

- [ ] Firebase project created
- [ ] Android app added to Firebase
- [ ] `google-services.json` downloaded and placed correctly
- [ ] `android/build.gradle` updated
- [ ] `android/app/build.gradle` updated
- [ ] Dependencies installed (`flutter pub get`)
- [ ] Firestore database created
- [ ] Security rules set
- [ ] App runs without Firebase errors
- [ ] Can sign up new user
- [ ] User appears in Firestore

---

## 🐛 Troubleshooting

### Error: "FirebaseApp not initialized"
- Make sure `google-services.json` is in `android/app/`
- Run `flutter clean` then `flutter pub get`
- Restart the app

### Error: "MissingPluginException"
- Run `flutter clean`
- Delete `build/` folder
- Run `flutter pub get`
- Rebuild: `flutter run`

### Error: "google-services.json not found"
- Verify file is in `android/app/google-services.json`
- Check file name is exactly `google-services.json`
- Re-download from Firebase Console if needed

### Build fails after adding Firebase
- Make sure Gradle version is compatible
- Update Android Gradle Plugin if needed
- Check `android/build.gradle` has google-services classpath

---

## 📚 Next Steps

After Firebase is set up:
1. Test authentication (sign up/login)
2. Test points system
3. Test activity history
4. Add initial snacks to Firestore
5. Test full user flow

---

## 💡 Need Help?

If you encounter issues:
1. Check Firebase Console for error logs
2. Verify all configuration files are in place
3. Check Flutter and Firebase versions compatibility
4. Review Firebase documentation
