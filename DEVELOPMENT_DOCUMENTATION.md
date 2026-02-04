# ReWinGo Mobile Application - Development Documentation

## Table of Contents
1. [Project Overview](#1-project-overview)
2. [Technology Stack](#2-technology-stack)
3. [System Architecture](#3-system-architecture)
4. [Development Methodology](#4-development-methodology)
5. [Frontend Development](#5-frontend-development)
6. [Backend Development](#6-backend-development)
7. [Database Design](#7-database-design)
8. [Feature Implementation](#8-feature-implementation)
9. [Testing and Quality Assurance](#9-testing-and-quality-assurance)
10. [Deployment and Configuration](#10-deployment-and-configuration)
11. [Conclusion](#11-conclusion)

---

## 1. Project Overview

### 1.1 Project Description
ReWinGo is a mobile application designed to promote environmental sustainability through a recycling rewards system. The application enables users to recycle items at smart recycling machines, earn points, and redeem those points for healthy products. The system integrates QR code scanning technology to initiate recycling sessions and provides a comprehensive platform for managing user accounts, transactions, and machine locations.

### 1.2 Objectives
- Develop a user-friendly mobile application for recycling management
- Implement a points-based reward system to incentivize recycling
- Provide real-time machine location and status information
- Create a bilingual interface (Arabic and English) for broader accessibility
- Integrate QR code scanning for seamless user experience
- Design a scalable backend infrastructure using cloud services

### 1.3 Target Users
- Environmentally conscious individuals
- Community members seeking to reduce waste
- Users interested in earning rewards through sustainable practices

---

## 2. Technology Stack

### 2.1 Frontend Technologies
- **Flutter Framework (Dart)**: Cross-platform mobile development framework
  - Version: Flutter SDK 3.0+
  - Language: Dart 3.0+
  - Rationale: Single codebase for Android and iOS, excellent performance, rich widget library

- **State Management**: Flutter Riverpod 2.5.1
  - Purpose: Managing application state, user authentication, language preferences, and points balance
  - Benefits: Type-safe, testable, and efficient state management

- **Navigation**: GoRouter 14.0.0
  - Purpose: Declarative routing and navigation management
  - Features: Deep linking, route guards, nested navigation

- **UI Components**: Material Design 3
  - Custom theme implementation with green color scheme
  - Responsive layouts for various screen sizes
  - Dark mode support

### 2.2 Backend Technologies
- **Firebase Authentication**: User authentication and authorization
  - Email/password authentication
  - User session management
  - Secure token handling

- **Cloud Firestore**: NoSQL cloud database
  - Real-time data synchronization
  - Scalable document-based storage
  - Offline support capabilities

- **Firebase Storage**: File storage service
  - User profile picture storage
  - Product image management

### 2.3 Additional Libraries and Tools
- **mobile_scanner**: QR code scanning functionality
- **shared_preferences**: Local data persistence
- **image_picker**: Profile picture selection
- **cached_network_image**: Efficient image loading and caching
- **intl**: Internationalization support

---

## 3. System Architecture

### 3.1 Architecture Pattern
The application follows a **Feature-Based Architecture** combined with **Clean Architecture** principles:

```
lib/
├── app/                    # Application configuration
│   └── app.dart           # Main app widget and routing
├── core/                  # Core functionality
│   ├── firebase/         # Firebase initialization
│   ├── providers/        # Global state providers
│   ├── theme/            # App theming
│   └── widgets/          # Reusable widgets
├── features/              # Feature modules
│   ├── auth/             # Authentication feature
│   ├── home/             # Home dashboard
│   ├── recycle/          # Recycling functionality
│   ├── shop/             # Product shop
│   └── settings/         # Settings and preferences
├── models/                # Data models
└── services/              # Business logic services
```

### 3.2 Data Flow
1. **User Input** → UI Layer (Screens/Widgets)
2. **State Management** → Riverpod Providers
3. **Business Logic** → Service Layer
4. **Data Persistence** → Firebase/SharedPreferences
5. **Response** → State Update → UI Refresh

---

## 4. Development Methodology

### 4.1 Development Process
The project was developed using an **Iterative and Incremental Development** approach:

1. **Planning Phase**
   - Requirements analysis
   - Technology selection
   - Architecture design
   - Database schema design

2. **Design Phase**
   - UI/UX mockups
   - Component structure planning
   - API integration planning
   - Security considerations

3. **Implementation Phase**
   - Feature-by-feature development
   - Continuous integration
   - Code review and refactoring
   - Testing at each iteration

4. **Testing Phase**
   - Unit testing
   - Integration testing
   - User acceptance testing
   - Performance testing

5. **Deployment Phase**
   - Build configuration
   - App signing
   - Store preparation
   - Documentation

### 4.2 Version Control
- Git for version control
- Feature branch workflow
- Commit message conventions
- Code review process

---

## 5. Frontend Development

### 5.1 Project Setup

#### 5.1.1 Flutter Project Initialization
```bash
flutter create wingo
cd wingo
```

#### 5.1.2 Dependencies Installation
Created `pubspec.yaml` with required dependencies:
- Core Flutter packages
- Firebase packages (core, auth, firestore)
- State management (riverpod)
- Navigation (go_router)
- Utility packages (image_picker, cached_network_image, etc.)

#### 5.1.3 Project Structure Setup
Organized codebase into feature-based modules for maintainability and scalability.

### 5.2 User Interface Development

#### 5.2.1 Theme Configuration
Developed a custom theme system (`app_theme.dart`) with:
- Primary green color scheme (#10B981) representing environmental sustainability
- Material Design 3 components
- Light and dark theme support
- Consistent typography and spacing

#### 5.2.2 Authentication Screens
**Login Screen** (`login_screen.dart`):
- Email and password input fields
- Form validation
- Error handling
- Navigation to signup screen

**Signup Screen** (`signup_screen.dart`):
- User registration form (first name, last name, age, email, password)
- Profile picture selection using ImagePicker
- Form validation
- Integration with authentication service

**Auth Gate** (`auth_gate.dart`):
- Authentication state management
- Automatic navigation based on login status
- Session persistence

#### 5.2.3 Home Dashboard
**Home Screen** (`home_screen.dart`):
- User welcome message with personalized greeting
- Points balance display
- Quick action buttons:
  - Scan QR Code button for initiating recycling sessions
  - Find Machines button for locating nearby recycling machines
- Recent activity section
- Bilingual support (Arabic/English)

#### 5.2.4 Recycling Feature
**QR Scanner Screen** (`qr_scanner_screen.dart`):
- Camera integration using mobile_scanner package
- Real-time QR code detection
- Session initiation upon successful scan
- Error handling for camera permissions

**Session Started Screen** (`session_started_screen.dart`):
- Confirmation of successful QR scan
- Instructions for physical machine interaction
- Session status display

**Machine Info Screen** (`machine_info_screen.dart`):
- Comprehensive guide for machine usage
- Points information:
  - Small Bottle: 4 points
  - Large Bottle: 8 points
  - Can: 10 points
- Step-by-step instructions
- Bilingual content

**Machine Locations Screen** (`machine_locations_screen.dart`):
- List of available recycling machines
- Machine status indicators (Working, Maintenance, Out of Service)
- Distance calculation
- Location details (name, address)
- Visual status badges

#### 5.2.5 Shop Feature
**Shop Screen** (`shop_screen.dart`):
- Product catalog display using GridView
- Product items:
  - Protein Bar (40 points)
  - Balance Chips (35 points)
  - Forno Chips (35 points)
  - Dark Chocolate (45 points)
- Product images using CachedNetworkImage
- Points cost display
- Redeem functionality
- Insufficient points handling

#### 5.2.6 Settings Screen
**Settings Screen** (`settings_screen.dart`):
- Language selection (English/Arabic)
- User profile information
- App preferences
- Logout functionality

#### 5.2.7 History Screen
**History Screen** (`history_screen.dart`):
- Activity history list
- Transaction records (recycling sessions, redemptions)
- Timestamp display
- Points earned/spent information

#### 5.2.8 Navigation System
**Main Shell** (`main_shell.dart`):
- Bottom navigation bar with 5 tabs:
  1. Home
  2. History
  3. Products (Shop)
  4. Reference (Machine Info)
  5. Settings
- IndexedStack for efficient screen management
- Dynamic labels based on selected language

### 5.3 State Management Implementation

#### 5.3.1 Language Provider
Created `language_provider.dart` using Riverpod StateNotifier:
- Manages application language state (English/Arabic)
- Persists language preference using SharedPreferences
- Provides language code for localization
- Notifies UI components of language changes

#### 5.3.2 Authentication Provider
Implemented `auth_provider.dart`:
- Tracks user authentication state
- Manages current user information
- Handles login/logout operations

#### 5.3.3 Points Provider
Developed `points_provider.dart`:
- Manages user points balance
- Updates points after transactions
- Provides points-related business logic

#### 5.3.4 Tab Index Provider
Created `tabIndexProvider`:
- Manages bottom navigation bar state
- Controls screen switching

### 5.4 Internationalization (i18n)
- Implemented bilingual support (English and Arabic)
- Dynamic text switching based on user preference
- RTL (Right-to-Left) layout support for Arabic
- Language persistence across app restarts

### 5.5 Image Handling
- Profile picture selection during signup
- Product image loading with caching
- Placeholder images for loading states
- Error handling for failed image loads

---

## 6. Backend Development

### 6.1 Firebase Integration

#### 6.1.1 Firebase Project Setup
1. Created Firebase project in Firebase Console
2. Configured Android app with package name: `com.example.wingo`
3. Downloaded `google-services.json` configuration file
4. Placed configuration file in `android/app/` directory

#### 6.1.2 Firebase Initialization
Created `firebase_init.dart`:
- Initializes Firebase Core
- Configures Firebase services
- Handles initialization errors gracefully
- Provides fallback for development without Firebase

#### 6.1.3 Firebase Authentication Setup
- Configured Email/Password authentication method
- Implemented user registration
- Implemented user login
- Session management
- Password reset functionality (prepared)

### 6.2 Service Layer Development

#### 6.2.1 Authentication Service
**AuthService** (`auth_service.dart`):
- User registration with profile data
- User login with credentials validation
- Session management using SharedPreferences
- Current user retrieval
- Logout functionality

**FirebaseAuthService** (`firebase_auth_service.dart`):
- Firebase Authentication integration
- User creation in Firebase Auth
- Email/password authentication
- Token management
- Error handling

#### 6.2.2 Database Service
**DatabaseService** (`database_service.dart`):
- Firestore database operations
- User document management
- Points transaction recording
- Activity history storage
- Real-time data synchronization

**DatabaseSetupService** (`database_setup_service.dart`):
- Initial database structure creation
- Default data seeding
- Collection initialization

#### 6.2.3 Points Service
**PointsService** (`points_service.dart`):
- Points calculation logic
- Points addition (recycling rewards)
- Points deduction (redemptions)
- Points balance updates
- Transaction history

**FirebasePointsService** (`firebase_points_service.dart`):
- Firebase-integrated points management
- Real-time points synchronization
- Transaction logging in Firestore

---

## 7. Database Design

### 7.1 Database Selection
**Cloud Firestore** was selected as the primary database due to:
- Real-time synchronization
- Scalability
- Offline support
- NoSQL flexibility
- Integration with Firebase ecosystem

### 7.2 Data Models

#### 7.2.1 User Model
```dart
class User {
  String id;
  String firstName;
  String lastName;
  int age;
  String email;
  int points;
  String? profilePictureUrl;
  DateTime? createdAt;
  DateTime? updatedAt;
}
```

**Firestore Collection**: `users`
**Document Structure**:
```json
{
  "firstName": "string",
  "lastName": "string",
  "age": "number",
  "email": "string",
  "points": "number",
  "profilePictureUrl": "string (optional)",
  "createdAt": "timestamp",
  "updatedAt": "timestamp"
}
```

#### 7.2.2 Points Transaction Model
```dart
class PointsTransaction {
  String id;
  String userId;
  int points;
  String type; // 'earned' or 'spent'
  String description;
  DateTime timestamp;
}
```

**Firestore Collection**: `points_transactions`
**Document Structure**:
```json
{
  "userId": "string",
  "points": "number",
  "type": "string",
  "description": "string",
  "timestamp": "timestamp"
}
```

#### 7.2.3 Session Model
```dart
class Session {
  String id;
  String userId;
  String qrData;
  String? modeType;
  DateTime startTime;
  DateTime? endTime;
  int? pointsEarned;
}
```

**Firestore Collection**: `sessions`

#### 7.2.4 Redemption Model
```dart
class Redemption {
  String id;
  String userId;
  String productId;
  String productName;
  int pointsCost;
  DateTime timestamp;
}
```

**Firestore Collection**: `redemptions`

#### 7.2.5 Activity Model
```dart
class Activity {
  String id;
  String userId;
  String type;
  String title;
  String description;
  int points;
  DateTime timestamp;
}
```

**Firestore Collection**: `activities`

#### 7.2.6 Machine Model
```dart
class Machine {
  String id;
  String name;
  String address;
  double latitude;
  double longitude;
  MachineStatus status;
  double? distance;
}
```

**Firestore Collection**: `machines`

### 7.3 Database Security Rules
Implemented Firestore security rules:
- User authentication required for data access
- Users can only read/write their own data
- Points transactions are append-only
- Admin-level access for machine management

### 7.4 Data Relationships
- **Users** → **Points Transactions** (One-to-Many)
- **Users** → **Sessions** (One-to-Many)
- **Users** → **Redemptions** (One-to-Many)
- **Users** → **Activities** (One-to-Many)

---

## 8. Feature Implementation

### 8.1 Authentication System

#### 8.1.1 User Registration
**Implementation Steps**:
1. Created signup form with validation
2. Integrated ImagePicker for profile picture selection
3. Implemented form validation (email format, password strength, required fields)
4. Created user account in Firebase Authentication
5. Stored user profile in Firestore
6. Saved profile picture to Firebase Storage
7. Initialized user points balance (default: 120 points)
8. Created user session

**Code Structure**:
- `signup_screen.dart`: UI and form handling
- `auth_service.dart`: Registration logic
- `firebase_auth_service.dart`: Firebase integration
- `database_service.dart`: User data storage

#### 8.1.2 User Login
**Implementation Steps**:
1. Created login form
2. Implemented email/password validation
3. Authenticated user with Firebase
4. Retrieved user data from Firestore
5. Initialized user session
6. Navigated to home screen

#### 8.1.3 Session Management
- Persistent login using SharedPreferences
- Automatic session restoration on app launch
- Secure token storage
- Session timeout handling

### 8.2 QR Code Scanning

#### 8.2.1 Camera Integration
**Implementation Steps**:
1. Added camera permissions to AndroidManifest.xml and Info.plist
2. Integrated mobile_scanner package
3. Created QR scanner widget with camera preview
4. Implemented barcode detection callback
5. Added error handling for camera permissions
6. Implemented QR code validation

**Technical Details**:
- Uses device camera for real-time scanning
- Processes QR code data upon detection
- Navigates to session started screen
- Handles invalid QR codes gracefully

### 8.3 Points System

#### 8.3.1 Points Earning
- Points awarded after successful recycling session
- Points calculated based on item type:
  - Small Bottle: 4 points
  - Large Bottle: 8 points
  - Can: 10 points
- Points added to user balance in real-time
- Transaction recorded in Firestore

#### 8.3.2 Points Redemption
- Points deducted when redeeming products
- Validation to ensure sufficient points
- Transaction logging
- Product delivery confirmation (prepared)

### 8.4 Machine Location System

#### 8.4.1 Machine Data Model
- Created Machine model with location data
- Implemented status tracking (Working, Maintenance, Out of Service)
- Added distance calculation capability

#### 8.4.2 Location Display
- List view of all machines
- Status indicators with color coding
- Distance display (when location services available)
- Machine details (name, address, status)

### 8.5 Product Shop

#### 8.5.1 Product Catalog
- Defined product model (Snack)
- Created product list with healthy items
- Integrated product images from network
- Implemented image caching for performance

#### 8.5.2 Redemption Process
- Product selection
- Points validation
- Redemption confirmation
- Points deduction
- Transaction recording

### 8.6 Language Switching

#### 8.6.1 Implementation
- Created language provider using Riverpod
- Implemented language state management
- Added language persistence using SharedPreferences
- Created bilingual UI components
- Implemented dynamic text switching

#### 8.6.2 UI Updates
- All screens support bilingual content
- Navigation labels switch language
- Form labels and buttons translated
- Error messages in both languages

### 8.7 App Icon Design

#### 8.7.1 Icon Creation
- Designed green basket icon with recycling symbol
- Created vector drawable for Android
- Configured adaptive icon for different screen densities
- Set green color scheme (#10B981)

---

## 9. Testing and Quality Assurance

### 9.1 Testing Strategy

#### 9.1.1 Unit Testing
- Service layer testing
- Model validation testing
- Business logic testing

#### 9.1.2 Integration Testing
- Firebase integration testing
- Authentication flow testing
- Points system integration testing

#### 9.1.3 UI Testing
- Screen navigation testing
- Form validation testing
- User interaction testing

#### 9.1.4 Manual Testing
- Feature functionality verification
- Cross-device testing
- Performance testing
- Error scenario testing

### 9.2 Quality Assurance Measures
- Code review process
- Error handling implementation
- Input validation
- Security considerations
- Performance optimization

---

## 10. Deployment and Configuration

### 10.1 Android Configuration

#### 10.1.1 Build Configuration
- Configured `android/app/build.gradle`:
  - Application ID: `com.example.wingo`
  - Minimum SDK: 21 (Android 5.0)
  - Target SDK: Latest Android version
  - Version code and version name

#### 10.1.2 Permissions
- Camera permission for QR scanning
- Internet permission for network operations
- Location permission (optional, for machine locations)

#### 10.1.3 App Icon
- Configured adaptive icon
- Created launcher icons for all densities
- Set app name in AndroidManifest.xml

### 10.2 iOS Configuration (Prepared)
- Info.plist configuration
- Camera usage description
- App icon assets
- Bundle identifier setup

### 10.3 Build Process
1. Clean build: `flutter clean`
2. Get dependencies: `flutter pub get`
3. Build APK: `flutter build apk`
4. Build App Bundle: `flutter build appbundle`

### 10.4 Firebase Configuration
- Firebase project setup
- Android app registration
- Firestore database creation
- Security rules configuration
- Storage bucket setup

---

## 11. Conclusion

### 11.1 Project Summary
The ReWinGo mobile application successfully implements a comprehensive recycling rewards system with the following achievements:

1. **User-Friendly Interface**: Intuitive design with bilingual support
2. **Robust Backend**: Scalable Firebase infrastructure
3. **Real-Time Features**: QR scanning, points management, machine locations
4. **Security**: Secure authentication and data protection
5. **Performance**: Optimized image loading, efficient state management

### 11.2 Technical Achievements
- Cross-platform development using Flutter
- Cloud-based backend with Firebase
- Real-time data synchronization
- Offline capability preparation
- Scalable architecture

### 11.3 Future Enhancements
- Push notifications for points updates
- Social features (leaderboards, sharing)
- Advanced analytics dashboard
- Machine status real-time updates
- GPS integration for accurate distance calculation
- Payment integration for premium features

### 11.4 Lessons Learned
- Importance of proper architecture planning
- Benefits of feature-based code organization
- Value of state management solutions
- Significance of user experience design
- Necessity of comprehensive testing

### 11.5 Project Statistics
- **Total Development Time**: [Your estimate]
- **Lines of Code**: Approximately [Your count]
- **Features Implemented**: 8 major features
- **Screens Developed**: 10+ screens
- **Database Collections**: 6 collections
- **Third-Party Libraries**: 10+ packages

---

## Appendix A: Key Code Snippets

### A.1 State Management Example
```dart
// Language Provider
final languageProvider = StateNotifierProvider<LanguageNotifier, AppLanguage>((ref) {
  return LanguageNotifier();
});

class LanguageNotifier extends StateNotifier<AppLanguage> {
  LanguageNotifier() : super(AppLanguage.english) {
    _loadLanguage();
  }
  
  Future<void> _loadLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    final languageCode = prefs.getString('app_language') ?? 'en';
    state = languageCode == 'ar' ? AppLanguage.arabic : AppLanguage.english;
  }
  
  Future<void> setLanguage(AppLanguage language) async {
    state = language;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('app_language', 
      language == AppLanguage.arabic ? 'ar' : 'en');
  }
}
```

### A.2 Firebase Integration Example
```dart
// Firebase Initialization
Future<void> initializeFirebase() async {
  try {
    await Firebase.initializeApp();
    print('Firebase initialized successfully');
  } catch (e) {
    print('Firebase initialization failed: $e');
  }
}
```

### A.3 QR Scanner Implementation
```dart
// QR Code Scanning
MobileScanner(
  controller: controller,
  onDetect: (barcode) {
    if (barcode.rawValue != null) {
      // Process QR code
      context.push('/recycle/session-started', 
        extra: {'qrData': barcode.rawValue});
    }
  },
)
```

---

## Appendix B: Project Dependencies

### B.1 Core Dependencies
- flutter: SDK
- cupertino_icons: ^1.0.2
- go_router: ^14.0.0
- flutter_riverpod: ^2.5.1
- mobile_scanner: ^5.2.3
- shared_preferences: ^2.2.2

### B.2 Firebase Dependencies
- firebase_core: ^2.24.0
- firebase_auth: ^4.15.0
- cloud_firestore: ^4.13.0

### B.3 Utility Dependencies
- intl: ^0.18.1
- image_picker: ^1.0.7
- cached_network_image: ^3.3.1

---

## References

1. Flutter Documentation: https://flutter.dev/docs
2. Firebase Documentation: https://firebase.google.com/docs
3. Riverpod Documentation: https://riverpod.dev
4. Material Design Guidelines: https://material.io/design
5. Dart Language Specification: https://dart.dev/guides

---

**Document Version**: 1.0  
**Last Updated**: [Current Date]  
**Author**: [Your Name]  
**Project**: ReWinGo Mobile Application
