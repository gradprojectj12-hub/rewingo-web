# Wingo App Testing Guide

Complete guide for testing your Flutter application before publishing to Google Play.

## 📋 Table of Contents
1. [Prerequisites](#prerequisites)
2. [Initial Setup](#initial-setup)
3. [Running the App](#running-the-app)
4. [Testing Checklist](#testing-checklist)
5. [Feature Testing](#feature-testing)
6. [Device Testing](#device-testing)
7. [Release Build Testing](#release-build-testing)
8. [Troubleshooting](#troubleshooting)

---

## 🔧 Prerequisites

### Required Software:
- ✅ Flutter SDK installed
- ✅ Android Studio or VS Code with Flutter extensions
- ✅ Android SDK (for Android testing)
- ✅ Android Emulator or Physical Device

### Verify Installation:
```bash
flutter doctor
```

This will show any missing dependencies. Fix any issues before proceeding.

---

## 🚀 Initial Setup

### 1. Install Dependencies
```bash
cd "d:\final project collage"
flutter pub get
```

### 2. Check for Connected Devices
```bash
flutter devices
```

You should see at least one device (emulator or physical device).

### 3. Verify App Compiles
```bash
flutter analyze
```

This checks for code issues without running the app.

---

## 📱 Running the App

### Option 1: Run on Emulator

1. **Start Android Emulator:**
   - Open Android Studio
   - Go to Tools → Device Manager
   - Create/Start an Android Virtual Device (AVD)
   - Recommended: Android 10+ (API 29+)

2. **Run the app:**
   ```bash
   flutter run
   ```

### Option 2: Run on Physical Device

1. **Enable Developer Options on Android:**
   - Go to Settings → About Phone
   - Tap "Build Number" 7 times
   - Go back to Settings → Developer Options
   - Enable "USB Debugging"

2. **Connect Device:**
   - Connect phone via USB
   - Accept USB debugging prompt on phone

3. **Verify Connection:**
   ```bash
   flutter devices
   ```

4. **Run the app:**
   ```bash
   flutter run
   ```

### Option 3: Run in Debug Mode with Hot Reload
```bash
flutter run --debug
```
- Press `r` to hot reload
- Press `R` to hot restart
- Press `q` to quit

### Option 4: Run in Release Mode (for performance testing)
```bash
flutter run --release
```

---

## ✅ Testing Checklist

### Authentication Testing

#### Sign Up Flow
- [ ] **Navigate to Sign Up**
  - Tap "Create New Account" on welcome screen
  - Verify sign up screen appears

- [ ] **Form Validation**
  - Try submitting empty form → Should show validation errors
  - Enter invalid email (no @) → Should show error
  - Enter age < 1 or > 150 → Should show error
  - Enter password < 8 chars → Should show error
  - Enter password without uppercase → Should show error
  - Enter password without number → Should show error
  - Enter mismatched passwords → Should show error

- [ ] **Successful Sign Up**
  - Fill all fields correctly
  - Submit form
  - Should navigate to home screen
  - Should show welcome message with first name

- [ ] **Duplicate Email**
  - Sign up with same email twice
  - Should show "account already exists" error

#### Login Flow
- [ ] **Navigate to Login**
  - Tap "Log In" on welcome screen
  - Verify login screen appears

- [ ] **Form Validation**
  - Try submitting empty form → Should show errors
  - Enter invalid email format → Should show error

- [ ] **Login with Non-existent Account**
  - Enter random email/password
  - Should show "Invalid email or password" error

- [ ] **Successful Login**
  - Use credentials from sign up
  - Should navigate to home screen
  - Should show user's name

#### Logout
- [ ] **Logout from Settings**
  - Go to Settings tab
  - Tap "Logout"
  - Confirm logout dialog
  - Should return to welcome screen
  - Should not be able to access home without logging in

---

### Home Screen Testing

- [ ] **Welcome Message**
  - Shows "Welcome back, [FirstName]"
  - Displays correctly

- [ ] **Points Display**
  - Shows current points balance (default: 120)
  - Points card is visible and styled correctly

- [ ] **Quick Actions**
  - "Start Recycling" button navigates to Recycle tab
  - "Redeem Snacks" button navigates to Shop tab

- [ ] **Recent Activity**
  - Shows sample activity items
  - Displays icons, titles, and timestamps correctly

- [ ] **Navigation**
  - Bottom navigation bar works
  - Can switch between tabs

---

### Recycle Feature Testing

#### Recycle Screen
- [ ] **Initial Screen**
  - Shows QR scanner icon
  - Displays "Scan Machine QR Code" message
  - "Scan Machine QR" button is visible

- [ ] **Navigate to Scanner**
  - Tap "Scan Machine QR" button
  - QR scanner screen opens
  - Camera permission is requested (if not granted)

#### QR Scanner
- [ ] **Camera Permission**
  - First time: Permission dialog appears
  - Grant permission → Camera view opens
  - Deny permission → Should handle gracefully

- [ ] **Scanner UI**
  - Camera preview is visible
  - Green border overlay is shown
  - "Position QR code within frame" text is visible

- [ ] **QR Code Scanning**
  - Scan a valid QR code
  - Should navigate to Mode Selection screen
  - QR data should be passed correctly

- [ ] **Back Navigation**
  - Press back button
  - Should return to previous screen

#### Mode Selection
- [ ] **Screen Display**
  - Shows "QR Code scanned successfully" message
  - Two mode options visible:
    - Recycling Mode
    - Vending Mode

- [ ] **Recycling Mode**
  - Tap Recycling Mode card
  - Should navigate to Session Started screen
  - Should show recycling icon and green color

- [ ] **Vending Mode**
  - Tap Vending Mode card
  - Should navigate to Session Started screen
  - Should show shopping bag icon and orange color

#### Session Started
- [ ] **Session Information**
  - Shows selected mode name
  - Displays Session ID (timestamp-based)
  - Shows Machine QR data
  - Correct icon and color for selected mode

- [ ] **Return to Home**
  - Tap "Return to Home" button
  - Should navigate to home screen
  - Should be on Home tab

---

### Shop Feature Testing

- [ ] **Points Display**
  - Shows current points at top
  - Updates when points change

- [ ] **Snack Catalog**
  - Displays 6 snacks in grid layout
  - Each snack shows:
    - Icon
    - Name
    - Points cost
    - Redeem button

- [ ] **Insufficient Points**
  - Try to redeem snack with more points than available
  - Button should be disabled or show "Insufficient"
  - Should show error message if attempted

- [ ] **Successful Redemption**
  - Redeem snack with sufficient points
  - Should show success dialog
  - Points should decrease
  - Points display should update

- [ ] **Multiple Redemptions**
  - Redeem multiple snacks
  - Points should decrease correctly
  - Should handle edge case (exactly 0 points)

---

### Settings Screen Testing

- [ ] **User Information Display**
  - Shows user avatar (first letter of first name)
  - Displays full name
  - Shows email
  - Shows all user details (first name, last name, age, email)

- [ ] **Edit Profile**
  - Tap "Edit Profile"
  - Should show "coming soon" message (feature not implemented)

- [ ] **Logout**
  - Tap "Logout"
  - Confirmation dialog appears
  - Cancel → Stays on settings
  - Confirm → Logs out and returns to welcome screen

---

### Navigation Testing

- [ ] **Bottom Navigation**
  - All 4 tabs work: Home, Recycle, Shop, Settings
  - Selected tab is highlighted
  - Can switch between tabs smoothly

- [ ] **Deep Navigation**
  - Navigate to QR scanner from Home
  - Navigate through mode selection
  - Verify back navigation works correctly

- [ ] **Auth State Navigation**
  - When logged out, cannot access main screens
  - When logged in, cannot access login/signup directly
  - Auth gate redirects correctly

---

### UI/UX Testing

- [ ] **Theme**
  - Light theme displays correctly
  - Dark theme works (if device in dark mode)
  - Colors are consistent (green theme)

- [ ] **Responsive Design**
  - Test on different screen sizes
  - Text is readable
  - Buttons are tappable
  - Cards and layouts look good

- [ ] **Loading States**
  - Loading indicators show when fetching data
  - No blank screens during loading

- [ ] **Error Handling**
  - Error messages display clearly
  - App doesn't crash on errors
  - Graceful error recovery

---

## 🧪 Feature Testing Scenarios

### Complete User Journey 1: New User Sign Up
1. Open app → See welcome screen
2. Tap "Create New Account"
3. Fill sign up form with valid data
4. Submit → Navigate to home
5. See welcome message and points
6. Navigate to Shop → See snacks
7. Navigate to Settings → See profile
8. Logout → Return to welcome screen

### Complete User Journey 2: Existing User Login
1. Open app → See welcome screen
2. Tap "Log In"
3. Enter credentials from previous sign up
4. Submit → Navigate to home
5. Start recycling flow:
   - Go to Recycle tab
   - Tap "Scan Machine QR"
   - Grant camera permission
   - Scan QR code (or simulate)
   - Select Recycling Mode
   - See session started
   - Return to home

### Complete User Journey 3: Points Redemption
1. Login to app
2. Go to Shop tab
3. Check current points
4. Redeem a snack (if sufficient points)
5. Verify points decreased
6. Try to redeem expensive snack (if insufficient points)
7. Verify error message

---

## 📲 Device Testing

### Test on Multiple Devices

#### Minimum Requirements:
- Android 5.0 (API 21) or higher
- At least 2GB RAM
- Camera support (for QR scanning)

#### Recommended Test Devices:
1. **Small Screen** (e.g., 4.5-5 inches)
   - Verify UI fits properly
   - Text is readable
   - Buttons are accessible

2. **Medium Screen** (e.g., 5.5-6 inches)
   - Standard testing
   - Most common size

3. **Large Screen** (e.g., 6.5+ inches)
   - Verify layouts scale well
   - No excessive whitespace

4. **Different Android Versions:**
   - Android 8.0 (API 26)
   - Android 10 (API 29)
   - Android 12+ (API 31+)

### Physical Device Testing Checklist:
- [ ] Install app via `flutter run` or APK
- [ ] Test camera permission on real device
- [ ] Test QR scanning with real QR codes
- [ ] Test on different network conditions
- [ ] Test battery usage
- [ ] Test app behavior when phone is locked/unlocked
- [ ] Test app behavior when receiving calls/notifications

---

## 🏗️ Release Build Testing

### Build Release APK
```bash
flutter build apk --release
```

The APK will be at: `build/app/outputs/flutter-apk/app-release.apk`

### Build Release App Bundle (AAB) - For Google Play
```bash
flutter build appbundle --release
```

The AAB will be at: `build/app/outputs/bundle/release/app-release.aab`

### Install and Test Release Build

1. **Install APK on Device:**
   ```bash
   flutter install --release
   ```
   Or manually:
   ```bash
   adb install build/app/outputs/flutter-apk/app-release.apk
   ```

2. **Test Release Build:**
   - All features should work as in debug
   - App should be faster (release optimizations)
   - No debug information should be visible
   - Test all critical flows

3. **Performance Testing:**
   - App startup time
   - Screen transition smoothness
   - Memory usage
   - Battery consumption

---

## 🐛 Troubleshooting

### Common Issues and Solutions

#### Issue: "No devices found"
**Solution:**
- Check USB debugging is enabled
- Try `adb devices` to see connected devices
- Restart adb: `adb kill-server && adb start-server`
- Unplug and replug USB cable

#### Issue: "Camera permission denied"
**Solution:**
- Go to device Settings → Apps → Wingo → Permissions
- Manually grant camera permission
- Or uninstall and reinstall app

#### Issue: "App crashes on startup"
**Solution:**
- Check Flutter version: `flutter --version`
- Run `flutter clean`
- Run `flutter pub get`
- Check logs: `flutter run --verbose`

#### Issue: "QR scanner not working"
**Solution:**
- Verify camera permission is granted
- Test on physical device (emulator camera may not work)
- Check if QR code is valid
- Try different QR codes

#### Issue: "Points not updating"
**Solution:**
- Check SharedPreferences is working
- Verify points provider is refreshing
- Try hot restart (R key in terminal)

#### Issue: "Build fails"
**Solution:**
```bash
flutter clean
flutter pub get
cd android
./gradlew clean
cd ..
flutter build apk --release
```

---

## 📊 Testing Summary

### Pre-Publishing Checklist:
- [ ] All features tested and working
- [ ] Tested on at least 2 different devices
- [ ] Tested on different Android versions
- [ ] Release build created and tested
- [ ] No crashes or critical bugs
- [ ] Performance is acceptable
- [ ] UI looks good on all screen sizes
- [ ] All permissions work correctly
- [ ] Error handling works properly
- [ ] App works offline (where applicable)

---

## 🚀 Quick Test Commands

```bash
# Check for issues
flutter analyze

# Run tests (if you add unit tests)
flutter test

# Run on connected device
flutter run

# Build release APK
flutter build apk --release

# Build release AAB (for Play Store)
flutter build appbundle --release

# Check app size
flutter build apk --release --analyze-size

# Check for outdated packages
flutter pub outdated
```

---

## 💡 Testing Tips

1. **Use Hot Reload**: Make changes and see them instantly (press `r` in terminal)

2. **Use Flutter DevTools**: 
   ```bash
   flutter pub global activate devtools
   flutter pub global run devtools
   ```
   Then run app with `flutter run` and connect to DevTools

3. **Test Edge Cases:**
   - Very long names/emails
   - Special characters
   - Network disconnection
   - Low storage space
   - Background/foreground transitions

4. **Test Accessibility:**
   - Screen readers
   - Font scaling
   - High contrast mode

5. **Performance Testing:**
   - Monitor memory usage
   - Check for memory leaks
   - Test with slow network

---

## 📝 Next Steps After Testing

Once testing is complete:
1. Fix any bugs found
2. Optimize performance if needed
3. Prepare for Google Play submission
4. See `GOOGLE_PLAY_REQUIREMENTS.md` for publishing steps

---

## ❓ Need Help?

If you encounter issues:
1. Check Flutter documentation: https://docs.flutter.dev
2. Check error messages carefully
3. Use `flutter run --verbose` for detailed logs
4. Search Flutter GitHub issues
5. Ask on Flutter Discord or Stack Overflow

Happy Testing! 🎉
