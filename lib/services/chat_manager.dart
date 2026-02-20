import 'package:flutter/material.dart';
import 'chat_storage_service.dart';
import 'local_ai_service.dart';

class ChatManager extends ChangeNotifier {
  static final ChatManager _instance = ChatManager._internal();
  factory ChatManager() => _instance;
  ChatManager._internal();

  List<Map<String, dynamic>> messages = [];
  bool isTyping = false;
  bool initialized = false;

  Future<void> init() async {
    if (initialized) return;

    messages = await ChatStorageService.loadChat();

    if (messages.isEmpty) {
      messages.add({
        'role': 'assistant',
        'text':
            'مرحبًا 🌱\nأنا Dr.Green، مختص بالاستدامة داخل الكلية.\n'
            'اسألني أي شيء يخص البيئة والترشيد.',
      });
    }

    initialized = true;
    notifyListeners();
  }

  Future<void> sendMessage(String text) async {
    if (isTyping) return;

    messages.add({'role': 'user', 'text': text});
    isTyping = true;
    notifyListeners();

    await ChatStorageService.saveChat(messages);

    try {
      final recent = messages.length > 8
          ? messages.sublist(messages.length - 8)
          : messages;

      final context = recent.map<Map<String, String>>((m) {
        return {'role': m['role'].toString(), 'text': m['text'].toString()};
      }).toList();

      final reply = await LocalAIService.askWithContext(context);

      messages.add({'role': 'assistant', 'text': reply});
    } catch (_) {
      messages.add({
        'role': 'assistant',
        'text': 'تعذر الاتصال بالسيرفر المحلي 🌱',
      });
    }

    isTyping = false;
    await ChatStorageService.saveChat(messages);
    notifyListeners();
  }

  Future<void> clearChat() async {
    await ChatStorageService.clearChat();
    messages = [
      {
        'role': 'assistant',
        'text': 'تم مسح المحادثة 🌱\nابدأ بسؤال جديد عن الاستدامة.',
      },
    ];
    notifyListeners();
  }
}
