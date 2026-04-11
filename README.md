# Kata Golla by 7

A polished Flutter Tic Tac Toe application with modern UI, real-time match history, Firebase Firestore integration, and Provider-based state management.

## Overview

Kata Golla by 7 includes:

- Player setup flow with name validation
- Real-time game board with win/tie detection
- Turn timer (10 seconds per turn)
- Automatic timeout rule: if a player runs out of time, the opponent wins
- Live match history from Firestore
- Win rate and total match statistics
- Android and iOS support

## Tech Stack

- Flutter (Material 3)
- Dart
- Provider (state management)
- Firebase Core
- Cloud Firestore
- Google Fonts
- Intl

## Project Structure

```text
lib/
	main.dart
	firebase_options.dart
	models/
		match_model.dart
	providers/
		game_provider.dart
		history_provider.dart
	screens/
		setup_screen.dart
		game_screen.dart
		history_screen.dart
	services/
		firestore_service.dart
	theme/
		app_theme.dart
	widgets/
		game_board.dart
		match_tile.dart
```

## Prerequisites

- Flutter SDK installed
- Xcode (for iOS simulator)
- Android Studio + Android SDK (for Android emulator)
- CocoaPods installed (`pod --version`)
- Firebase CLI (`firebase --version`)
- FlutterFire CLI (`flutterfire --version`)

## Installation

1. Install dependencies:

```bash
flutter pub get
```

2. (Recommended after major dependency changes)

```bash
flutter clean
flutter pub get
```

## Firebase Setup

This project uses FlutterFire-generated config.

1. Login to Firebase CLI:

```bash
firebase login
```

2. Configure FlutterFire for Android and iOS:

```bash
flutterfire configure \
	--project=radiant-toe \
	--platforms=android,ios \
	--android-package-name=com.example.tictactoe_p002 \
	--ios-bundle-id=com.example.tictactoeP002 \
	--out=lib/firebase_options.dart \
	--yes \
	--overwrite-firebase-options
```

3. In Firebase Console:

- Enable Cloud Firestore API
- Create Firestore database (`(default)`) in Native mode
- Set development rules while testing

Example development rules:

```txt
rules_version = '2';
service cloud.firestore {
	match /databases/{database}/documents {
		match /{document=**} {
			allow read, write: if true;
		}
	}
}
```

## Run the App

### Android

```bash
flutter run -d emulator-5554
```

### iOS

```bash
flutter run -d 8CEB9BBF-5C7E-4085-B262-6961A5B4F01D
```

Or select device interactively:

```bash
flutter run
```

## Quality Checks

Run static analysis:

```bash
flutter analyze
```

Run tests:

```bash
flutter test
```

## iOS CocoaPods Notes

If iOS build fails after Firebase plugin updates, refresh pods:

```bash
cd ios
rm -rf Pods Podfile.lock
pod install --repo-update
cd ..
```

## Match History Verification

1. Start a game
2. Complete a match (win/tie/timeout)
3. Open History screen
4. Confirm:
	 - New match tile appears
	 - Total games increases
	 - Win rate updates

## Troubleshooting

- `permission-denied` from Firestore:
	- Check Firestore rules and Firebase project selection
- `database (default) does not exist`:
	- Create Firestore database in Firebase Console
- Android install storage errors:

```bash
adb uninstall com.example.tictactoe_p002
flutter run -d emulator-5554
```

## License

Academic project / coursework repository.
