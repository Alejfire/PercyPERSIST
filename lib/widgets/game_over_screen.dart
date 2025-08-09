import 'package:flutter/material.dart';
import 'package:persist/score_manager.dart';
import 'package:persist/widgets/high_score_screen.dart';
import 'package:persist/persist_game.dart';
import 'package:persist/menu.dart';

class GameOverScreen extends StatelessWidget {
  final double currentScore;
  final VoidCallback onReplay;
  final VoidCallback onMainMenu;

  const GameOverScreen({
    super.key,
    required this.currentScore,
    required this.onReplay,
    required this.onMainMenu,
  });

  @override
  Widget build(BuildContext context) {
    saveHighScore(currentScore);
    final highScore = getHighScore();

    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Title
              Text(
                'GAME OVER',
                style: TextStyle(
                  fontSize: 72,
                  fontWeight: FontWeight.bold,
                  color: const Color.fromARGB(255, 214, 37, 24),
                  letterSpacing: 2,
                  shadows: [
                    Shadow(
                      offset: Offset(3, 3),
                      blurRadius: 6,
                      color: const Color.fromARGB(255, 255, 216, 216).withOpacity(0.2),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 40),

              // Scores
              _buildScoreText(
                  label: 'Score',
                  value: currentScore.toStringAsFixed(1),
                  color: Colors.white),
              const SizedBox(height: 10),
              _buildScoreText(
                  label: 'High Score',
                  value: highScore.toStringAsFixed(1),
                  color: const Color.fromARGB(255, 196, 0, 0)),

              const SizedBox(height: 50),

              // Buttons
              _buildButton(
                text: "PERSIST!",
                bgColor: const Color.fromARGB(255, 0, 0, 0),
                textColor: const Color.fromARGB(255, 255, 17, 0),
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => PersistGame()),
                  );
                },
              ),
              const SizedBox(height: 15),
              _buildButton(
                text: "MAIN MENU",
                bgColor: Colors.white,
                textColor: Colors.black,
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => const MenuScreen()),
                  );
                },
              ),
              const SizedBox(height: 15),
              _buildButton(
                text: "ACCOMPLISHMENTS",
                bgColor: Colors.white,
                textColor: Colors.black,
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const HighScoreScreen()),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildScoreText(
      {required String label, required String value, required Color color}) {
    return Text(
      '$label: $value',
      style: TextStyle(
        fontSize: 28,
        color: color,
        fontWeight: FontWeight.w600,
        shadows: [
          Shadow(
            offset: Offset(2, 2),
            blurRadius: 4,
            color: Colors.black.withOpacity(0.7),
          ),
        ],
      ),
    );
  }

  Widget _buildButton({
    required String text,
    required Color bgColor,
    required Color textColor,
    required VoidCallback onPressed,
  }) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: bgColor,
          foregroundColor: textColor,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(
              color: textColor,
              width: 2,
            ),
          ),
        ),
        onPressed: onPressed,
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
          ),
        ),
      ),
    );
  }
}
