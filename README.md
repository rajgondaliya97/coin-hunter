# Coin Hunter Game

A simple but addictive 2D mobile game built with Flutter and Flame.

## Concept
The player controls a character moving left and right to collect falling coins while avoiding bombs. Over time, the game difficulty increases.

## Requirements
- Flutter SDK (>= 3.0.0)
- Target: iOS, Android, macOS, or Web.

## How to Run

1. Clone or download the repository.
2. Open terminal and navigate to the root directory `coin_hunter`.
3. Run `flutter pub get` to install dependencies.
4. Run `flutter run` and select your target device.

### Example:
```bash
cd coin_hunter
flutter pub get
flutter run -d macOS
```

## Adding Assets

The game relies on visual and audio assets to function properly. Currently, it uses placeholder colored shapes if the images aren't found. 

To use custom assets:

### Images
Place your image files in the `assets/images/` directory. Ensure they are named exactly as follows:
- `player.png` (Recommended size: 64x64) - The character the player controls.
- `coin.png` (Recommended size: 32x32) - The collectible item.
- `bomb.png` (Recommended size: 48x48) - The enemy/obstacle to avoid.

### Audio
Place your sound effect files in the `assets/audio/` directory. Ensure they are named exactly as follows:
- `coin.wav` - Played when the player collects a coin.
- `bomb.wav` - Played when the player hits a bomb.

## Folder Structure

- `lib/main.dart` - Application entry point and UI Overlays implementation.
- `lib/game/coin_game.dart` - The core game loop, state management, and object spawning.
- `lib/game/player.dart` - `Player` component that handles input and boundaries.
- `lib/game/coin.dart` - The `Coin` object and logic for falling.
- `lib/game/bomb.dart` - The `Bomb` object and logic for catching collisions.
