# Smart Appointment

A modern, Flutter-based appointment booking and queue management system designed to streamline the scheduling process for services.

## 🚀 Features

### User App
-   **Book Appointments**: Browse services and book appointments with ease.
-   **Real-time Queue**: View your position in the queue and estimated wait times.
-   **Service Details**: Detailed information about available services.
-   **My Appointments**: Track upcoming and past appointments.
-   **Payments**: Integrated payment gateway for secure transactions.
-   **Profile Management**: Manage your personal details and preferences.

### Admin Panel
-   **Dashboard**: Overview of daily appointments and queue status.
-   **Queue Management**: Real-time control over the queue (Next, Skip, Complete).
-   **Service Management**: Add, update, or remove services.
-   **Slot Management**: Configure available time slots for booking.
-   **Refund Management**: Process refunds for cancelled appointments.

## 🛠️ Tech Stack

-   **Framework**: [Flutter](https://flutter.dev/)
-   **Language**: [Dart](https://dart.dev/)
-   **State Management**: [Riverpod](https://riverpod.dev/)
-   **Routing**: [GoRouter](https://pub.dev/packages/go_router)
-   **Localization**: `flutter_localizations`, `intl`
-   **UI/UX**: Custom themes, Shimmer effects, SVG assets

## 📂 Project Structure

```
lib/
├── core/               # Core configurations (Theme, Router, Providers)
├── l10n/               # Localization files
├── presentation/       # UI Layer
│   ├── admin/          # Admin screens (Home, Queue, Services)
│   ├── auth/           # Authentication (Login, Register)
│   ├── home/           # User Home, Booking, Profile
│   ├── queue/          # Queue status screens
│   └── shared/         # Reusable widgets
└── main.dart           # Application entry point
```

## 🏁 Getting Started

### Prerequisites
-   [Flutter SDK](https://docs.flutter.dev/get-started/install) installed.
-   An IDE (VS Code or Android Studio) with Flutter plugins.

### Installation

1.  **Clone the repository:**
    ```bash
    git clone https://github.com/Parth369000/Smart-Appointment.git
    cd smart_appointment
    ```

2.  **Install dependencies:**
    ```bash
    flutter pub get
    ```

3.  **Run the app:**
    ```bash
    flutter run
    ```

## 📸 Screenshots

| Home Screen | Booking | Queue | Admin Dashboard |
|:---:|:---:|:---:|:---:|
| *(Add Screenshot)* | *(Add Screenshot)* | *(Add Screenshot)* | *(Add Screenshot)* |

---
*Built with ❤️ using Flutter*
