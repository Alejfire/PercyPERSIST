import 'package:bonfire/bonfire.dart';
import 'package:persist/main.dart';
import 'package:persist/widgets/button.dart';
import 'package:flutter/material.dart';
import 'package:persist/persist_game.dart';
import 'package:persist/sprite_sheet/sprite_sheet_fireball.dart';

class ShowScore extends GameDecoration {
  late TextPaint _textPaint;
  final String base =
    'Score: {score}';
  String text = '';
  ShowScore({required Vector2 position})
      : super.withSprite(
          sprite: SpriteSheetFireball.scoreSprite,
          position: position,
          size: Vector2.all(16),
      ) {
    _textPaint = TextPaint(
        style: TextStyle(
          fontSize: size.x,
          color: Colors.white,
        ),
      );
    }
  @override
  void render(Canvas canvas) {
    _textPaint.render(canvas, text, Vector2(0, size.y));
    super.render(canvas);
  }

  @override
  void update(double dt) {
    text = base.replaceAll('{score}', score.toString());
    if (gameStart)
    {
      score = score + 1/2;
    }
    super.update(dt);
  }
}
