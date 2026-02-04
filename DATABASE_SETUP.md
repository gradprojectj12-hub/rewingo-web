# Database Setup Guide for RewinGo App

This guide will help you set up Firebase Firestore database for your RewinGo app.

## 🎯 Database Solution: Firebase Firestore

**Why Firebase?**
- ✅ Easy to set up
- ✅ Real-time updates
- ✅ Free tier (generous for small apps)
- ✅ Built-in authentication
- ✅ Secure by default
- ✅ Works with Flutter seamlessly

---

## 📋 Step 1: Create Firebase Project

1. **Go to Firebase Console:**
   - Visit [console.firebase.google.com](https://console.firebase.google.com)
   - Sign in with your Google account

2. **Create New Project:**
   - Click "Add project"
   - Project name: "RewinGo" (or your preferred name)
   - Enable Google Analytics (optional but recommended)
   - Click "Create project"

3. **Add Android App:**
   - Click Android icon
   - Package name: `com.example.wingo` (or your custom package)
   - App nickname: "RewinGo Android"
   - Register app

4. **Download Configuration File:**
   - Download `google-services.json`
   - Place it in: `android/app/` directory

5. **Add iOS App (if needed):**
   - Click iOS icon
   - Bundle ID: (from your iOS project)
   - Download `GoogleService-Info.plist`
   - Place it in: `ios/Runner/` directory

---

## 📦 Step 2: Install Firebase Dependencies

Add these to your `pubspec.yaml`:

```yaml
dependencies:
  # ... existing dependencies ...
  
  # Firebase
  firebase_core: ^2.24.0
  firebase_auth: ^4.15.0
  cloud_firestore: ^4.13.0
  
  # Optional but recommended
  firebase_storage: ^11.5.0  # For images
  firebase_analytics: ^10.7.0  # For analytics
```

---

## 🗄️ Step 3: Database Structure

### Collections:

1. **users** - User profiles
2. **points** - Points transactions
3. **activities** - User activity history
4. **sessions** - Recycling sessions
5. **snacks** - Shop products
6. **redemptions** - Redeemed items

---

## 📊 Database Schema

### Collection: `users`
```json
{
  "id": "user123",
  "firstName": "John",
  "lastName": "Doe",
  "email": "john@example.com",
  "age": 25,
  "points": 120,
  "createdAt": "2026-01-25T10:00:00Z",
  "updatedAt": "2026-01-25T10:00:00Z"
}
```

### Collection: `points`
```json
{
  "id": "point123",
  "userId": "user123",
  "amount": 50,
  "type": "earned", // or "spent"
  "source": "recycling_session", // or "redemption"
  "sessionId": "session123", // optional
  "redemptionId": "redeem123", // optional
  "timestamp": "2026-01-25T10:00:00Z"
}
```

### Collection: `activities`
```json
{
  "id": "activity123",
  "userId": "user123",
  "type": "recycling", // or "redemption"
  "title": "Recycling Session",
  "subtitle": "Earned 50 points",
  "points": 50,
  "timestamp": "2026-01-25T10:00:00Z",
  "metadata": {
    "sessionId": "session123",
    "machineQR": "QR_CODE_DATA"
  }
}
```

### Collection: `sessions`
```json
{
  "id": "session123",
  "userId": "user123",
  "machineQR": "QR_CODE_DATA",
  "mode": "recycling", // or "vending"
  "status": "completed", // or "active", "cancelled"
  "pointsEarned": 50,
  "startedAt": "2026-01-25T10:00:00Z",
  "endedAt": "2026-01-25T10:15:00Z"
}
```

### Collection: `snacks`
```json
{
  "id": "snack1",
  "name": "Chips",
  "pointsCost": 30,
  "imageUrl": "https://...",
  "category": "snacks",
  "available": true,
  "createdAt": "2026-01-25T10:00:00Z"
}
```

### Collection: `redemptions`
```json
{
  "id": "redeem123",
  "userId": "user123",
  "snackId": "snack1",
  "snackName": "Chips",
  "pointsSpent": 30,
  "timestamp": "2026-01-25T10:00:00Z",
  "status": "completed"
}
```

---

## 🔐 Firebase Security Rules

Set up Firestore security rules in Firebase Console:

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Users - users can only read/write their own data
    match /users/{userId} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
    }
    
    // Points - users can only access their own points
    match /points/{pointId} {
      allow read, write: if request.auth != null && 
        resource.data.userId == request.auth.uid;
    }
    
    // Activities - users can only access their own activities
    match /activities/{activityId} {
      allow read, write: if request.auth != null && 
        resource.data.userId == request.auth.uid;
    }
    
    // Sessions - users can only access their own sessions
    match /sessions/{sessionId} {
      allow read, write: if request.auth != null && 
        resource.data.userId == request.auth.uid;
    }
    
    // Snacks - everyone can read, only admins can write
    match /snacks/{snackId} {
      allow read: if request.auth != null;
      allow write: if false; // Only admins (configure separately)
    }
    
    // Redemptions - users can only access their own redemptions
    match /redemptions/{redemptionId} {
      allow read, write: if request.auth != null && 
        resource.data.userId == request.auth.uid;
    }
  }
}
```

---

## 🚀 Next Steps

After setting up Firebase, I'll help you:
1. Initialize Firebase in your app
2. Create database service classes
3. Update existing services to use Firestore
4. Migrate from local storage to database

Let me know when you've completed the Firebase setup, and I'll help you integrate it!
