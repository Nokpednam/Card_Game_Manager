<div align="center">

# Card Game Manager

A comprehensive Flutter application for managing card games, tracking scores, and keeping your game nights organized.

![Flutter](https://img.shields.io/badge/Flutter-%2302569B.svg?style=for-the-badge&logo=Flutter&logoColor=white)
![Dart](https://img.shields.io/badge/dart-%230175C2.svg?style=for-the-badge&logo=dart&logoColor=white)
![SQLite](https://img.shields.io/badge/sqlite-%2307405e.svg?style=for-the-badge&logo=sqlite&logoColor=white)
![Provider](https://img.shields.io/badge/Provider-State_Management-blue?style=for-the-badge)

</div>

---

## About The Project

**Card Game Manager** is a mobile application built with Flutter that helps users manage their card games efficiently. It provides tools to track game sessions, record expenses or scores, and manage player statistics seamlessly using local database storage.

### Key Features

- **Game Session Tracking**: Keep track of ongoing and past card games.
- **Score & Expense Management**: Easily input and calculate scores or expenses.
- **Local Storage**: Reliable offline access powered by SQLite.
- **State Management**: Smooth and responsive UI with the Provider package.
- **Cross-Platform**: Available for both iOS and Android platforms.

---

## Screenshots

| Home Screen | Card Details |
| :---: | :---: |
| <img src="assets/images/home.png" width="250" alt="Home Screen"/> | <img src="assets/images/detail.png" width="250" alt="Card Details"/> |

| Add Card | Edit Card | Empty State |
| :---: | :---: | :---: |
| <img src="assets/images/add_card.png" width="250" alt="Add Card"/> | <img src="assets/images/edit_card.png" width="250" alt="Edit Card"/> | <img src="assets/images/empty.png" width="250" alt="Empty State"/> |

---

## Tech Stack

- **Framework**: [Flutter](https://flutter.dev/)
- **Language**: [Dart](https://dart.dev/)
- **State Management**: Provider
- **Local Database**: sqflite
- **Formatting**: intl

---

## Getting Started

To get a local copy up and running, follow these simple steps.

### Prerequisites

- Flutter SDK
- Dart SDK
- Android Studio / VS Code

### Installation

1. Clone the repository:
   ```sh
   git clone https://github.com/Nokpednam/Card_Game_Manager.git
   ```
2. Navigate to the project directory:
   ```sh
   cd Card_Game_Manager
   ```
3. Install dependencies:
   ```sh
   flutter pub get
   ```
4. Run the app:
   ```sh
   flutter run
   ```

---

## Project Structure

```text
lib/
 ├── main.dart             # Application entry point
 ├── models/               # Data models
 ├── providers/            # State management (Provider)
 ├── screens/              # UI screens
 ├── services/             # Local database and API services
 └── widgets/              # Reusable UI components
```

---

## Contributing

Contributions are what make the open source community such an amazing place to learn, inspire, and create. Any contributions you make are **greatly appreciated**.

1. Fork the Project
2. Create your Feature Branch (`git checkout -b feature/AmazingFeature`)
3. Commit your Changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the Branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

---

<div align="center">
  Developed by <a href="https://github.com/Nokpednam">Nokpednam</a>
</div>
