import 'dart:math';
import 'package:flame/game.dart';
import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flutter/material.dart';

import 'player.dart';
import 'coin.dart';
import 'bomb.dart';

class CoinGame extends FlameGame with PanDetector, HasCollisionDetection {
  int score = 0;
  bool isPlaying = false;
  
  late TextComponent scoreText;
  late Player player;
  
  double spawnTimer = 0;
  final Random random = Random();
  double difficultyMultiplier = 1.0;
  
  @override
  Future<void> onLoad() async {
    super.onLoad();
    
    // Background color
    camera.backdrop.add(
      RectangleComponent(
        size: size,
        paint: Paint()..color = const Color(0xFF222831),
      ),
    );
    
    // Audio loading removed
    
    scoreText = TextComponent(
      text: 'Score: $score',
      position: Vector2(20, 40),
      textRenderer: TextPaint(
        style: const TextStyle(
          color: Colors.white,
          fontSize: 24,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
  
  @override
  void onPanUpdate(DragUpdateInfo info) {
    if (isPlaying) {
      player.position.x += info.delta.global.x;
    }
  }

  @override
  void update(double dt) {
    super.update(dt);
    if (!isPlaying) return;
    
    // Increase difficulty slowly over time
    difficultyMultiplier += dt * 0.01;
    
    spawnTimer += dt;
    // Spawn objects every 1 second (adjusted by difficulty)
    if (spawnTimer > (1.0 / difficultyMultiplier).clamp(0.2, 1.0)) {
      spawnTimer = 0;
      spawnFallingObject();
    }
  }
  
  void spawnFallingObject() {
    final xPos = size.x * 0.1 + random.nextDouble() * (size.x * 0.8);
    final isBomb = random.nextDouble() < 0.3; // 30% chance for a bomb
    
    if (isBomb) {
      final bomb = Bomb(speed: 200 * difficultyMultiplier)
        ..position = Vector2(xPos, -50);
      add(bomb);
    } else {
      final coin = Coin(speed: 150 * difficultyMultiplier)
        ..position = Vector2(xPos, -50);
      add(coin);
    }
  }
  
  @override
  void onMount() {
    super.onMount();
    if (isPlaying) {
      // If start was clicked before mount, add initial components now
      _spawnInitialComponents();
    }
  }

  void startGame() {
    score = 0;
    difficultyMultiplier = 1.0;
    spawnTimer = 0;
    isPlaying = true;
    
    if (isMounted) {
      _spawnInitialComponents();
    }
  }

  void _spawnInitialComponents() {
    _updateScoreText();
    if (!contains(scoreText)) {
      add(scoreText);
    }
    
    player = Player()..position = Vector2(size.x / 2, size.y - 100);
    add(player);
  }
  
  void resetGame() {
    removeAll(children.where((c) => c != camera.backdrop));
    startGame();
  }
  
  void gameOver() {
    isPlaying = false;
    overlays.add('GameOver');
  }
  
  void addScore(int value) {
    score += value;
    _updateScoreText();
  }
  
  void playCoinSound() {
    // Sound removed
  }
  
  void playBombSound() {
    // Sound removed
  }
  
  void _updateScoreText() {
    scoreText.text = 'Score: $score';
  }
}
