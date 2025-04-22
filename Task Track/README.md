![WhatsApp Image 2025-04-22 at 12 41 02_8a09ff77](https://github.com/user-attachments/assets/ec73d375-d4cb-461f-8b08-b9153f1414b3)# TaskTrack - Task Management Mobile App

**TaskTrack** is a task management mobile application built with **Flutter**. This app helps users manage their tasks efficiently by providing features such as adding, editing, deleting, marking tasks as completed, generating PDF reports, and receiving notifications. It also supports theme customization (dark/light mode) and integrates local storage (SQLite) to save task data.

---

## Features

- **Home Screen**: View all tasks and interact with each one (edit, delete, mark as completed).
- **Add Task Screen**: Add new tasks with a title, description, and due date.
- **Edit Task Screen**: Modify details of an existing task.
- **Completed Tasks Screen**: View and manage tasks that have been marked as completed.
- **Settings Screen**: Change between dark and light modes and manage notifications.
- **Notification System**: Get reminders or alerts about tasks.
- **PDF Report**: Generate a PDF report of all tasks and share or print them.

---
![Uploading WhatsApp Imag![WhatsApp Image 2025-04-22 at 12 41 02_d7d94323](https://github.com/user-attachments/assets/ac298e19-57dd-4df0-8d74-885959e3ae34)![WhatsApp Image 2025-04-22 at 12 41 03_e4147373](https://github.com/user-attachments/assets/deb256e3-1f78-49ad-aa2b-7c781f687afa)
e 2025-04-22 at 12.41.02_8a09ff77.jpg…]()
![WhatsApp Image 2025-04-22 at 12 41 01_b32e444d](https://github.com/user-attachments/assets/abb53c56-6426-4a93-8f3f-3a78dceb9ad8)







---
## Video Demo

## Dependencies

This project uses the following dependencies:

- **flutter**: SDK for building cross-platform mobile apps.
- **sqflite**: SQLite database management for local data storage (null-safe version).
- **path_provider**: Helps to retrieve the correct file path for storing SQLite databases.
- **flutter_spinkit**: Spinner animations for loading indicators (check if null-safe).
- **cupertino_icons**: Provides Cupertino (iOS-style) icons for the app.
- **carousel_slider**: Used for carousel widgets (null-safe version).
- **flutter_local_notifications**: Allows for local notifications to notify the user of tasks and reminders.
- **provider**: State management solution for managing state throughout the app (e.g., dark mode).
- **permission_handler**: Manages app permissions for tasks like notifications and storage access.
- **pdf**: Provides PDF generation capabilities for tasks and reports.
- **printing**: Used to print the generated PDFs.

### Example `pubspec.yaml`

```yaml
dependencies:
  flutter:
    sdk: flutter
  sqflite: ^2.4.0  # SQLite for database management (null-safe version)
  path_provider: ^2.1.5  # To get the correct path for storing the SQLite file
  flutter_spinkit: ^5.1.0  # Spinner animations (check if null-safe)
  cupertino_icons: ^1.0.0  # Cupertino icons for iOS-like design
  carousel_slider: ^4.0.0  # For carousel widget (null-safe version)
  flutter_local_notifications: ^17.2.4 # For local notifications
  provider: ^6.1.2  # For state management, if needed in the future (useful for managing dark mode state)
  permission_handler: ^10.2.0
  pdf: ^3.6.0
  printing: ^5.5.0
---
## Installation Instructions

### Prerequisites

To run this app, you need the following:
- **Flutter SDK**: [Install Flutter](https://flutter.dev/docs/get-started/install)
- **Dart SDK**: Included with the Flutter installation.
- **Android Studio** or **Visual Studio Code**: Preferred IDE for Flutter development.
- **An Android or iOS device** or emulator to run the app.

### Steps to Run the App

1. **Clone the Repository**

   Clone the project to your local machine:
   ```bash
   git clone https://github.com/motayyabb/tasktrack.git
