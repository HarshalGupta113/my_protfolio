# Firebase Setup Guide (Dynamic Portfolio + Admin Panel)

Your portfolio is now wired to **Cloud Firestore** (with automatic fallback to local defaults if Firebase isn't configured yet) and includes a protected **`/admin`** route for full CRUD operations.

## 1. Install Dependencies
```bash
flutter pub get
```

## 2. Create & Connect Your Firebase Project
1. Go to the [Firebase Console](https://console.firebase.google.com/) and create a project (or select an existing one).
2. Install the FlutterFire CLI (if not already installed) and run:
   ```bash
   dart pub global activate flutterfire_cli
   flutterfire configure
   ```
   This overwrites `lib/firebase_options.dart` with your real Firebase keys.

## 3. Enable Authentication & Firestore
1. In Firebase Console → **Authentication** → **Sign-in method** → enable **Email/Password**.
2. Go to **Authentication** → **Users** → **Add user** and create your admin email + password.
3. In Firebase Console → **Firestore Database** → **Create database**.
4. Open the **Rules** tab, replace `your-admin-email@example.com` in `firestore.rules` with your admin email, and publish those rules.

## 4. Seed Your Existing Data & Manage via Admin Panel (Option B) or Console (Option A)
- **Option B (Admin Panel):** Run the app (`flutter run -d chrome`), click **ADMIN** in the footer (or go to `/#/admin`), sign in with your Firebase admin email/password, and click **Seed Default Experiences** / **Seed Default Projects** to import your existing data in one click. From there, you can **Add**, **Edit**, **Reorder**, or **Delete** any item, and the live portfolio updates immediately.
- **Option A (Firebase Console):** You can also edit or add documents directly in Firestore under the `experiences` and `projects` collections.
