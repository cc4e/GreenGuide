import 'package:shared_preferences/shared_preferences.dart';

class GameScoreService {
  static const String _highScoreKey = 'green_game_high_score';

  /// جلب أعلى نقاط
  static Future<int> getHighScore() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_highScoreKey) ?? 0;
  }

  /// تحديث أعلى نقاط إذا كانت النتيجة الجديدة أعلى
  static Future<void> updateHighScore(int newScore) async {
    final prefs = await SharedPreferences.getInstance();
    final currentHigh = prefs.getInt(_highScoreKey) ?? 0;

    if (newScore > currentHigh) {
      await prefs.setInt(_highScoreKey, newScore);
    }
  }
}
