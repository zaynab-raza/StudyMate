# StudyMate – Student Task Manager

> **Organize your studies. Stay productive.**

StudyMate is a clean, modern student task manager built with **Flutter** and **Material 3**.
It runs on Android and the web, works completely offline and needs no accounts or APIs.

## Links

| What | Link |
| --- | --- |
| Live web app (GitHub Pages) | https://YOUR-USERNAME.github.io/YOUR-REPO-NAME/ |
| Android APK (GitHub Release) | https://github.com/YOUR-USERNAME/YOUR-REPO-NAME/releases |
| Source code | https://github.com/YOUR-USERNAME/YOUR-REPO-NAME |

## Screenshots

| Dashboard | Add task | Filters |
| --- | --- | --- |
| ![Dashboard](screenshots/dashboard.png) | ![Add task](screenshots/add-task.png) | ![Filters](screenshots/filters.png) |

## Features

- Dashboard with a progress ring and total / completed / pending counts
- "Coming up" list of the next pending deadlines
- Add a task with a title, subject and deadline (date picker); empty titles are rejected
- Mark tasks as completed or pending, delete them (with Undo)
- Filters: All Tasks, Pending, Completed
- Statistics update automatically after every change
- Sample tasks on first launch
- Responsive layout for phones and desktop browsers

> Tasks are kept in memory only, so they reset when the app restarts.

## Tech

- Flutter + Dart, Material 3
- No external packages, no Firebase, no APIs

## Project structure

```
lib/
  main.dart                 App entry point
  theme/app_theme.dart      Colours and Material 3 theme
  models/task.dart          Task model and filter enum
  utils/date_helpers.dart   Date formatting helpers
  screens/home_screen.dart  Dashboard, filters and task list
  widgets/                  Summary card, task card, upcoming tile, add-task sheet
```

## Run locally

```bash
flutter pub get
flutter run                 # connected Android device or emulator
flutter run -d chrome       # web
```

## Build

```bash
flutter build web --release --base-href "/YOUR-REPO-NAME/"
flutter build apk --release
```

The APK is created at `build/app/outputs/flutter-apk/app-release.apk`.

## Deployment

The workflow in `.github/workflows/deploy-web.yml` builds the web app and publishes it to
GitHub Pages on every push to `main`
(repository **Settings → Pages → Source: GitHub Actions**).

## Author

Your Name – Your University – Mobile Computing Lab
