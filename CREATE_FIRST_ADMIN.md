# How to Create Your First Admin Account

## Quick Setup Guide

### Method 1: Using Firebase Console (Easiest)

1. **Go to Firebase Console**
   - Visit: https://console.firebase.google.com
   - Select your ReWinGo project

2. **Create Admin User in Authentication**
   - Go to **Authentication** → **Users**
   - Click **Add User**
   - Enter admin email (e.g., `admin@rewingo.com`)
   - Enter password
   - Click **Add User**
   - **Copy the User UID** (click on the user to see UID)

3. **Add Admin Document to Firestore**
   - Go to **Firestore Database**
   - Click **Start Collection** (if first time) or navigate to `admins` collection
   - **Collection ID**: `admins`
   - **Document ID**: Paste the UID from step 2
   - **Fields**:
     ```
     email: "admin@rewingo.com" (string)
     name: "Admin Name" (string)
     isActive: true (boolean)
     createdAt: [Click "Timestamp" → "Set to current time"]
     lastLogin: [Click "Timestamp" → "Set to current time"]
     ```
   - Click **Save**

4. **Login to Admin Panel**
   - Go to: `http://localhost:port/admin` (or your deployed URL)
   - Use the email/password from step 2
   - You're in! 🎉

---

### Method 2: Using Firebase Admin SDK (Advanced)

If you have Firebase Admin SDK set up, you can create admin programmatically.

---

## Admin Account Structure

```json
{
  "email": "admin@rewingo.com",
  "name": "Your Admin Name",
  "isActive": true,
  "createdAt": "2026-01-27T00:00:00Z",
  "lastLogin": "2026-01-27T00:00:00Z"
}
```

## Security Notes

- **Keep admin credentials secure**
- **Use strong passwords**
- **Don't share admin access**
- **Create separate admin accounts for team members**

## Multiple Admins

You can create multiple admin accounts:
1. Repeat steps 2-3 for each admin
2. Each admin needs:
   - Firebase Auth account
   - Firestore document in `admins` collection

## Troubleshooting

**Can't login?**
- Verify email/password in Firebase Auth
- Check admin document exists in Firestore
- Ensure `isActive` is `true`

**Admin document not found?**
- Double-check the UID matches Firebase Auth UID
- Verify collection name is exactly `admins`
- Check Firestore security rules allow read access

---

**Ready to go!** Once set up, you can monitor all user signups and manage the system from the admin panel.
