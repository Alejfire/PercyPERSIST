import 'package:bonfire/bonfire.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:persist/persist_game.dart';
import 'package:persist/menu.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:path_provider/path_provider.dart';

double tileSize = 32.0;
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  if (!kIsWeb) {
    await Flame.device.fullScreen();
    await Flame.device.setPortrait();
  }
  await Hive.initFlutter();
  await Hive.openBox<double>('highscores');
  await Hive.openBox<String>('highscore_times');
  await Hive.openBox<int>('game_stats'); 

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Persist!',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
        fontFamily: 'impact',
      ),
      routes: {
        '/': (_) => const MenuScreen(),
        '/game': (context) => PersistGame(),
      }
      
    );
  }
}