import 'package:bonfire/bonfire.dart';
import 'package:flame/collisions.dart';
import 'package:flutter/material.dart';
import 'package:persist/sprite_sheet/sprite_sheet_fireball.dart';
import 'package:persist/main.dart';

class Fireball extends SimpleEnemy with BlockMovementCollision {
  final Vector2 initPosition;
  double attack = 4;
  
  Fireball(this.initPosition)
    : super(
      animation:SimpleDirectionAnimation(
          idleRight: SpriteSheetFireball.idleRight,
          runRight: SpriteSheetFireball.runRight),
      position: initPosition,
      size: Vector2.all(16),
      life: 3,
      speed: 60,
    );
@override
Future<void> onLoad() {
  add(RectangleHitbox(
    size: Vector2(16, 16),
    position: Vector2(8, 8),
    ));
    return super.onLoad();
}

@override
void update(double dt) {
  super.update(dt);

  seeAndMoveToPlayer(
    closePlayer: (percy) {
      execAttack();
    },
    radiusVision: 1000000,
    runOnlyVisibleInScreen: false,
  );
}

@override
void execAttack() {
  simpleAttackMelee(
    size: Vector2.all(tileSize * 0.62),
    damage: attack,
    interval: 100,
  );
}



}
