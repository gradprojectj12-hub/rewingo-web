# ReWinGo - Setup From Scratch (Supabase)

This guide sets up the app with **Supabase** instead of Firebase. Supabase is simpler to set up.

## What You Get
- **Customer sign-in** with any email and password
- **Admin panel** to see who signed in
- **Login logs** - every customer login is tracked
- **User list** - all registered customers

---

## Step 1: Create Supabase Account (2 minutes)

1. Go to **https://supabase.com**
2. Click **"Start your project"**
3. Sign up with **Google** (easiest)
4. Create a new **organization** if asked

---

## Step 2: Create Project (2 minutes)

1. Click **"New Project"**
2. **Name**: `rewingo` (or any name)
3. **Database Password**: Create a strong password (save it!)
4. **Region**: Choose closest to you
5. Click **"Create new project"**
6. **Wait 2 minutes** for setup to complete

---

## Step 3: Get Your Credentials (1 minute)

1. In your project, go to **Settings** (gear icon)
2. Click **API** in the left sidebar
3. Copy these two values:
   - **Project URL** (e.g. `https://xxxxx.supabase.co`)
   - **anon public** key (the long string under "Project API keys")

---

## Step 4: Add Credentials to the App (1 minute)

1. Open `lib/supabase_config.dart` in your project
2. Replace:
   ```dart
   static const String url = 'YOUR_SUPABASE_URL';
   static const String anonKey = 'YOUR_SUPABASE_ANON_KEY';
   ```
   With your actual values:
   ```dart
   static const String url = 'https://xxxxx.supabase.co';
   static const String anonKey = 'eyJhbGciOiJIUzI1NiIsInR5cCI6...';
   ```
3. Save the file

---

## Step 5: Create Database Tables (2 minutes)

1. In Supabase dashboard, go to **SQL Editor**
2. Click **"New query"**
3. Copy ALL content from `supabase_setup.sql` in your project
4. Paste into the SQL editor
5. Click **"Run"** (or press Ctrl+Enter)
6. You should see "Success. No rows returned"

---

## Step 6: Create Your First Admin (2 minutes)

### 6a. Create admin user in Auth
1. Go to **Authentication** → **Users**
2. Click **"Add user"** → **"Create new user"**
3. Enter:
   - **Email**: your-email@gmail.com
   - **Password**: create a strong password
4. Click **"Create user"**
5. **Copy the User UID** (click on the user to see it)

### 6b. Add admin to admins table
1. Go to **SQL Editor**
2. Run this (replace the values):
```sql
insert into public.admins (id, email, name, is_active)
values (
  'PASTE_USER_UID_HERE',
  'your-email@gmail.com',
  'Admin',
  true
);
```
3. Click **"Run"**

---

## Step 7: Run the App

```powershell
cd "d:\final project collage"
flutter pub get
flutter run -d chrome
```

Or build for web:
```powershell
flutter build web
netlify deploy --prod --dir=build/web
```

---

## Test It

1. **Customer**: Go to the app → Sign Up with a new email
2. **Admin**: Go to /admin → Login with your admin email
3. **Admin**: Click "Login Logs" to see who signed in
4. **Admin**: Click "Users" to see all customers

---

## Troubleshooting

**"Database Setup Required" screen**
- Add your Supabase URL and anon key to `lib/supabase_config.dart`

**Sign up fails**
- Make sure you ran `supabase_setup.sql` in SQL Editor
- Check the browser console (F12) for errors

**Admin login fails**
- Make sure you added your user to the `admins` table
- The User UID must match exactly

**Points not showing**
- Points come from the user profile (default 120)
- Check that the profile was created on signup

---

That's it! No Firebase, no complex setup. Just Supabase.
