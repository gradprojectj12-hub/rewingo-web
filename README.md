# ReWinGo Flutter App

A Flutter application with QR scanning capabilities and multiple features, available on **Mobile (Android/iOS)** and **Web**.

## 🌟 Features

- ✅ **Cross-Platform**: Works on Android, iOS, and Web
- ✅ **User Authentication**: Secure login and registration
- ✅ **QR Code Scanning**: Scan QR codes to start recycling sessions
- ✅ **Points System**: Earn and redeem points for recycling
- ✅ **Product Shop**: Browse and redeem healthy products
- ✅ **Machine Locations**: Find nearby recycling machines
- ✅ **Activity History**: Track your recycling and redemption history
- ✅ **Bilingual Support**: Arabic and English interface
- ✅ **Responsive Design**: Optimized for mobile and web

## 📱 Platforms

### Mobile App (Android/iOS)
- Full camera-based QR scanning
- Native mobile experience
- Bottom navigation bar
- Optimized for touch interactions

### Web Application
- Accessible from any browser
- Sidebar navigation (desktop)
- Manual QR code input
- Responsive design for all screen sizes
- PWA support (installable)

## 🚀 Quick Start

### Prerequisites
- Flutter SDK 3.0 or higher
- Dart 3.0 or higher
- Android Studio / VS Code
- Firebase account (for backend features)

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd "final project collage"
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run on Mobile**
   ```bash
   # Android
   flutter run
   
   # iOS (Mac only)
   flutter run -d ios
   ```

4. **Run on Web**
   ```bash
   # Enable web support (first time only)
   flutter config --enable-web
   
   # Run in Chrome
   flutter run -d chrome
   ```

## 📦 Project Structure

```
lib/
├── app/              # App configuration and routing
├── core/
│   ├── firebase/     # Firebase initialization
│   ├── providers/    # Global state providers
│   ├── theme/        # App theming
│   ├── utils/        # Utility functions
│   └── widgets/      # Reusable widgets
├── features/
│   ├── auth/         # Authentication feature
│   ├── home/         # Home dashboard
│   ├── recycle/      # QR scanning/recycle feature
│   ├── shop/         # Product shop
│   └── settings/     # Settings feature
├── models/           # Data models
└── services/         # Business logic services
```

## 🔧 Setup Instructions

### Firebase Setup

1. Follow the guide in `FIREBASE_SETUP_STEPS.md`
2. Add your `google-services.json` (Android) and `GoogleService-Info.plist` (iOS)
3. Configure Firestore database
4. Set up security rules

### Web Setup

1. See `WEB_SETUP.md` for detailed web deployment instructions
2. Build for production: `flutter build web`
3. Deploy to Firebase Hosting, Netlify, or Vercel

## 📖 Documentation

- **FIREBASE_SETUP_STEPS.md**: Firebase configuration guide
- **WEB_SETUP.md**: Web deployment guide
- **DEVELOPMENT_DOCUMENTATION.md**: Complete development documentation
- **GRADUATION_PROJECT_SUMMARY.md**: Project summary for documentation

## 🎨 Features Details

### Authentication
- Email/password registration
- Profile picture upload
- Secure session management
- Persistent login

### QR Code Scanning
- **Mobile**: Real-time camera scanning
- **Web**: Manual QR code input
- Session initiation
- Machine communication

### Points System
- Earn points for recycling:
  - Small Bottle: 4 points
  - Large Bottle: 8 points
  - Can: 10 points
- Redeem points for products
- Transaction history

### Product Shop
- Healthy products catalog:
  - Protein Bar (40 points)
  - Balance Chips (35 points)
  - Forno Chips (35 points)
  - Dark Chocolate (45 points)
- Product images
- Points validation

### Machine Locations
- List of all machines
- Status indicators (Working, Maintenance, Out of Service)
- Distance calculation
- Location details

### Language Support
- English interface
- Arabic interface (RTL support)
- Language persistence
- Dynamic text switching

## 🔐 Security

- Firebase Authentication
- Firestore security rules
- Secure password storage
- User data protection

## 🧪 Testing

```bash
# Run tests
flutter test

# Run with coverage
flutter test --coverage
```

## 📱 Building for Production

### Android
```bash
flutter build apk --release
# or
flutter build appbundle --release
```

### iOS
```bash
flutter build ios --release
```

### Web
```bash
flutter build web --release
```

## 🌐 Deployment

### Mobile Apps
- **Android**: Google Play Store (see `GOOGLE_PLAY_REQUIREMENTS.md`)
- **iOS**: App Store

### Web App
- **Firebase Hosting**: Recommended
- **Netlify**: Easy drag-and-drop
- **Vercel**: Git-based deployment
- **GitHub Pages**: Free hosting

## 👥 Team Access

### Web Version
Once deployed, share the web URL with your team:
- Access from any device
- No installation required
- Same features as mobile (except camera QR scanning)
- Can be installed as PWA

### Mobile Version
- Distribute APK (Android) or IPA (iOS)
- Or publish to app stores

## 🛠️ Development

### Running in Development Mode
```bash
# Mobile
flutter run

# Web
flutter run -d chrome

# With hot reload
# Press 'r' in terminal or save file
```

### Code Structure
- **Feature-based architecture**
- **Riverpod for state management**
- **GoRouter for navigation**
- **Clean code principles**

## 📝 Environment Variables

Create a `.env` file (optional):
```
FIREBASE_API_KEY=your_api_key
FIREBASE_PROJECT_ID=your_project_id
```

## 🐛 Troubleshooting

### Common Issues

**Issue**: Firebase not working
- **Solution**: Check `FIREBASE_SETUP_STEPS.md` and ensure configuration files are in place

**Issue**: Web app not loading
- **Solution**: Run `flutter clean && flutter pub get && flutter build web`

**Issue**: QR Scanner not working on web
- **Solution**: This is expected - use manual input on web, or use mobile app for camera scanning

**Issue**: Build errors
- **Solution**: Ensure Flutter SDK is up to date: `flutter upgrade`

## 📄 License

[Your License Here]

## 👨‍💻 Author

[Your Name]

## 🙏 Acknowledgments

- Flutter team
- Firebase team
- Open source community

---

## 📞 Support

For issues or questions:
1. Check documentation files
2. Review troubleshooting section
3. Contact development team

---

**Version**: 1.0.0  
**Last Updated**: 2026
