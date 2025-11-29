# Exams App

<div align="center">

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![Bloc](https://img.shields.io/badge/Bloc-Clean_Architecture-blue?style=for-the-badge)
![License](https://img.shields.io/badge/license-MIT-purple?style=for-the-badge)

</div>

<p align="center">
  <strong>A comprehensive online examination platform built with Flutter.</strong>
</p>

---

## 📖 Description

**Exams App** is a robust and user-friendly mobile application designed to facilitate online examinations. It provides a seamless experience for users to take timed exams, track their scores, and review their history. Built with a focus on performance and scalability, the app ensures a smooth testing environment with features like auto-submission and result caching.

## 📸 Screenshots

<table align="center">
  <tr>
    <td align="center">
      <img src="assets/screenshots/Login.png" width="220px" alt="Login Screen" />
      <br />
      <b>Login</b>
    </td>
    <td align="center">
      <img src="assets/screenshots/Explore.png" width="220px" alt="Explore Screen" />
      <br />
      <b>Explore</b>
    </td>
    <td align="center">
      <img src="assets/screenshots/Exam.png" width="220px" alt="Exam Screen" />
      <br />
      <b>Exam Interface</b>
    </td>
  </tr>
  <tr>
    <td align="center">
      <img src="assets/screenshots/Score.png" width="220px" alt="Score Screen" />
      <br />
      <b>Score</b>
    </td>
    <td align="center">
      <img src="assets/screenshots/Results.png" width="220px" alt="Results Screen" />
      <br />
      <b>Results History</b>
    </td>
    <td align="center">
      <img src="assets/screenshots/Answers.png" width="220px" alt="Answers Screen" />
      <br />
      <b>Review Answers</b>
    </td>
  </tr>
</table>

## ✨ Key Features

- **🔐 Secure Authentication:** Robust login and sign-up flows with validation and error handling.
- **⏱️ Timed Exams:** Real-time countdown timers for exams to simulate actual testing conditions.
- **🚀 Auto-Submit Logic:** Automatically submits the exam when the timer runs out, ensuring no progress is lost.
- **💾 Local Caching:** Caches exam results and user history for offline access and faster load times.
- **📊 Score Tracking:** Detailed breakdown of scores and performance history.
- **📱 Responsive Design:** Optimized for various screen sizes using modern responsive practices.

## 🛠️ Tech Stack

This project leverages a modern tech stack to ensure maintainability, testability, and performance.

| Library                                                                                          | Purpose                                                                         |
| :----------------------------------------------------------------------------------------------- | :------------------------------------------------------------------------------ |
| **[Flutter_Bloc](https://pub.dev/packages/flutter_bloc)**                                        | State management using the BLoC pattern for predictable state changes.          |
| **[Dio](https://pub.dev/packages/dio)**                                                          | A powerful HTTP client for Dart, handling API requests and interceptors.        |
| **[Retrofit](https://pub.dev/packages/retrofit)**                                                | Type-safe HTTP client generator for Dio, simplifying API integration.           |
| **[GetIt](https://pub.dev/packages/get_it) & [Injectable](https://pub.dev/packages/injectable)** | Dependency injection to manage service locators and decouple dependencies.      |
| **[Go_Router](https://pub.dev/packages/go_router)**                                              | Declarative routing package for deep linking and navigation management.         |
| **[Skeletonizer](https://pub.dev/packages/skeletonizer)**                                        | Provides loading skeletons for a polished user experience during data fetches.  |
| **[Pinput](https://pub.dev/packages/pinput)**                                                    | Pin code input field, used for OTP or verification flows.                       |
| **[Shared_Preferences](https://pub.dev/packages/shared_preferences)**                            | Persistent storage for simple data like user sessions and settings.             |
| **[Logger](https://pub.dev/packages/logger)**                                                    | Pretty logger for easy debugging and monitoring.                                |
| **[Build_Runner](https://pub.dev/packages/build_runner)**                                        | A build system for Dart code generation (used with Retrofit, Injectable, etc.). |

## 📂 Project Architecture

The project follows a **Feature-first Clean Architecture** approach, ensuring separation of concerns and scalability.

```text
lib/
├── config/              # App configuration (Themes, Routes, etc.)
├── core/                # Core utilities, constants, and shared widgets
│   ├── api/             # Network clients and interceptors
│   ├── errors/          # Error handling and failure classes
│   └── utils/           # Helper functions and extensions
├── features/            # Feature-based modules
│   ├── login/           # Authentication feature
│   ├── sign_up/         # Registration feature
│   ├── home/            # Main dashboard
│   ├── exam_tab/        # Exam listing and details
│   ├── questions/       # Exam taking interface
│   ├── results/         # Score and history
│   ├── edit_profile/    # User profile management
│   └── forget_password/ # Password recovery
└── main.dart            # Application entry point
```

Each feature folder typically contains:

- **Data:** Data sources (API/Local) and Repositories implementations.
- **Domain:** Entities, Use Cases, and Repository interfaces.
- **Presentation:** BLoCs/Cubits, Screens, and Widgets.

## 🚀 Getting Started

Follow these steps to set up the project locally.

### Prerequisites

- Flutter SDK (Latest Stable)
- Dart SDK

### Installation

1.  **Clone the repository:**

    ```bash
    git clone https://github.com/your-username/exams-app.git
    cd exams_app
    ```

2.  **Install dependencies:**

    ```bash
    flutter pub get
    ```

3.  **Run Code Generation:**
    This project uses code generation for JSON serialization, API clients, and dependency injection. You **must** run this command:

    ```bash
    dart run build_runner build --delete-conflicting-outputs
    ```

4.  **Run the App:**
    ```bash
    flutter run
    ```
