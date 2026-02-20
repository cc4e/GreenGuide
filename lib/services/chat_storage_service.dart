import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class ChatStorageService {
  static const String _chatKey = 'green_chat_messages';

  /// حفظ المحادثة (dynamic لأننا نخزن JSON)
  static Future<void> saveChat(List<Map<String, dynamic>> messages) async {
    final prefs = await SharedPreferences.getInstance();

    final encoded = jsonEncode(messages);
    await prefs.setString(_chatKey, encoded);
  }

  /// تحميل المحادثة
  static Future<List<Map<String, dynamic>>> loadChat() async {
    final prefs = await SharedPreferences.getInstance();

    final data = prefs.getString(_chatKey);
    if (data == null) return [];

    final decoded = jsonDecode(data) as List;

    return decoded
        .map<Map<String, dynamic>>((e) => Map<String, dynamic>.from(e))
        .toList();
  }

  /// مسح المحادثة
  static Future<void> clearChat() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_chatKey);
  }
}
