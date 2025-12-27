# Contributing to Todo App

Thank you for considering contributing to Todo App! 🎉

## 🤝 How to Contribute

### Reporting Bugs

1. Check if the bug has already been reported in [Issues](../../issues)
2. If not, create a new issue using the **Bug Report** template
3. Provide as much detail as possible:
   - Steps to reproduce
   - Expected vs actual behavior
   - Device and OS information
   - Screenshots or error logs

### Suggesting Features

1. Check if the feature has already been requested in [Issues](../../issues)
2. Create a new issue using the **Feature Request** template
3. Describe:
   - The problem it solves
   - How you envision it working
   - Any alternatives you've considered

### Contributing Code

#### Prerequisites

- Flutter SDK (3.24.5 or later)
- Dart SDK (comes with Flutter)
- Android Studio or VS Code with Flutter extensions
- Git

#### Setup Development Environment

1. **Fork the repository**
   ```bash
   # Click the "Fork" button on GitHub
   ```

2. **Clone your fork**
   ```bash
   git clone https://github.com/YOUR_USERNAME/todo_app.git
   cd todo_app
   ```

3. **Add upstream remote**
   ```bash
   git remote add upstream https://github.com/ORIGINAL_OWNER/todo_app.git
   ```

4. **Install dependencies**
   ```bash
   flutter pub get
   ```

5. **Run the app**
   ```bash
   flutter run
   ```

#### Making Changes

1. **Create a new branch**
   ```bash
   git checkout -b feature/your-feature-name
   # or
   git checkout -b fix/your-bug-fix
   ```

2. **Make your changes**
   - Write clean, readable code
   - Follow the existing code style
   - Add comments for complex logic
   - Update documentation if needed

3. **Test your changes**
   ```bash
   # Run tests
   flutter test
   
   # Check formatting
   dart format .
   
   # Run analysis
   flutter analyze
   ```

4. **Commit your changes**
   ```bash
   git add .
   git commit -m "feat: add new feature"
   # or
   git commit -m "fix: resolve issue with ..."
   ```

   **Commit Message Format:**
   - `feat:` New feature
   - `fix:` Bug fix
   - `docs:` Documentation changes
   - `style:` Code style changes (formatting, etc.)
   - `refactor:` Code refactoring
   - `test:` Adding or updating tests
   - `chore:` Maintenance tasks

5. **Push to your fork**
   ```bash
   git push origin feature/your-feature-name
   ```

6. **Create a Pull Request**
   - Go to your fork on GitHub
   - Click "New Pull Request"
   - Fill out the PR template
   - Link any related issues

#### Pull Request Guidelines

- ✅ Follow the PR template
- ✅ Link related issues
- ✅ Add screenshots for UI changes
- ✅ Ensure all tests pass
- ✅ Update documentation if needed
- ✅ Keep PRs focused (one feature/fix per PR)
- ✅ Respond to review feedback promptly

## 📋 Code Style Guidelines

### Dart/Flutter

- Follow the [Dart Style Guide](https://dart.dev/guides/language/effective-dart/style)
- Use `dart format` before committing
- Keep functions small and focused
- Use meaningful variable and function names
- Add comments for complex logic

### File Organization

```
lib/
├── main.dart              # App entry point
├── models/                # Data models
│   └── todo.dart
├── database/              # Database logic
│   └── database_helper.dart
├── screens/               # UI screens (if added)
└── widgets/               # Reusable widgets (if added)
```

### Database Changes

- Always provide migration paths
- Update database version number
- Test with both new and existing databases
- Document schema changes in code comments

## 🧪 Testing

### Running Tests

```bash
# Run all tests
flutter test

# Run with coverage
flutter test --coverage

# Run specific test file
flutter test test/widget_test.dart
```

### Writing Tests

- Write tests for new features
- Update tests for bug fixes
- Aim for good coverage of critical paths
- Test edge cases and error conditions

### Test Structure

```dart
group('Feature description', () {
  test('should do something', () {
    // Arrange
    // Act
    // Assert
  });
});
```

## 🔄 Keeping Your Fork Updated

```bash
# Fetch upstream changes
git fetch upstream

# Merge upstream changes
git checkout main
git merge upstream/main

# Push to your fork
git push origin main
```

## 📝 Documentation

- Update README.md for significant changes
- Add inline comments for complex code
- Update API documentation if applicable
- Include examples for new features

## ❓ Questions?

- Open a [Discussion](../../discussions)
- Ask in a new [Issue](../../issues)
- Check existing documentation

## 📜 License

By contributing, you agree that your contributions will be licensed under the same license as the project.

## 🙏 Thank You!

Your contributions make this project better for everyone. We appreciate your time and effort! ❤️
