
---

# LectureLAN

**LectureLAN** is an offline, LAN-based mobile application developed using Flutter. It enables educational institutions to instantly broadcast lecture timetable changes to students connected to the same local Wi-Fi network. The system is designed to function entirely offline, requiring no internet access, and combines both admin and student functionalities in a single unified app.

---

## Features

- Admin Panel for entering and sending immediate lecture updates
- Student Panel for receiving real-time notifications over LAN
- Local LAN-based communication using UDP
- Offline-first architecture (no internet required)
- Local push notifications for students
- Daily filtering of updates based on date
- Backup and restore of updates using local device storage
- Clean and responsive UI with custom font and app icon

---

## Project Structure
```bash
LectureLAN/
├── android/
├── ios/
├── assets/
│   ├── icon.png
│   └── fonts/
│       └── Poppins-Regular.ttf
├── lib/
│   ├── main.dart
│   ├── models/
│   │   └── timetable_update.dart
│   ├── pages/
│   │   ├── home_page.dart
│   │   ├── admin_panel.dart
│   │   └── student_panel.dart
│   └── services/
│       ├── udp_service.dart
│       ├── notification_service.dart
│       └── file_storage.dart
├── pubspec.yaml
├── README.md
├── LICENSE
└── .gitignore
```
---

## Setup Instructions

### Prerequisites

- Flutter SDK (3.22.0 or higher)
- Android Studio or Visual Studio Code
- Git for Windows
- A device or emulator connected to the same local Wi-Fi (no internet needed)

### Steps

1. **Clone the repository**
   ```bash
   git clone https://github.com/yourusername/LectureLAN.git
   cd LectureLAN
   ```
   
2. Get Flutter packages
```bash
flutter pub get
```

3. Run the app
```bash
flutter run
```

4. Ensure both admin and student devices are on the same Wi-Fi network for LAN communication to work.




---

Usage

Admin Panel

Add lecture updates (time, subject, status)

Broadcast updates over the LAN to student devices


Student Panel

Receives updates via UDP

Displays daily filtered updates

Triggers local notifications for each update

Supports offline backup and restore of update history



---

Technologies Used

Flutter

Dart

UDP (RawDatagramSocket)

Flutter Local Notifications

Path Provider (for file storage)

JSON (for serialization)


---

## UI

<img width="1080" height="2400" alt="Screenshot_1769358668" src="https://github.com/user-attachments/assets/0b1602a1-f00a-4886-8fad-b7ff641661ba" />

<img width="1080" height="2400" alt="Screenshot_1769358705" src="https://github.com/user-attachments/assets/03f09808-10f6-448c-b826-147309efffed" />

<img width="1080" height="2400" alt="Screenshot_1769358711" src="https://github.com/user-attachments/assets/b2f12646-d642-4b9a-af36-774158756998" />

---

License

This project is open-source and available under the MIT License.


---

Contributors

ByteLounge – Developer, Designer, Maintainer


---
