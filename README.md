<div align="center">

# Scholar Chat

**A real-time group chat app built with Flutter and Firebase.**
Email sign-in, live messages, and secured database access.

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![Firebase](https://img.shields.io/badge/Firebase-FFCA28?style=for-the-badge&logo=firebase&logoColor=111111)

<br />

<img src="screenshots/login.png" width="200" alt="Login" />
<img src="screenshots/register.png" width="200" alt="Register" />
<img src="screenshots/chat.png" width="200" alt="Chat" />

</div>

## Download

[Download the latest Android APK](https://github.com/nada-elasasy/Chat-App/releases/latest)

## Table of contents

- [Features](#features)
- [How it works](#how-it-works)
- [Security](#security)
- [Tech stack](#tech-stack)
- [Project structure](#project-structure)
- [Getting started](#getting-started)
- [Author](#author)

## Features

| | Feature | Details |
| --- | --- | --- |
| 🔐 | **Authentication** | Register and log in with email and password. |
| 💬 | **Real-time chat** | New messages appear instantly. |
| 🕒 | **Message details** | Send time, and the display name on other people's messages. |
| 📅 | **Date separators** | Messages are grouped under Today, Yesterday, or the date. |
| 📋 | **Copy message** | Long press a message to copy it. |
| 🔑 | **Password reset** | Send a reset link by email. |
| 🔁 | **Stays signed in** | The session is restored when the app reopens. |
| ⚠️ | **Clear errors** | Friendly messages for wrong password, weak password, and no connection. |

## How it works

1. The user signs in with Firebase Authentication.
2. Messages are saved in a Cloud Firestore collection.
3. The chat screen listens to that collection and updates live.

## Security

The rules in [`firestore.rules`](firestore.rules) ensure that:

- Only signed-in users can read messages.
- A user can only send messages under their own user ID, with the server time.
- Messages must contain 1 to 500 characters.
- Messages cannot be edited or deleted from the app.

## Tech stack

| Purpose | Tool |
| --- | --- |
| Framework | Flutter and Dart |
| Authentication | firebase_auth |
| Database | cloud_firestore |
| Loading overlay | modal_progress_hud_nsn |

## Project structure

```
lib/
├── helper/      # Error messages and snack bar
├── models/      # Data models
├── screens/     # Login, register, chat
├── widgets/     # Reusable widgets
└── main.dart
```

## Getting started

```bash
git clone https://github.com/nada-elasasy/Chat-App.git
cd Chat-App
flutter pub get
flutter run
```

To use your own Firebase project:

1. Enable Email/Password sign-in and create a Firestore database.
2. Run `flutterfire configure`.
3. Publish the rules from `firestore.rules`.

## Author

**Nada Mohamed El-Asasy**

- GitHub: [nada-elasasy](https://github.com/nada-elasasy)
- LinkedIn: [Nada Mohamed](https://www.linkedin.com/in/nada-mohammed-174917388)
