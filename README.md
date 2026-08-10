# 📚 Study Hall Management

An **offline-first Flutter application** for managing study halls, libraries, and reading rooms with seat management, student plans, attendance tracking, analytics, and cloud backup.
<br>
Built as a portfolio project to showcase production-style Flutter architecture, Riverpod, Drift, and Firebase integration.

> ⚠️ **Note**
>
> This project requires Firebase Authentication and Cloud Firestore to run.<br>
> Complete the setup in the **Getting Started** section before launching the application.

<p align="center">

![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?logo=flutter)
![Dart](https://img.shields.io/badge/Dart-3.x-0175C2?logo=dart)
![Riverpod](https://img.shields.io/badge/Riverpod-State%20Management-4CAF50)
![SQLite](https://img.shields.io/badge/Database-Drift%20(SQLite)-003B57)
![Firebase Auth](https://img.shields.io/badge/Firebase-Auth-FFCA28?logo=firebase)
![Firestore](https://img.shields.io/badge/Firestore-Cloud-FFCA28?logo=firebase)

</p>

---

## 🎥 Demo

> **Watch the demo:** https://youtube.com/watch?v=j4_2_6TCqKI&si=fee1NXceJevEJhNV 

---

## 📑 Table of Contents

- [Screenshots](#screenshots)
- [Features](#-features)
- [Tech Stack](#-tech-stack)
- [Supported Platforms](#-supported-platforms)
- [Use Cases](#-use-cases)
- [Getting Started](#-getting-started)
- [Project Structure](#-project-structure)
- [Future Improvements](#-future-improvements)
- [Contributing](#-contributing)
- [License](#-license)

---

## Screenshots

<table width="100%">
  <tbody>
    <tr>
      <td width="1%"><img src="screenshots/home.png"/></td>
      <td width="1%"><img src="screenshots/students.png"/></td>
      <td width="1%"><img src="screenshots/plans.png"/></td>
    </tr>
    <tr>
      <td width="1%"><img src="screenshots/hall.png"/></td>
      <td width="1%"><img src="screenshots/visits.png"/></td>
      <td width="1%"><img src="screenshots/purchases.png"/></td>
    </tr>
    <tr>
      <td width="1%"><img src="screenshots/analytics.png"/></td>
      <td width="1%"><img src="screenshots/settings.png"/></td>
      <td width="1%"><img src="screenshots/login.png"/></td>
    </tr>
  </tbody>
</table>

---



# ✨ Features

## 🏢 Hall Management

- Multiple floors
- Multiple sections
- Seat management
- Custom seat labels
- Occupancy tracking
- Expandable floor & section layout

---

## 👨‍🎓 Student Management

- Student registration
- Seat assignment
- Check In / Check Out
- Active session tracking
- Automatic session expiration

---

## 📅 Study Plans

- Time-based plans
- Daily usage limits
- Plan expiry tracking
- Remaining days calculation
- Section specific plans

---

## 📊 Dashboard

Quick overview of your study hall.

- Empty seats
- Occupied seats
- Active plans
- Expired plans
- Occupancy summary

---

## 📜 Visit Logs

Maintain complete attendance history.

- Entry records
- Exit records
- Search
- Date filters
- Action filters

---

## 💳 Plan Purchase History

Track all purchased plans.

- Purchase records
- Search
- Date grouping
- Complete history

---

## 📈 Analytics

Built-in statistics.

- Revenue analytics
- Visit analytics
- Daily / Monthly / Yearly reports
- Interactive charts
- Summary cards

---

## 💾 Backup & Restore

### Local Backup

- Export database as JSON
- Restore from JSON
- Full database recovery

### Cloud Backup

- Firebase Authentication
- Firestore cloud storage
- Upload backup
- Restore backup
- Cross-device sync (manual)

---

## ⚙ Settings

- Light & Dark themes
- Account management
- Local backup
- Cloud backup

---



# 🛠 Tech Stack

| Category | Technology |
|----------|------------|
| Framework | Flutter |
| Language | Dart |
| State Management | Riverpod |
| Database | Drift (SQLite) |
| Authentication | Firebase Authentication |
| Backend | Cloud Firestore |
| Charts | FL Chart |

---

# 📱 Supported Platforms

- ✅ Android
- ✅ Windows
- ✅ Web

---

# 💡 Use Cases

Ideal for:

- Study Halls
- Libraries
- Reading Rooms
- Coaching Centres
- Tuition Institutes
- Coworking Spaces
- Gaming Cafes

---


# 🚀 Getting Started

## Prerequisites

Before running the project, make sure you have:

- Flutter SDK
- Android Studio or VS Code
- A Google account
- Firebase CLI
- FlutterFire CLI

Install FlutterFire CLI:

```bash
dart pub global activate flutterfire_cli
```

---

## Installation

### 1. Clone the Repository

```bash
git clone https://github.com/neren-dev/study-hall-management.git
cd study-hall-management
```

### 2. Install Dependencies

```bash
flutter pub get
```

---

## Firebase Setup

This project uses **Firebase Authentication** and **Cloud Firestore**.

Complete the following steps before running the application.

### 3. Create a Firebase Project

1. Go to https://console.firebase.google.com
2. Click **Create Project**
3. Give your project a name
4. Wait for the project to finish creating

---

### 4. Enable Authentication

Open:

**Authentication → Sign-in Method**

Enable:

- Anonymous Authentication
- Email & Password Authentication

---

### 5. Create a Firestore Database

Open:

**Firestore Database → Create Database**

- Start in **Test Mode** (or configure your own security rules)
- Choose your preferred region

---

### 6. Register Your Flutter Application

Add your Android application to the Firebase project.

Download:

```text
google-services.json
```

Place it inside:

```text
android/app/
```

---

### 7. Generate Firebase Configuration

Run:

```bash
flutterfire configure
```

Select:

- Your Firebase project
- Android

This will generate:

```text
lib/firebase_options.dart
```

---

### ✅ Firebase Setup Checklist

- [ ] Created a Firebase project
- [ ] Enabled Anonymous Authentication
- [ ] Enabled Email & Password Authentication
- [ ] Created a Firestore database
- [ ] Added the Android application to Firebase
- [ ] Placed `google-services.json` inside `android/app/`
- [ ] Ran `flutterfire configure`
- [ ] Generated `lib/firebase_options.dart`

---

## Run the Application

Once the setup above is complete, start the application with:

```bash
flutter run
```

If everything has been configured correctly, the application should launch successfully.

---


# 📂 Project Structure


<pre>
<a href="./lib/">lib/</a>
├── <a href="./lib/app/">app/</a>
├── <a href="./lib/core/">core/</a>
├── <a href="./lib/data/">data/</a>
├── <a href="./lib/features/">features/</a>
│   ├── <a href="./lib/features/analytics/">analytics/</a>
│   ├── <a href="./lib/features/auth/">auth/</a>
│   ├── <a href="./lib/features/hall/">hall/</a>
│   ├── <a href="./lib/features/home/">home/</a>
│   ├── <a href="./lib/features/plan_purchases/">plan_purchases/</a>
│   ├── <a href="./lib/features/plans/">plans/</a>
│   ├── <a href="./lib/features/settings/">settings/</a>
│   ├── <a href="./lib/features/shared/">shared/</a>
│   ├── <a href="./lib/features/splash_screen/">splash_screen/</a>
│   ├── <a href="./lib/features/students/">students/</a>
│   ├── <a href="./lib/features/visit_logs/">visit_logs/</a>
└── <a href="./lib/main.dart">main.dart</a>
</pre>

---



# 🔮 Future Improvements

- Additional theme customization
- Desktop keyboard shortcuts
- QR Code check-in
- Student profile photos
- Additional data export formats
- Push notifications
- Multi-admin support
- Online seat booking

---

# 🤝 Contributing

Contributions, issues, and feature requests are welcome.

Feel free to open an issue or submit a pull request. Please note that this is a personal/portfolio project, so ongoing maintenance, feature requests, and pull requests are not guaranteed to be addressed or merged.

---

# 📄 License

This project is licensed under the [MIT License](LICENSE).

