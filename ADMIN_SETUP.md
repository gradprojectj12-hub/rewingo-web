# Admin Panel Setup Guide

## Overview
The ReWinGo application now includes a complete **Admin Panel** for managing and monitoring the client application.

## Features

### Admin Dashboard
- **Real-time Statistics**: Total users, new signups, sessions, redemptions
- **Points Summary**: Total earned, spent, and in circulation
- **Recent Activity**: Live feed of new user signups
- **Quick Overview**: Key metrics at a glance

### User Management
- **View All Users**: Complete list of all registered users
- **New Signups**: Highlighted new users (within 24 hours)
- **Edit User Points**: Manually adjust user points balance
- **Delete Users**: Remove users from the system
- **User Details**: View user profile, email, points, signup date

### Statistics & Analytics
- **Total Users**: Count of all registered users
- **New Signups Today**: Daily signup tracking
- **Total Sessions**: All recycling sessions
- **Total Redemptions**: Product redemptions count
- **Points Analytics**: Earned vs Spent points

### Real-time Monitoring
- **Live Signup Feed**: See new users as they register
- **Recent Sessions**: Monitor recycling activity
- **Recent Redemptions**: Track product redemptions

## Setup Instructions

### Step 1: Create Admin Account in Firebase

1. **Go to Firebase Console** → Authentication
2. **Add User** manually with email/password
3. **Note the User ID** (UID) from Firebase Auth

### Step 2: Add Admin to Firestore

1. **Go to Firestore Database** in Firebase Console
2. **Create Collection**: `admins`
3. **Add Document** with the UID from Step 1:
   ```json
   {
     "email": "admin@rewingo.com",
     "name": "Admin Name",
     "isActive": true,
     "createdAt": [server timestamp],
     "lastLogin": [server timestamp]
   }
   ```

### Step 3: Access Admin Panel

**On Web:**
- Navigate to: `http://your-domain.com/admin`
- Or click the admin icon in the client app header

**Login Credentials:**
- Use the email/password you created in Firebase Auth

## Admin Routes

- `/admin` - Admin gate (auto-redirects to login or dashboard)
- `/admin/login` - Admin login page
- `/admin/dashboard` - Main admin dashboard

## Client Routes

- `/` - Client app (regular users)
- `/auth/login` - User login
- `/auth/signup` - User signup
- All other client routes remain the same

## Security

### Firestore Security Rules

Add these rules to protect admin access:

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Users collection - users can only read/write their own data
    match /users/{userId} {
      allow read: if request.auth != null && request.auth.uid == userId;
      allow write: if request.auth != null && request.auth.uid == userId;
      // Admins can read all users
      allow read: if exists(/databases/$(database)/documents/admins/$(request.auth.uid));
      // Admins can write to all users
      allow write: if exists(/databases/$(database)/documents/admins/$(request.auth.uid));
    }
    
    // Admins collection - only admins can read
    match /admins/{adminId} {
      allow read: if request.auth != null && request.auth.uid == adminId;
      allow read: if exists(/databases/$(database)/documents/admins/$(request.auth.uid));
    }
    
    // Other collections
    match /sessions/{sessionId} {
      allow read: if request.auth != null;
      allow write: if request.auth != null;
      allow read: if exists(/databases/$(database)/documents/admins/$(request.auth.uid));
    }
    
    match /redemptions/{redemptionId} {
      allow read: if request.auth != null;
      allow write: if request.auth != null;
      allow read: if exists(/databases/$(database)/documents/admins/$(request.auth.uid));
    }
    
    match /points_transactions/{transactionId} {
      allow read: if request.auth != null;
      allow write: if request.auth != null;
      allow read: if exists(/databases/$(database)/documents/admins/$(request.auth.uid));
    }
  }
}
```

## Usage

### Viewing New Signups
1. Go to Admin Dashboard
2. Check "Recent Activity" section
3. New users are highlighted with "NEW" badge
4. View in "Users" tab for full list

### Managing Users
1. Navigate to "Users" tab
2. Click on any user to see options
3. Use menu (three dots) to:
   - Edit points
   - Delete user

### Monitoring Statistics
1. Go to "Statistics" tab
2. View real-time metrics
3. See points summary

## Admin Features Summary

✅ **User Management**
- View all users
- See new signups in real-time
- Edit user points
- Delete users

✅ **Statistics**
- Total users count
- Daily signups
- Total sessions
- Total redemptions
- Points analytics

✅ **Real-time Monitoring**
- Live user signup feed
- Recent activity tracking
- System overview

✅ **Security**
- Separate admin authentication
- Admin-only access to management features
- Secure Firestore rules

## Troubleshooting

**Can't login to admin panel?**
- Verify admin account exists in Firebase Auth
- Check admin document exists in Firestore `admins` collection
- Ensure email/password are correct

**Not seeing new signups?**
- Check Firestore security rules allow admin access
- Verify `createdAt` field exists on user documents
- Check browser console for errors

**Statistics not loading?**
- Ensure Firestore collections exist
- Check network connection
- Verify Firebase configuration

---

**Need Help?** Check the main README.md or contact support.
