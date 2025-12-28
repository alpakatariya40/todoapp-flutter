# To-Do Application Blueprint

## Overview

This document outlines the architecture and features of a modern to-do application built with Flutter. The application is designed to be user-friendly, feature-rich, and easily extensible. It follows a modular architecture using the GetX framework for state management, dependency injection, and routing.

## Features

*   **Onboarding:** A welcoming onboarding screen for first-time users to personalize their experience by setting their name and profile picture.
*   **To-Do List:** A simple yet powerful to-do list where users can add, edit, and delete tasks.
*   **Task Prioritization:** Users can prioritize tasks as 'High', 'Medium', or 'Low'.
*   **Due Dates:** Each task has a due date to help users stay organized.
*   **Filtering:** Users can filter tasks by their completion status ('All', 'Pending', 'Completed').
*   **Data Persistence:** The app uses Hive for local data storage, ensuring that tasks are saved even when the app is closed.
*   **Personalization:**
    *   **Profile Picture:** Users can set and change their profile picture.
    *   **User Name:** Users can set and change their name.
    *   **Theme:** The app supports light, dark, and system default themes.
*   **Modern UI/UX:** The app features a clean and modern user interface with a visually appealing design, including custom fonts and a responsive layout.

## Architecture

The application is structured into modules, with each module representing a specific feature (e.g., `onboarding`, `dashboard`, `home`, `settings`). This modular approach promotes code reusability and maintainability.

*   **State Management:** GetX is used for state management, providing a simple and reactive way to manage the application's state.
*   **Dependency Injection:** GetX is used for dependency injection, making it easy to provide services and controllers to different parts of the application.
*   **Routing:** GetX is used for routing, allowing for easy navigation between screens.
*   **Local Storage:** Hive is used for local data storage, providing a fast and efficient way to store and retrieve data.

## Project Structure

```
lib
├── data
│   ├── controllers
│   │   └── theme_controller.dart
│   ├── models
│   │   ├── todo.dart
│   │   └── todo.g.dart
│   └── services
│       ├── storage_service.dart
│       └── todo_service.dart
├── modules
│   ├── dashboard
│   │   ├── bindings
│   │   │   └── dashboard_binding.dart
│   │   ├── controllers
│   │   │   └── dashboard_controller.dart
│   │   └── views
│   │       └── dashboard_view.dart
│   ├── home
│   │   ├── controllers
│   │   │   └── home_controller.dart
│   │   ├── views
│   │   │   └── home_view.dart
│   │   └── widgets
│   │       ├── add_todo_dialog.dart
│   │       └── todo_list_item.dart
│   ├── onboarding
│   │   ├── bindings
│   │   │   └── onboarding_binding.dart
│   │   ├── controllers
│   │   │   └── onboarding_controller.dart
│   │   └── views
│   │       └── onboarding_view.dart
│   └── settings
│       ├── controllers
│       │   └── settings_controller.dart
│       └── views
│           └── settings_view.dart
└── main.dart
```
