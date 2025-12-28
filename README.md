# Todo App with Flutter & GetX

A feature-rich and customizable To-Do list application built with Flutter, using the GetX ecosystem for state management, routing, and dependency injection.

## ✨ Features

- **Create, Read, Update, Delete (CRUD):** Easily manage your tasks.
- **Mark as Complete:** Keep track of what you've accomplished.
- **Due Dates:** Assign deadlines to your tasks.
- **Task Categories:** Organize tasks into categories like "Personal", "Work", etc.
- **Local Reminders:** Get notified 5 minutes before a task is due.
- **Theme Customization:**
    - Switch between Light, Dark, and System default themes.
    - A clean and modern UI.
- **Personalization:**
    - Set your name.
    - Add a profile picture from your device's gallery.
- **Persistent Storage:** Your tasks, user profile, and theme settings are saved locally on your device using Hive.
- **Responsive Design:** The UI adapts to different screen sizes.

## 🛠️ Tech Stack & Dependencies

- **Framework:** Flutter
- **State Management:** GetX
- **Local Storage:** Hive
- **Local Notifications:** `flutter_local_notifications`
- **Permissions:** `permission_handler`
- **Image Picking:** `image_picker`
- **Code Generation:** `hive_generator`, `build_runner`

## 🚀 Getting Started

### Prerequisites

Ensure you have the Flutter SDK installed on your system. For more information, see the [Flutter installation guide](https://flutter.dev/docs/get-started/install).

### Installation & Setup

1.  **Clone the repository:**
    ```sh
    git clone <your-repository-url>
    cd <repository-folder>
    ```

2.  **Get dependencies:**
    ```sh
    flutter pub get
    ```

3.  **Run the build runner:**
    This is required to generate the necessary adapter for Hive.
    ```sh
    dart run build_runner build --delete-conflicting-outputs
    ```

4.  **Run the application:**
    ```sh
    flutter run
    ```

## 📂 Project Structure

The project follows a feature-based structure, organized into modules for better separation of concerns.

```
lib/
├── data/
│   ├── controllers/      # Global controllers (e.g., ThemeController)
│   ├── models/           # Data models (e.g., Todo, Category)
│   └── services/         # Core services (e.g., Storage, Notifications)
│
├── modules/
│   ├── add_todo/         # Add new task screen
│   ├── dashboard/        # Main screen with bottom navigation
│   ├── home/             # Home screen displaying tasks
│   ├── onboarding/       # Initial setup screen
│   └── settings/         # Settings screen for personalization and theme
│
├── main.dart             # App entry point
└── routes/               # GetX route definitions
```

## Future Improvements

- Cloud synchronization with a backend service (e.g., Firebase).
- More advanced filtering and sorting options.
- Analytics to track task completion.
