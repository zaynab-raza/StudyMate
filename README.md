# StudyMate – Student Task Manager

StudyMate is a student task management application developed using Flutter and Dart. It helps students organize academic activities, manage deadlines, and monitor their task completion through a simple and responsive interface.

The application supports Android and web platforms and does not require user accounts, external APIs, or a backend service.

## Project Links

| Resource | Link |
|---|---|
| Live Web Application | [StudyMate – GitHub Pages](https://zaynab-raza.github.io/StudyMate/) |
| GitHub Repository | [StudyMate Source Code](https://github.com/zaynab-raza/StudyMate) |
| Android APK | [Download StudyMate v1.0.0](https://github.com/zaynab-raza/StudyMate/releases/download/v1.0.0/app-release.apk) |
| GitHub Release | [View v1.0.0 Release](https://github.com/zaynab-raza/StudyMate/releases/tag/v1.0.0) |

## Features

- **Dashboard:** Displays an overview of academic tasks, including total, completed, and pending task counts.
- **Progress Tracking:** Provides a visual progress indicator based on completed tasks.
- **Upcoming Tasks:** Displays upcoming pending tasks and their deadlines.
- **Add Tasks:** Allows users to create tasks by entering a title, subject, and deadline.
- **Task Completion:** Allows tasks to be marked as completed or pending.
- **Delete Tasks:** Allows users to remove tasks, with an undo option.
- **Task Filtering:** Provides separate views for all tasks, pending tasks, and completed tasks.
- **Automatic Statistics:** Updates task counts and progress when tasks are added, completed, or deleted.
- **Sample Tasks:** Includes example tasks when the application is first launched.
- **Responsive Design:** Provides an adaptable interface for mobile devices and desktop browsers.

## Technologies Used

| Technology | Purpose |
|---|---|
| Flutter | Cross-platform application development |
| Dart | Application programming language |
| Material 3 | User interface and design components |
| Visual Studio Code | Development environment |
| Git | Version control |
| GitHub | Source code hosting and collaboration |
| GitHub Actions | Automated build and deployment |
| GitHub Pages | Web application hosting |

## Project Structure

```text
StudyMate/
│
├── .github/
│   └── workflows/
│       ├── deploy-web.yml
│       └── release-apk.yml
│
├── android/
│   └── Android application configuration
│
├── lib/
│   ├── main.dart
│   ├── models/
│   │   └── task.dart
│   ├── screens/
│   │   └── home_screen.dart
│   ├── theme/
│   │   └── app_theme.dart
│   ├── utils/
│   │   └── date_helpers.dart
│   └── widgets/
│
├── screenshots/
├── web/
├── .gitignore
├── analysis_options.yaml
├── pubspec.yaml
└── README.md
```

## Installation and Setup

### Prerequisites

Before running the project, make sure the following tools are installed:

- Flutter SDK
- Dart SDK
- Visual Studio Code or Android Studio
- Git

### Clone the Repository

Open a terminal and execute:

```bash
git clone https://github.com/zaynab-raza/StudyMate.git
```

Navigate to the project directory:

```bash
cd StudyMate
```

### Install Dependencies

```bash
flutter pub get
```

### Run the Application

To run the application on a connected Android device or emulator:

```bash
flutter run
```

To run the application in Google Chrome:

```bash
flutter run -d chrome
```

## Building the Application

### Build for Web

```bash
flutter build web --release --base-href "/StudyMate/"
```

### Build Android APK

```bash
flutter build apk --release
```

After a successful build, the APK is generated at:

```text
build/app/outputs/flutter-apk/app-release.apk
```

The published Android APK is also available through the GitHub Release section.

## Deployment

### Web Deployment Using GitHub Pages

The web version of StudyMate is deployed using GitHub Pages.

Deployment is automated through GitHub Actions using the workflow:

```text
.github/workflows/deploy-web.yml
```

The workflow builds the Flutter web application and deploys the generated files to GitHub Pages when changes are pushed to the `main` branch.

**Live Application:**  
https://zaynab-raza.github.io/StudyMate/

### Android Release Using GitHub Actions

The Android APK is built and published through a separate GitHub Actions workflow:

```text
.github/workflows/release-apk.yml
```

The workflow is triggered when a version tag is pushed to the repository.

**Release Version:** v1.0.0

**APK Download:**  
https://github.com/zaynab-raza/StudyMate/releases/download/v1.0.0/app-release.apk

## Git and Branch Management

Git and GitHub were used to manage the project's source code and development history.

The project includes the following branches:

- **main:** Contains the main application and deployment-ready code.
- **feature-ui:** Used for implementing and updating user interface improvements.

Changes were committed and pushed to GitHub throughout development.

## Data Storage

StudyMate currently uses in-memory storage for task information.

Tasks are maintained while the application is running. Since persistent database storage has not been implemented, task changes are reset when the application is restarted.

The application does not use Firebase, external APIs, or a remote database.

## Screenshots

Application screenshots can be viewed in the `screenshots` directory of this repository.

## Developer

**Zainab Raza**  
BS Computer Science  
Air University, Islamabad

## Academic Purpose

This application was developed as part of a Flutter lab assignment to demonstrate cross-platform application development, Git and GitHub version control, branch management, automated deployment using GitHub Actions, GitHub Pages hosting, and Android APK release publishing.
