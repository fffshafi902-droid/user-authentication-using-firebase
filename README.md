# Faisal Firebase Authentication Project

A modern, high-quality Flutter application demonstrating seamless **Firebase Authentication** and **Cloud Firestore** integration. This project features a sophisticated UI with glassmorphism effects and a night-time city theme, specifically optimized for Flutter Web (Chrome).

## 🚀 Features

- **Email & Password Authentication**: Full signup and login workflow using Firebase Auth.
- **Firestore Integration**: Automatically stores and retrieves user profile details (Name, Email) in Cloud Firestore.
- **Glassmorphic UI**: High-end visual design with frosted glass effects, night-city backgrounds, and responsive layouts.
- **Auto-Login**: Persistent sessions that automatically redirect logged-in users to their profile.
- **Profile Management**: View user details and a "Repair" mechanism to complete profiles if data is missing.
- **Validation & Error Handling**: Robust form validation and descriptive error messaging via SnackBars.

## 📸 Screenshots

![home screen](screenshots/homeScreen.jpg)
![signup screen](screenshots/signUpScreen.jpg)
![user profile screen](screenshots/userProfile.jpg)

## 🛠️ Firebase Information Used

This project is pre-configured to work with a dedicated Firebase Web App. The following services must be enabled in your Firebase Console:

1.  **Firebase Authentication**: Enable the **Email/Password** sign-in provider.
2.  **Cloud Firestore**: Create a database in **Test Mode** or use the following rules for development:
    ```javascript
    service cloud.firestore {
      match /databases/{database}/documents {
        match /{document=**} {
          allow read, write: if request.auth != null;
        }
      }
    }
    ```

### Configuration used in `lib/main.dart`:
The project uses direct initialization for web compatibility:
- **Project ID**: `faisal-firebase-project`
- **Auth Domain**: `faisal-firebase-project.firebaseapp.com`
- **Storage Bucket**: `faisal-firebase-project.firebasestorage.app`

## 📥 Git Clone & Setup

To get a local copy up and running, follow these steps:

### 1. Clone the repository
```bash
https://github.com/fffshafi902-droid/user-authentication-using-firebase.git
```

### 2. Install Dependencies
```bash
flutter pub get
```

### 3. Run the Project
Ensure you have Chrome available and run:
```bash
flutter run -d chrome
```

## 🏗️ Project Structure

- `lib/services/auth_service.dart`: Logic for Firebase Auth (SignIn/SignUp/SignOut).
- `lib/services/firestore_service.dart`: Logic for CRUD operations on user data.
- `lib/screens/login_screen.dart`: UI for the Login page with night-city theme.
- `lib/screens/signup_screen.dart`: UI for account creation.
- `lib/screens/profile_screen.dart`: User dashboard showing data fetched from Firestore.

## 📄 License
This project is open source and available under the [MIT License](LICENSE).
