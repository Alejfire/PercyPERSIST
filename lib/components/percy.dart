import 'package:bonfire/bonfire.dart';
import 'package:flutter/material.dart';
import 'package:persist/main.dart';
import 'package:persist/persist_game.dart';
import 'package:persist/sprite_sheet/sprite_sheet_percy.dart';
import 'package:persist/score_manager.dart';
import 'package:persist/widgets/game_over_screen.dart';
import 'package:persist/widgets/high_score_screen.dart';
import 'package:persist/menu.dart';
import 'package:flame_audio/flame_audio.dart';

bool gameOverHandled = false;
double _accumulatedTime = 0;

class Percy extends SimplePlayer with Lighting, BlockMovementCollision, UseLifeBar {
  static double maxSpeed = tileSize * 4;

  bool lockMove = false;

  Percy(Vector2 position)
      : super(
        position: position,
        animation: SimpleDirectionAnimation(
          idleRight: SpriteSheetPercy.idleRight,
          runRight: SpriteSheetPercy.runRight,
        ),
        speed: maxSpeed,
        size: Vector2.all(tileSize),
      ) {
    setupLighting(
      LightingConfig(
        radius: width / 2,
        blurBorder: width / 2,
        color: Colors.transparent,
      ),
    );

    setupLifeBar(
        borderRadius: BorderRadius.circular(0),
        size: Vector2(tileSize, tileSize / 22),
        offset: Vector2(0, -2),
        showLifeText: false);

    setupMovementByJoystick(
      intensityEnabled: false,
    );
  }

  @override
  Future<void> onLoad() {
    FlameAudio.bgm.initialize();
    FlameAudio.bgm.play('main_theme.mp3'); 
    add(
      RectangleHitbox(
        size: Vector2(
          (size.x / 2),
          (size.y / 2),
        ),
        position: Vector2((tileSize/4), (tileSize/2)),
      ),
    );
    return super.onLoad();
  }

  @override
  Future<void> update(double dt) async {
    if (gameStart) {
    _accumulatedTime += dt;
  }

  if (_accumulatedTime >= 1.0) {
    int secondsToAdd = _accumulatedTime.floor();
    _accumulatedTime -= secondsToAdd;

    addPlayedTime(secondsToAdd);
  }
    if (life <= 0 && !gameOverHandled) {
      gameOverHandled = true;
      gameStart = false;
      saveHighScore(score);
      await incrementAttempts();  
      FlameAudio.bgm.stop();

      Future.delayed(Duration(milliseconds: 500), () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => GameOverScreen(
              currentScore: score,
              onReplay: () {
                Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => PersistGame()),
                );
              },
              onMainMenu: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const MenuScreen()),
                  (route) => false,
                );
              },

            ),
          ),
        );
      });
    }
    super.update(dt);
  }




  @override
  void onJoystickChangeDirectional(JoystickDirectionalEvent event) {
    if (lockMove || isDead) {
      return;
    }
    super.onJoystickChangeDirectional(event);
  }
}




