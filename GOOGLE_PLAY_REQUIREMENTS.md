# Google Play Publishing Requirements for Flutter Apps

This guide covers all requirements and steps to publish your Flutter app on Google Play Store.

## 📋 Table of Contents
1. [Technical Requirements](#technical-requirements)
2. [Google Play Console Account](#google-play-console-account)
3. [App Configuration](#app-configuration)
4. [App Signing](#app-signing)
5. [Store Listing Requirements](#store-listing-requirements)
6. [Content Policy Compliance](#content-policy-compliance)
7. [Testing Requirements](#testing-requirements)
8. [Publishing Steps](#publishing-steps)

---

## 🔧 Technical Requirements

### 1. **Flutter SDK & Tools**
- ✅ Flutter SDK installed (you have this)
- ✅ Android Studio or VS Code with Flutter extensions
- ✅ Android SDK installed
- ✅ Java Development Kit (JDK) 8 or higher

### 2. **Android Build Configuration**
Your app needs proper configuration in `android/app/build.gradle`:
- ✅ Application ID (package name) - Currently: `com.example.wingo` ⚠️ **NEEDS CHANGE**
- ✅ Version code (incremental integer)
- ✅ Version name (user-visible version)
- ✅ Minimum SDK version (typically 21+)
- ✅ Target SDK version (latest recommended)

### 3. **App Signing**
- ⚠️ **REQUIRED**: Signing key for release builds
- Currently using debug signing (line 53 in build.gradle) - **MUST CHANGE**

### 4. **App Icon & Assets**
- App icon (1024x1024px for Play Store)
- Feature graphic (1024x500px)
- Screenshots (at least 2, up to 8)
- High-res icon (512x512px)

---

## 💼 Google Play Console Account

### Account Requirements:
1. **Google Account** - Personal or business Gmail account
2. **One-time Registration Fee**: $25 USD (one-time, lifetime)
3. **Developer Account Setup**:
   - Complete developer profile
   - Accept Developer Distribution Agreement
   - Provide payment information (for paid apps or in-app purchases)

### Account Types:
- **Personal Account**: For individual developers
- **Organization Account**: For companies/organizations (requires additional verification)

---

## ⚙️ App Configuration

### Critical Changes Needed:

#### 1. **Change Application ID**
Your current ID `com.example.wingo` is not allowed on Google Play. It must be:
- Unique (not used by another app)
- Follow reverse domain notation: `com.yourcompany.appname`
- Example: `com.wingo.recycle` or `com.yourname.wingo`

#### 2. **Version Management**
- **Version Code**: Incremental integer (1, 2, 3...) - must increase with each update
- **Version Name**: User-visible version (1.0.0, 1.0.1, etc.)

#### 3. **Minimum SDK Version**
- Recommended: Android 5.0 (API level 21) or higher
- Your app should work on Android 5.0+ for maximum compatibility

---

## 🔐 App Signing

### Why It's Critical:
- Google Play requires signed APK/AAB files
- Prevents unauthorized modifications
- Required for app updates

### Steps to Create Signing Key:

1. **Generate a keystore file:**
```bash
keytool -genkey -v -keystore ~/upload-keystore.jks -keyalg RSA -keysize 2048 -validity 10000 -alias upload
```

2. **Create key.properties file** (in `android/` directory):
```properties
storePassword=<password from previous step>
keyPassword=<password from previous step>
keyAlias=upload
storeFile=<location of the keystore file>
```

3. **Update build.gradle** to use the keystore (see configuration below)

---

## 📱 Store Listing Requirements

### Required Information:

1. **App Title**: 30 characters max
2. **Short Description**: 80 characters max
3. **Full Description**: 4000 characters max
4. **App Icon**: 512x512px (PNG, 32-bit)
5. **Feature Graphic**: 1024x500px (JPG or PNG)
6. **Screenshots**: 
   - Phone: At least 2, up to 8 (16:9 or 9:16)
   - Tablet: Optional but recommended
7. **Category**: Select appropriate category
8. **Content Rating**: Complete questionnaire
9. **Privacy Policy URL**: Required for apps that collect user data
10. **Contact Information**: Email address

### Optional but Recommended:
- Promotional video (YouTube)
- Additional graphics
- Localized listings (for multiple languages)

---

## ✅ Content Policy Compliance

Your app must comply with Google Play policies:

1. **Privacy Policy**: Required if your app:
   - Collects user data
   - Accesses personal information
   - Uses analytics
   - Has authentication features (your app has this!)

2. **Permissions**: Only request necessary permissions
   - Your camera permission is justified for QR scanning ✅

3. **Content Guidelines**:
   - No prohibited content
   - Age-appropriate content
   - No misleading information

4. **Security**:
   - No malware or harmful code
   - Secure data transmission (HTTPS)
   - Proper authentication handling

---

## 🧪 Testing Requirements

### Before Publishing:

1. **Internal Testing**:
   - Test on multiple Android devices
   - Test on different Android versions
   - Verify all features work correctly

2. **Closed Testing** (Recommended):
   - Share with beta testers
   - Collect feedback
   - Fix critical bugs

3. **Open Testing** (Optional):
   - Public beta testing
   - Larger user base for feedback

### Testing Checklist:
- ✅ App installs correctly
- ✅ App launches without crashes
- ✅ All features work (QR scanning, authentication, shop, etc.)
- ✅ Permissions are requested properly
- ✅ App handles errors gracefully
- ✅ Performance is acceptable
- ✅ UI works on different screen sizes

---

## 🚀 Publishing Steps

### Step 1: Prepare Your App
1. Update application ID
2. Configure app signing
3. Build release version
4. Test thoroughly

### Step 2: Create Google Play Console Account
1. Go to [play.google.com/console](https://play.google.com/console)
2. Sign in with Google account
3. Pay $25 registration fee
4. Complete developer profile

### Step 3: Create App in Console
1. Click "Create app"
2. Fill in app details
3. Accept declarations

### Step 4: Set Up App Content
1. Complete store listing
2. Upload graphics (icon, screenshots, feature graphic)
3. Write descriptions
4. Set app category
5. Complete content rating questionnaire

### Step 5: Prepare Release
1. Build release bundle (AAB format recommended)
2. Upload to Play Console
3. Fill in release notes
4. Set rollout percentage (start with 20% recommended)

### Step 6: Complete Required Sections
1. **Content Rating**: Complete questionnaire
2. **Privacy Policy**: Add URL (required for your app)
3. **Target Audience**: Set age restrictions
4. **Data Safety**: Declare data collection practices

### Step 7: Review and Publish
1. Review all information
2. Submit for review
3. Wait for approval (usually 1-3 days)
4. App goes live!

---

## 📝 Quick Action Items for Your App

### Immediate Actions Required:

1. **Change Application ID** from `com.example.wingo` to a unique ID
2. **Set up app signing** (create keystore and configure build.gradle)
3. **Update version information** in pubspec.yaml
4. **Create app icon** (1024x1024px)
5. **Prepare screenshots** (at least 2)
6. **Create privacy policy** (required for authentication features)
7. **Test on multiple devices**
8. **Build release bundle** (AAB format)

---

## 🔗 Useful Resources

- [Google Play Console](https://play.google.com/console)
- [Flutter App Publishing Guide](https://docs.flutter.dev/deployment/android)
- [Google Play Policy Center](https://play.google.com/about/developer-content-policy/)
- [App Signing Guide](https://docs.flutter.dev/deployment/android#signing-the-app)

---

## ⚠️ Important Notes

1. **Application ID is permanent** - Choose carefully, it cannot be changed after first release
2. **Version code must always increase** - Each update needs a higher version code
3. **Privacy Policy is mandatory** - Required for apps with authentication/data collection
4. **Review process takes time** - First submission may take 1-7 days
5. **Test thoroughly** - Rejections delay the process significantly

---

## 📞 Need Help?

If you need assistance with:
- Setting up app signing
- Changing application ID
- Building release version
- Creating privacy policy
- Any other configuration

Let me know and I can help you implement these changes!
