# Todo App

A simple and clean to-do list application built with Flutter. Add tasks, mark them as complete, and remove them with a swipe or a tap.

## Screenshot

![Home screen](screenshots/ss1.png)
![Add new task screen](screenshots/ss2.png)
![Delete task with swipe](screenshots/ss3.png)

## Features

- Add new tasks with an optional description
- Mark tasks as complete or incomplete with a single tap
- Delete tasks via a delete button or by swiping
- Clean, Material 3 design

## Tech Stack

- **Flutter** (Dart 3)
- **Material 3** for UI components
- State management with `StatefulWidget` and `setState`

## Project Structure

lib/

├── models/

│   └── task.dart          # Task data model

├── screens/

│   └── todo_home_page.dart # Main screen with task list

├── widgets/

│   └── task_tile.dart      # Reusable task list item

└── main.dart               # App entry point

## Getting Started

Make sure you have the [Flutter SDK](https://docs.flutter.dev/get-started/install) installed.

1. Clone the repository:
```bash
   git clone https://github.com/rdagli97/todo_app.git
```
2. Navigate into the project folder:
```bash
   cd todo_app
```
3. Install dependencies:
```bash
   flutter pub get
```
4. Run the app:
```bash
   flutter run
```

## What I Learned

This project was built as a hands-on way to learn Flutter fundamentals, including:

- Building UIs with widgets (`Scaffold`, `ListView`, `ListTile`, `Dismissible`)
- Managing state with `setState`
- Creating reusable custom widgets and passing data via callbacks
- Organizing a project into models, screens, and widgets