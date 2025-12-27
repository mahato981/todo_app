# 🚀 Quick Start Guide - GitHub Actions

## Getting APKs from GitHub Actions

### Method 1: Automatic Build (After Push)

1. **Push your code to GitHub:**
   ```bash
   git add .
   git commit -m "Your commit message"
   git push
   ```

2. **Wait for build to complete** (usually 3-5 minutes)

3. **Download APK:**
   - Go to your repository on GitHub
   - Click **Actions** tab
   - Click on the latest workflow run
   - Scroll to **Artifacts** section at the bottom
   - Download the APK you need

### Method 2: Manual Trigger

1. **Go to GitHub Actions:**
   - Visit your repository
   - Click **Actions** tab

2. **Trigger build:**
   - Click **Build Android APK** workflow (left sidebar)
   - Click **Run workflow** button (right side)
   - Select branch (usually `main`)
   - Click green **Run workflow** button

3. **Wait and download:**
   - Workflow will appear in the list
   - Click on it to see progress
   - Once complete, download from **Artifacts**

## Available Artifacts

| Artifact | Description | Retention |
|----------|-------------|-----------|
| `todo-app-debug-X.X.X` | Debug APK for testing | 30 days |
| `todo-app-release-X.X.X` | Optimized release APK | 90 days |
| `todo-app-bundle-X.X.X` | App Bundle for Play Store | 90 days |

## Build Status Badge

Add this to your README.md (replace YOUR_USERNAME):

```markdown
![Build](https://github.com/YOUR_USERNAME/todo_app/workflows/Build%20Android%20APK/badge.svg)
```

## Troubleshooting

### Build Fails
- Check the workflow logs in Actions tab
- Ensure all tests pass locally: `flutter test`
- Verify dependencies: `flutter pub get`

### No Artifacts
- Artifacts only appear after successful builds
- Check if the workflow completed successfully
- Look for red X marks indicating failures

### Workflow Not Running
- Ensure GitHub Actions is enabled in repository settings
- Check that you pushed to `main`, `master`, or `develop` branch
- Verify `.github/workflows/` files are committed

## Local Building (No GitHub Needed)

```bash
# Debug APK (good for testing)
flutter build apk --debug

# Release APK (optimized, smaller size)
flutter build apk --release

# App Bundle (for Google Play Store)
flutter build appbundle --release
```

**Built files location:**
- `build/app/outputs/flutter-apk/app-debug.apk`
- `build/app/outputs/flutter-apk/app-release.apk`
- `build/app/outputs/bundle/release/app-release.aab`

## Creating Releases

To create a versioned release:

```bash
# Tag the version
git tag v1.0.0
git push origin v1.0.0
```

The workflow will automatically:
- Build APK and AAB
- Create GitHub release
- Attach files to release

## Need Help?

- 📖 [Full Documentation](README.md)
- 🐛 [Report Issues](../../issues)
- 💬 [Discussions](../../discussions)
