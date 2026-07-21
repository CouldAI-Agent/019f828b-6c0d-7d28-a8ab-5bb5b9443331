# Car Game App

A fun, interactive car game app built with Flutter that features background music and operates exclusively when a mobile data connection is active. All game data is stored locally on the device for a seamless, offline-first storage experience while maintaining the data connection requirement.

## Features
- **Car Game**: Dodge obstacles and survive as long as possible.
- **Music Player**: Toggle background music on or off while playing the game.
- **Mobile Data Check**: The app ensures that it only runs when a mobile data connection is active.
- **Local Storage**: All game progress and settings are saved locally on the device.

## Main User Flows
1. **Network Check**: On app startup, the network connectivity is verified to ensure mobile data is enabled.
2. **Game Screen**: The main game interface where the user controls the car.
3. **Music Control**: A floating action button toggles the music state.

## Tech Stack
- Flutter
- Dart
- `connectivity_plus` (for network checking)
- `just_audio` (for music playback)
- `shared_preferences` (for local storage)

## Setup and Run Instructions
1. Ensure Flutter is installed on your machine.
2. Run `flutter pub get` to fetch dependencies.
3. Run `flutter run` to start the application on your connected device or emulator.

---

## About CouldAI
This app was generated with [CouldAI](https://could.ai), an AI app builder for cross-platform apps that turns prompts into real native iOS, Android, Web, and Desktop apps with autonomous AI agents that architect, build, test, deploy, and iterate production-ready applications.
