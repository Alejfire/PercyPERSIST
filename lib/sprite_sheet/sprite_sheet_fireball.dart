import 'package:bonfire/bonfire.dart';

class SpriteSheetFireball {
 
  static Future<SpriteAnimation> get idleRight => SpriteAnimation.load(
        "enemies/fireball/fireball_idle_right.png",
        SpriteAnimationData.sequenced(
          amount: 6,
          stepTime: 0.1,
          textureSize: Vector2(16, 16),
        ),
      );

  static Future<SpriteAnimation> get runRight => SpriteAnimation.load(
        "enemies/fireball/fireball_run_right.png",
        SpriteAnimationData.sequenced(
          amount: 6,
          stepTime: 0.1,
          textureSize: Vector2(16, 16),
        ),
      );

  static Future<Sprite> get scoreSprite => Sprite.load('score.png');

  static SimpleDirectionAnimation get simpleDirectionAnimation =>
      SimpleDirectionAnimation(
        idleRight: idleRight,
        runRight: runRight,
      );
}