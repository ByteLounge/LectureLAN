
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

LectureLAN/
│
├── android/                      # Native Android code (auto-generated)
├── ios/                          # Native iOS code (optional)
├── lib/                          # Main application source code
│   │
│   ├── main.dart                 # Entry point of the app
│   │
│   ├── models/                   # Data models
│   │   └── timetable_update.dart     # Model class for a timetable update
│   │
│   ├── pages/                    # Screens / UI components
│   │   ├── home_page.dart            # Mode selection (admin or student)
│   │   ├── admin_panel.dart          # Interface for admin to send updates
│   │   └── student_panel.dart        # Interface for students to receive updates
│   │
│   ├── services/                 # Core logic and background services
│       ├── udp_service.dart          # Handles UDP communication over LAN
│       ├── notification_service.dart # Displays local notifications on student devices
│       └── file_storage.dart         # Manages backup and restore of updates locally
│
├── assets/                      # Static assets (fonts, icons, etc.)
│   ├── icon.png                     # App launcher icon (used in Android and iOS)
│   └── fonts/
│       └── Poppins-Regular.ttf      # Custom font for UI
│
├── pubspec.yaml                 # Project configuration: dependencies, assets, fonts
├── README.md                    # Project overview and setup guide
├── LICENSE                      # Project license (MIT or other)
└── .gitignore                   # Git ignore rules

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

License

This project is open-source and available under the MIT License.


---

Contributors

ByteLounge – Developer, Designer, Maintainer


---
