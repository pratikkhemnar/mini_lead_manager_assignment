# 📱 Mini Lead Manager -- Flutter App

A modern and clean **Mini CRM Lead Management Application** built using
**Flutter**, **SQLite**, and **Provider**.\
This app demonstrates real-world mobile development skills including
database operations, clean architecture, state management, and polished
UI/UX.

------------------------------------------------------------------------

## 🖼️ Banner

![App Banner](assets/images/logo.png)

------------------------------------------------------------------------


## 📽️ App Video
[Watch Project Video](./assets/video/project_overview.mp4)

---

## 📌 App Overview

Mini Lead Manager is a simple CRM-style Flutter application for managing
leads effectively.\
The app allows users to:

-   Add new leads\
-   View all leads in a scrollable list\
-   Edit existing leads\
-   Update lead status (New → Contacted → Converted → Lost)\
-   Delete leads\
-   Filter leads based on status\
-   Search leads by name\
-   Store all lead data locally using SQLite\
-   Toggle between Light & Dark Theme

This app focuses on clean UI, smooth user flow, performance, and
production-ready architecture suitable for real CRM systems.

------------------------------------------------------------------------


## ▶️ How to Run

### **1. Clone the repository**

``` sh
git clone https://github.com/pratikkhemnar/mini_lead_manager_assignment.git
cd mini_lead_manager_assignment
```

### **2. Install dependencies**

``` sh
flutter pub get
```

### **3. Run the project**

``` sh
flutter run
```

### **4. Build APK**

``` sh
flutter build apk --release
```

The APK will be created at:

    build/app/outputs/flutter-apk/app-release.apk

------------------------------------------------------------------------

## 🏛️ Architecture Explanation

The project follows a **Clean, Scalable, and Maintainable
Architecture**:

    lib/
    │
    ├── main.dart
    │
    ├── models/
    │   └── lead.dart
    │
    ├── db/
    │   └── database_helper.dart
    │
    ├── providers/
    │   └── lead_provider.dart
    │
    ├── screens/
    │   ├── lead_list_screen.dart
    │   ├── add_edit_lead_screen.dart
    │   └── lead_detail_screen.dart
    │
    ├── widgets/
    │   ├── lead_tile.dart
    │   └── status_badge.dart
    │
    └── utils/
        └── (optional helper files)

### 🧩 Why this architecture?

-   **Models** → Represent structured data
-   **Database Layer** → Handles SQLite CRUD operations
-   **Provider Layer** → Manages app state, filters, search, theme
-   **Screens** → UI pages for different features
-   **Widgets** → Reusable UI components
-   **Separation of Concerns** → Cleaner, scalable, maintainable code

------------------------------------------------------------------------

## ✨ Features

### Core Features

✔ Add a Lead\
✔ Edit a Lead\
✔ Delete a Lead\
✔ Update Lead Status\
✔ Status Filtering\
✔ Search Functionality\
✔ Local Data Persistence (SQLite)\
✔ Provider State Management

### Bonus Features

✔ Light/Dark Theme Mode\
✔ Modern Clean UI\
✔ Smooth Transitions\
✔ Status Badges (New / Contacted / Converted / Lost)\
✔ Reusable Components

------------------------------------------------------------------------

## 📦 Packages Used

Package             Purpose
  ------------------- -------------------------
**provider**        State management\
**sqflite**         Local database (SQLite)\
**path_provider**   Database file path\
**path**            File path utilities\
**intl**            Date formatting\

``` yaml
provider: ^6.1.5+1
sqflite: ^2.4.2
path_provider: ^2.1.5
path: ^1.9.1
intl: ^0.20.2
```

------------------------------------------------------------------------

## 👨‍💻 Developer

**Pratik Khemnar**\
Flutter Developer \| Android Developer

___

## App APK
- [app-debug.apk](build/app/outputs/flutter-apk/app-debug.apk)