import 'package:flame/components.dart';
import 'package:flame/collisions.dart';
import 'package:flutter/material.dart';
import 'coin_game.dart';
import 'player.dart';

class Bomb extends PositionComponent with HasGameReference<CoinGame>, CollisionCallbacks {
  final double speed;
  Sprite? sprite;
  
  Bomb({this.speed = 200}) : super(size: Vector2(48, 48), anchor: Anchor.center);

  @override
  Future<void> onLoad() async {
    super.onLoad();
    try {
      sprite = await game.loadSprite('bomb.png');
    } catch (_) {}
    add(CircleHitbox());
  }

  @override
  void update(double dt) {
    super.update(dt);
    if (!game.isPlaying) return;
    
    position.y += speed * dt;
    
    // Remove if it goes off screen
    if (position.y > game.size.y + size.y) {
      removeFromParent();
    }
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);
    if (sprite == null) {
      // Fallback placeholder
      canvas.drawCircle(Offset(size.x/2, size.y/2), size.x/2, Paint()..color = Colors.red);
    } else {
      sprite!.render(canvas, size: size);
    }
  }

  @override
  void onCollisionStart(Set<Vector2> intersectionPoints, PositionComponent other) {
    super.onCollisionStart(intersectionPoints, other);
    if (other is Player) {
      game.playBombSound();
      game.gameOver();
      removeFromParent(); // Hit
    }
  }
}
