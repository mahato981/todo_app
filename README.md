# Todo App with SQLite Database

[![Build Status](https://github.com/mahato981/todo_app/workflows/Build%20Android%20APK/badge.svg)](https://github.com/mahato981/todo_app/actions)
[![Test Status](https://github.com/mahato981/todo_app/workflows/Test/badge.svg)](https://github.com/mahato981/todo_app/actions)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
[![Flutter Version](https://img.shields.io/badge/Flutter-3.24.5-blue.svg)](https://flutter.dev/)

A simple and fast Flutter application demonstrating SQLite database operations with a clean Todo List interface.

> **Note:** Replace `YOUR_USERNAME` in the badges above with your actual GitHub username after pushing to GitHub.

## Features

- ✅ **Create** new todos with title and description
- 📖 **Read** all todos from SQLite database
- ✏️ **Update** existing todos
- 🗑️ **Delete** individual todos or clear all
- ✔️ **Mark** todos as completed/incomplete
- 📅 **Timestamps** showing when each todo was created
- 💾 **Persistent storage** using SQLite
- 🎨 **Material Design 3** UI

## Database Features

This app demonstrates all CRUD operations:

- **Create**: Add new todo items to the database
- **Read**: Fetch and display all todos
- **Update**: Edit existing todos and toggle completion status
- **Delete**: Remove individual todos or clear the entire database

## Project Structure

```
lib/
├── main.dart                    # Main app and UI screens
├── models/
│   └── todo.dart               # Todo model with database mapping
└── database/
    └── database_helper.dart    # SQLite database helper (Singleton pattern)
```

## Database Schema

```sql
CREATE TABLE todos (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  title TEXT NOT NULL,
  description TEXT NOT NULL,
  isCompleted INTEGER NOT NULL,
  createdAt TEXT NOT NULL
)
```

## How to Run

1. **Clone or navigate to the project directory:**
   ```bash
   cd todo_app
   ```

2. **Get dependencies:**
   ```bash
   flutter pub get
   ```

3. **Run on Linux:**
   ```bash
   flutter run -d linux
   ```

4. **Run on Android:**
   ```bash
   flutter run -d android
   ```

## How to Use

1. **Add a Todo**: Tap the `+` floating action button
2. **View Todos**: All todos are displayed on the main screen
3. **Complete a Todo**: Tap the checkbox to mark as completed
4. **Edit a Todo**: Tap the edit icon (blue pencil)
5. **Delete a Todo**: Tap the delete icon (red trash)
6. **Clear All**: Tap the sweep icon in the app bar

## Testing

Run tests with:
```bash
flutter test
```

## Dependencies

- `sqflite`: ^2.4.1 - SQLite plugin for Flutter
- `path`: ^1.9.0 - File path manipulation
- `sqflite_common_ffi`: ^2.3.4 (dev) - For testing

## Key Concepts Demonstrated

- **Singleton Pattern**: Database helper uses singleton for single instance
- **Async/Await**: All database operations are asynchronous
- **Future**: Proper handling of asynchronous database operations
- **StatefulWidget**: UI updates when data changes
- **Navigation**: Push/pop navigation between screens
- **Form Validation**: Input validation for todo fields
- **Dialog Boxes**: Confirmation dialogs for destructive actions

## 📦 Building APK

### Using GitHub Actions (Recommended)

The project includes automated workflows that build APK files on every push:

1. Push your code to GitHub
2. Go to the **Actions** tab in your repository
3. Find the **Build Android APK** workflow
4. Download the built APK from the artifacts section

You can also manually trigger a build:
- Go to **Actions** → **Build Android APK** → **Run workflow**

### Building Locally

**Debug APK:**
```bash
flutter build apk --debug
```

**Release APK:**
```bash
flutter build apk --release
```

**App Bundle (for Google Play):**
```bash
flutter build appbundle --release
```

The built files will be in:
- Debug APK: `build/app/outputs/flutter-apk/app-debug.apk`
- Release APK: `build/app/outputs/flutter-apk/app-release.apk`
- App Bundle: `build/app/outputs/bundle/release/app-release.aab`

## 🚀 GitHub Integration

This project includes comprehensive GitHub configurations:

- **Automated Builds**: APK builds on every push and PR
- **Testing Pipeline**: Automated tests, code analysis, and formatting checks
- **Issue Templates**: Bug reports and feature requests
- **PR Template**: Structured pull request format
- **Dependabot**: Automatic dependency updates
- **Code of Conduct**: Community guidelines
- **Contributing Guide**: How to contribute to the project

See [.github/workflows/README.md](.github/workflows/README.md) for more details.

## 🤝 Contributing

Contributions are welcome! Please read [CONTRIBUTING.md](CONTRIBUTING.md) for details on our code of conduct and the process for submitting pull requests.

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- Flutter team for the amazing framework
- SQLite for reliable local storage
- Contributors and users of this project
