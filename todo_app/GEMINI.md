# Gemini TODO App

This document provides an overview of the TODO application, its purpose, implementation details, and file structure.

## Purpose

The purpose of this application is to provide a simple and intuitive way for users to manage their personal tasks. Users can add, delete, and complete tasks, as well as set priorities and due dates.

## Implementation Details

The application is built with Flutter and follows a clean architecture pattern. 

* **State Management:** `ChangeNotifier` and `Provider` are used for state management.
* **Data Persistence:** `shared_preferences` is used to store the TODO list locally on the device.
* **UI:** The UI is built with Flutter's Material Design widgets.

## File Structure

The project is organized by feature, with the main feature being the `todo` feature.

```
lib/
├── main.dart
└── features/
    └── todo/
        ├── data/
        │   ├── data_sources/
        │   │   └── todo_local_data_source.dart
        │   └── repositories/
        │       └── todo_repository_impl.dart
        ├── domain/
        │   ├── models/
        │   │   └── todo.dart
        │   ├── notifiers/
        │   │   └── todo_notifier.dart
        │   └── repositories/
        │       └── todo_repository.dart
        └── presentation/
            ├── screens/
            │   └── todo_list_screen.dart
            └── widgets/
                ├── add_edit_todo_dialog.dart
                └── todo_list_item.dart
```
