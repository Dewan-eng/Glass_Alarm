# Glass Alarm ⏰

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![Riverpod](https://img.shields.io/badge/State-Riverpod-purple?style=for-the-badge)
![Hive](https://img.shields.io/badge/Database-Hive-orange?style=for-the-badge)

A beautiful, modern Alarm Clock application built with Flutter. This project demonstrates a production-grade implementation of background services, local notifications, and a stunning **Glassmorphism UI**.

<div align="center">
  <a href="https://github.com/Dewan-eng/Glass_Alarm/releases">
    <img src="https://img.shields.io/badge/Download%20APK-v1.0.0-blue?style=for-the-badge&logo=android" height="40">
  </a>
</div>

---

## 📸 Screenshots

| Home Dashboard | Add Alarm | Ringing Screen |
|:---:|:---:|:---:|
| <img src="https://github.com/user-attachments/assets/46b6542c-c22b-4822-87b9-542ffb1c5d22" width="250"> | <img src="https://github.com/user-attachments/assets/2f625bb8-a427-4209-b4fa-0f27a673cdae" width="250"> | <img src="https://github.com/user-attachments/assets/9cf6fdad-e7bf-43ac-a983-b58e7cc2cb2d" width="250"> |

*(Note: Ensure your images are in a folder named `screenshots` in your repository)*

---

## ✨ Features

* **🎨 Glassmorphism Design:** A modern, translucent UI aesthetic using background blurring and semi-transparent gradients.
* **🔔 Robust Alarm Engine:** Uses `flutter_local_notifications` and Android Alarm Manager to ensure alarms ring even when the app is closed or the device is locked.
* **💾 Persistent Storage:** All alarms are saved locally using **Hive**, a fast NoSQL database.
* **gestures Slide-to-Dismiss:** A tactile slider interface to stop alarms, preventing accidental dismissals.
* **🛠️ CRUD Operations:** Create, Read, Update (Toggle), and Delete alarms seamlessly.

## 🛠️ Tech Stack

* **Framework:** Flutter (Dart)
* **State Management:** Flutter Riverpod
* **Local Database:** Hive
* **Notifications:** Flutter Local Notifications
* **Time Management:** Intl & Timezone

## 🚀 Getting Started

If you want to build this project locally:

1.  **Clone the repository**
    ```bash
    git clone [https://github.com/Dewan-eng/Glass_Alarm.git](https://github.com/Dewan-eng/Glass_Alarm.git)
    ```

2.  **Install dependencies**
    ```bash
    flutter pub get
    ```

3.  **Run the app**
    ```bash
    flutter run
    ```

## 📱 Installation (Android)

1.  Go to the [Releases](https://github.com/Dewan-eng/Glass_Alarm/releases) page.
2.  Download the `app-release.apk` file.
3.  Install it on your Android device (Allow installation from unknown sources if prompted).

---

Developed by **Dewan-eng**
