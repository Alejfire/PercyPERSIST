import 'package:bonfire/bonfire.dart';

class SpriteSheetPercy {
 
  static Future<SpriteAnimation> get idleRight => SpriteAnimation.load(
        "player/idle_right.png",
        SpriteAnimationData.sequenced(
          amount: 16,
          stepTime: 0.1,
          textureSize: Vector2(16, 16),
        ),
      );

  static Future<SpriteAnimation> get runRight => SpriteAnimation.load(
        "player/run_right.png",
        SpriteAnimationData.sequenced(
          amount: 4,
          stepTime: 0.1,
          textureSize: Vector2(16, 16),
        ),
      );

  static SimpleDirectionAnimation get simpleDirectionAnimation =>
      SimpleDirectionAnimation(
        idleRight: idleRight,
        runRight: runRight,
      );
}