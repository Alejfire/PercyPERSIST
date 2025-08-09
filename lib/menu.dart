import 'package:bonfire/bonfire.dart';
import 'package:persist/main.dart';
import 'package:persist/widgets/button.dart';
import 'package:flutter/material.dart';
import 'package:persist/persist_game.dart';

class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  @override
  void initState() {
    //Sounds.stopBackgroundSound();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 0, 0, 0),
      body: Stack(
        children: [
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Percy...',
                  style: TextStyle(
                    color: Color.fromARGB(255, 221, 221, 221),
                    fontSize: 40,
                  ),
                ),
                const SizedBox(height: 7),
                SizedBox(
                  width: 280,
                  child: StartButton(
                    text: 'PERSIST!',
                    onPressed: () {
                      Navigator.of(context).pushNamedAndRemoveUntil(
                        '/game',
                        (_) => false,
                      );
                    }
                  )
                )
              ]
            )
          )
        ]
      )
    );
  }
}
