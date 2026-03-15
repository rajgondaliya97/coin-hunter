import 'package:flame/components.dart';
import 'package:flame/collisions.dart';
import 'package:flutter/material.dart';
import 'coin_game.dart';
import 'player.dart';

class Coin extends PositionComponent with HasGameReference<CoinGame>, CollisionCallbacks {
  final double speed;
  Sprite? sprite;
  
  Coin({this.speed = 150}) : super(size: Vector2(32, 32), anchor: Anchor.center);

  @override
  Future<void> onLoad() async {
    super.onLoad();
    try {
      sprite = await game.loadSprite('coin.png');
    } catch (_) {}
    add(CircleHitbox());
  }

  @override
  void update(double dt) {
    super.update(dt);
    if (!game.isPlaying) return;
    
    position.y += speed * dt;
    
    // Remove if it goes off screen to avoid memory leaks
    if (position.y > game.size.y + size.y) {
      removeFromParent();
    }
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);
    if (sprite == null) {
      // Fallback placeholder
      canvas.drawCircle(Offset(size.x/2, size.y/2), size.x/2, Paint()..color = Colors.amber);
    } else {
      sprite!.render(canvas, size: size);
    }
  }

  @override
  void onCollisionStart(Set<Vector2> intersectionPoints, PositionComponent other) {
    super.onCollisionStart(intersectionPoints, other);
    if (other is Player) {
      game.playCoinSound();
      game.addScore(10);
      removeFromParent(); // Collected
    }
  }
}
