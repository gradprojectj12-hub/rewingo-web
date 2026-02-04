# Database Quick Start Guide

Your database structure is now ready! Here's what you need to do:

## ✅ What's Been Created

1. **Database Models:**
   - ✅ `Activity` - User activity history
   - ✅ `Session` - Recycling sessions
   - ✅ `Redemption` - Redeemed items
   - ✅ `PointsTransaction` - Points transactions
   - ✅ `User` - Updated with Firestore support
   - ✅ `Snack` - Shop products

2. **Database Services:**
   - ✅ `DatabaseService` - Main database operations
   - ✅ `FirebaseAuthService` - Authentication with Firebase
   - ✅ `FirebasePointsService` - Points management

3. **Firebase Integration:**
   - ✅ Firebase initialization in `main.dart`
   - ✅ Dependencies added to `pubspec.yaml`

---

## 🚀 Next Steps

### 1. Set Up Firebase (Required)

Follow the steps in `FIREBASE_SETUP_STEPS.md`:

1. Create Firebase project
2. Add Android app
3. Download `google-services.json`
4. Configure build.gradle files
5. Create Firestore database
6. Set security rules

**OR** use FlutterFire CLI (easiest):
```bash
dart pub global activate flutterfire_cli
flutterfire configure
```

### 2. Install Dependencies

```bash
flutter pub get
```

### 3. Test Database Connection

1. Run the app: `flutter run`
2. Try signing up a new user
3. Check Firebase Console → Firestore → users collection
4. You should see the new user!

---

## 📊 Database Collections

Your Firestore will have these collections:

### `users`
- Stores user profiles
- Created automatically on signup

### `points`
- Tracks all points transactions
- Created automatically when points are earned/spent

### `activities`
- User activity history
- Created automatically for each action

### `sessions`
- Recycling sessions
- Created when user starts a session

### `snacks`
- Shop products catalog
- **You need to add these manually** (see below)

### `redemptions`
- Redeemed items history
- Created automatically on redemption

---

## 🛍️ Add Initial Snacks

You need to manually add snacks to Firestore:

1. Go to Firebase Console → Firestore Database
2. Click "Start collection"
3. Collection ID: `snacks`
4. Add these documents:

**Document 1:**
- Field: `name` (string) = "Chips"
- Field: `pointsCost` (number) = 30
- Field: `available` (boolean) = true
- Field: `imageUrl` (string) = ""

**Document 2:**
- Field: `name` (string) = "Chocolate Bar"
- Field: `pointsCost` (number) = 40
- Field: `available` (boolean) = true
- Field: `imageUrl` (string) = ""

**Document 3:**
- Field: `name` (string) = "Energy Drink"
- Field: `pointsCost` (number) = 50
- Field: `available` (boolean) = true
- Field: `imageUrl` (string) = ""

**Document 4:**
- Field: `name` (string) = "Water Bottle"
- Field: `pointsCost` (number) = 20
- Field: `available` (boolean) = true
- Field: `imageUrl` (string) = ""

**Document 5:**
- Field: `name` (string) = "Granola Bar"
- Field: `pointsCost` (number) = 25
- Field: `available` (boolean) = true
- Field: `imageUrl` (string) = ""

**Document 6:**
- Field: `name` (string) = "Soda"
- Field: `pointsCost` (number) = 35
- Field: `available` (boolean) = true
- Field: `imageUrl` (string) = ""

---

## 🔄 Migrating from Local Storage

Currently, your app uses `SharedPreferences` (local storage). To switch to Firebase:

1. **Update Auth Service:**
   - Replace `AuthService` with `FirebaseAuthService` in providers
   - Update sign up/login screens to use Firebase

2. **Update Points Service:**
   - Replace `PointsService` with `FirebasePointsService` in providers
   - Points will now sync to cloud

3. **Update Activity History:**
   - Use `DatabaseService.getActivities()` instead of static data
   - Activities will be real-time from Firestore

---

## 📝 Code Examples

### Using Database Service:

```dart
final database = DatabaseService();

// Get user
final user = await database.getUser(userId);

// Get activities
final activitiesStream = database.getActivities(userId);

// Get snacks
final snacksStream = database.getSnacks();
```

### Using Firebase Auth:

```dart
final authService = FirebaseAuthService();

// Sign up
final user = await authService.signUp(
  email: 'user@example.com',
  password: 'password123',
  firstName: 'John',
  lastName: 'Doe',
  age: 25,
);

// Sign in
final user = await authService.signIn('user@example.com', 'password123');

// Sign out
await authService.signOut();
```

---

## ⚠️ Important Notes

1. **Firebase is required** for database features to work
2. **App will still run** without Firebase, but database features won't work
3. **Security rules** must be set in Firestore Console
4. **Test mode** is fine for development, but update rules for production

---

## 🎯 Ready to Use!

Once Firebase is set up:
- ✅ Users can sign up/login
- ✅ Points are stored in cloud
- ✅ Activity history is real
- ✅ Sessions are tracked
- ✅ Redemptions are recorded
- ✅ Data syncs across devices

---

## 📞 Need Help?

See:
- `FIREBASE_SETUP_STEPS.md` - Detailed Firebase setup
- `DATABASE_SETUP.md` - Database schema and structure
- Firebase Console - For managing your database
