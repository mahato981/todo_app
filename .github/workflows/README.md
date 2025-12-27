# GitHub Actions Workflows

This directory contains automated workflows for the Todo App.

## Available Workflows

### 🏗️ Build APK (`build-apk.yml`)

Automatically builds Android APK and App Bundle on push and pull requests.

**Triggers:**
- Push to `main`, `master`, or `develop` branches
- Pull requests to `main`, `master`, or `develop` branches
- Manual trigger from GitHub Actions tab

**What it does:**
1. Sets up Java 17 and Flutter 3.24.5
2. Runs code analysis and formatting checks
3. Executes tests with coverage
4. Builds debug APK
5. Builds release APK
6. Builds release App Bundle (AAB)
7. Uploads artifacts (APK and AAB files)
8. Creates GitHub release if triggered by a version tag

**Artifacts:**
- Debug APK (retained for 30 days)
- Release APK (retained for 90 days)
- App Bundle/AAB (retained for 90 days)

### 🧪 Test (`test.yml`)

Runs tests, code analysis, and formatting checks.

**Triggers:**
- Push to `main`, `master`, or `develop` branches
- Pull requests to `main`, `master`, or `develop` branches

**What it does:**
1. Verifies code formatting
2. Runs static code analysis
3. Executes tests with coverage
4. Uploads coverage reports to Codecov

## How to Use

### Manual Build Trigger

1. Go to the **Actions** tab in your GitHub repository
2. Select **Build Android APK** workflow
3. Click **Run workflow** button
4. Select the branch and click **Run workflow**

### Download Built APKs

1. Go to the **Actions** tab
2. Click on a completed workflow run
3. Scroll down to **Artifacts** section
4. Download the APK or AAB file you need

### Create a Release

To automatically create a GitHub release with APK and AAB:

1. Create and push a version tag:
   ```bash
   git tag v1.0.0
   git push origin v1.0.0
   ```

2. The workflow will automatically:
   - Build the release APK and AAB
   - Create a GitHub release with the tag
   - Attach the APK and AAB files to the release

## Requirements

No secrets or special configuration needed! The workflows use:
- Public GitHub Actions
- Built-in `GITHUB_TOKEN` for releases

## Troubleshooting

### Build Fails

- Check the workflow logs in the Actions tab
- Ensure `pubspec.yaml` dependencies are correct
- Make sure all tests pass locally: `flutter test`

### Artifacts Not Available

- Artifacts are only created after successful builds
- Debug APKs are retained for 30 days
- Release APKs and AABs are retained for 90 days

### Coverage Upload Fails

- Codecov upload is set to `continue-on-error: true`
- It won't fail the build if upload fails
- Set up Codecov integration for coverage reports

## Badge for README

Add this badge to your README.md to show build status:

```markdown
![Build Status](https://github.com/YOUR_USERNAME/YOUR_REPO/workflows/Build%20Android%20APK/badge.svg)
```

Replace `YOUR_USERNAME` and `YOUR_REPO` with your actual GitHub username and repository name.
