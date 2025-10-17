# todo_app

A simple TODO application built with Flutter.

## Features

* Add, edit, and delete tasks.
* Mark tasks as complete.
* Set priority (High, Medium, Low) for each task.
* Set a due date for each task.
* Tasks are color-coded based on priority.
* Completed tasks are visually distinguished.

## Getting Started

To run the app, use the following command:

```
flutter run
```

## Project Structure

The project follows a feature-based clean architecture:

* **lib/features/todo/data**: Contains the data layer, including the local data source and repository implementation.
* **lib/features/todo/domain**: Contains the domain layer, including the `Todo` model, `TodoNotifier` for state management, and the repository interface.
* **lib/features/todo/presentation**: Contains the presentation layer, including the main screen, widgets, and dialogs.
