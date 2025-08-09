import 'package:hive/hive.dart';

Future<void> saveHighScore(double score) async {
  final box = Hive.box<double>('highscores');
  final timeBox = Hive.box<String>('highscore_times');

  double currentHigh = box.get('highscore', defaultValue: 0.0) ?? 0.0;
  if (score > currentHigh) {
    await box.put('highscore', score);
    await timeBox.put('highscore_time', DateTime.now().toIso8601String());
  }
}

double getHighScore() {
  final box = Hive.box<double>('highscores');
  return box.get('highscore', defaultValue: 0.0) ?? 0.0;
}

String? getHighScoreTime() {
  final timeBox = Hive.box<String>('highscore_times');
  return timeBox.get('highscore_time');
}

Future<void> incrementAttempts() async {
  final statsBox = Hive.box<int>('game_stats');
  int currentAttempts = statsBox.get('attempts', defaultValue: 0) ?? 0;
  await statsBox.put('attempts', currentAttempts + 1);
}

int getAttempts() {
  final statsBox = Hive.box<int>('game_stats');
  return statsBox.get('attempts', defaultValue: 0) ?? 0;
}

Future<void> addPlayedTime(int seconds) async {
  final statsBox = Hive.box<int>('game_stats');
  int currentTime = statsBox.get('total_time_played', defaultValue: 0) ?? 0;
  await statsBox.put('total_time_played', currentTime + seconds);
}

int getTotalPlayedTime() {
  final statsBox = Hive.box<int>('game_stats');
  return statsBox.get('total_time_played', defaultValue: 0) ?? 0;
}
