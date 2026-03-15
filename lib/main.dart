import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'game/coin_game.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: const GameApp(),
      ),
    ),
  );
}

class GameApp extends StatelessWidget {
  const GameApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GameWidget(
      game: CoinGame(),
      overlayBuilderMap: {
        'StartMenu': (context, CoinGame game) {
          return Center(
            child: Card(
              color: Colors.black.withValues(alpha: 0.8),
              child: Padding(
                padding: const EdgeInsets.all(32.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'Coin Hunter',
                      style: TextStyle(
                        fontSize: 48,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 32),
                    ElevatedButton(
                      onPressed: () {
                        game.overlays.remove('StartMenu');
                        game.startGame();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.amber,
                        foregroundColor: Colors.black,
                        textStyle: const TextStyle(fontSize: 24),
                        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
                      ),
                      child: const Text('Start Game'),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
        'GameOver': (context, CoinGame game) {
          return Center(
            child: Card(
              color: Colors.black.withValues(alpha: 0.8),
              child: Padding(
                padding: const EdgeInsets.all(32.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'Game Over',
                      style: TextStyle(
                        fontSize: 48,
                        color: Colors.redAccent,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Score: ${game.score}',
                      style: const TextStyle(
                        fontSize: 32,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 32),
                    ElevatedButton(
                      onPressed: () {
                        game.overlays.remove('GameOver');
                        game.resetGame();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.amber,
                        foregroundColor: Colors.black,
                        textStyle: const TextStyle(fontSize: 24),
                        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
                      ),
                      child: const Text('Play Again'),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      },
      initialActiveOverlays: const ['StartMenu'],
    );
  }
}
