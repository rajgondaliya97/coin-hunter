import 'package:flame/components.dart';
import 'package:flame/collisions.dart';
import 'package:flutter/material.dart';
import 'coin_game.dart';

class Player extends PositionComponent with HasGameReference<CoinGame>, CollisionCallbacks {
  Sprite? sprite;

  Player() : super(size: Vector2(64, 64), anchor: Anchor.center);

  @override
  Future<void> onLoad() async {
    super.onLoad();
    try {
      sprite = await game.loadSprite('player.png');
    } catch (_) {
      // Fallback handled in render if sprite is null
    }
    
    // Add collision hitbox
    add(RectangleHitbox());
  }

  @override
  void update(double dt) {
    super.update(dt);
    // Keep player within screen bounds
    if (position.x < size.x / 2) {
      position.x = size.x / 2;
    } else if (position.x > game.size.x - size.x / 2) {
      position.x = game.size.x - size.x / 2;
    }
  }
  
  @override
  void render(Canvas canvas) {
    super.render(canvas);
    if (sprite == null) {
      // Fallback placeholder
      canvas.drawRect(size.toRect(), Paint()..color = const Color(0xFF00FF00));
    } else {
      sprite!.render(canvas, size: size);
    }
  }
}
