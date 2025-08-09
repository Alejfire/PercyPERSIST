import 'dart:math';
import 'package:bonfire/bonfire.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:persist/enemies/fireball.dart';
import 'package:persist/components/percy.dart';
import 'package:persist/components/light.dart';
import 'package:persist/main.dart';
import 'package:persist/show_score.dart';
import 'package:flutter/widgets.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:path_provider/path_provider.dart';

double score = 0;
bool gameStart = true;

class PersistGame extends StatefulWidget {
  const PersistGame({super.key});
 
  @override
  _PersistGameState createState() => _PersistGameState();
}

class _PersistGameState extends State<PersistGame> {
  @override
  void initState() {
    //Sounds.playBackgroundSound();
    super.initState();
    score = 0;
    gameOverHandled = false;
    gameStart = true;
  }

  @override
  void dispose() {
    //Sounds.stopBackgroundSound();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    double maxSize = max(size.width, size.height);
    return LayoutBuilder(builder: (context, constraints) {
      return Material(
        color: Colors.transparent,
        child: BonfireWidget(
          // showCollisionArea:true,       // <---------------------- Ver colisiones
          playerControllers: [
            Joystick(
              directional: JoystickDirectional(),
              actions: [
                JoystickAction(
                  actionId: 1,
                  margin: const EdgeInsets.all(65),
                  size: 0,
                )
              ],
            ),
            Keyboard(
              config: KeyboardConfig(
                acceptedKeys: [
                  LogicalKeyboardKey.space,
                  LogicalKeyboardKey.select,
                ],
              ),
            )
          ],
          player: Percy(Vector2(7 * tileSize, 7 * tileSize)),
          cameraConfig: CameraConfig(zoom: maxSize / (tileSize * 20)),
          map: WorldMapByTiled(
            WorldMapReader.fromAsset('assets/images/tiled/map.json'),
            
            objectsBuilder: {
              'light': (properties) => Light(
                properties.position,
                properties.size,
              ),
              'fireball': (properties) => Fireball(
                properties.position,
              ),
            },
          ),
          components: [
              ShowScore(
                position: Vector2(tileSize * 5, tileSize * 5),
              ),
            ],
          lightingColorGame: Colors.black.withOpacity(0.7),
        ),
      );
    });
  }
}

