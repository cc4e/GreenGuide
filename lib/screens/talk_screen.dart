// ignore_for_file: deprecated_member_use

import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:greenguide/screens/home_screen.dart';
import '../services/chat_manager.dart';

class GreenChatScreen extends StatefulWidget {
  const GreenChatScreen({super.key});

  @override
  State<GreenChatScreen> createState() => _GreenChatScreenState();
}

class _GreenChatScreenState extends State<GreenChatScreen> {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final ChatManager chat = ChatManager();

  @override
  void initState() {
    super.initState();
    chat.init();
    chat.addListener(_onChatUpdated);
  }

  void _onChatUpdated() {
    if (mounted) {
      setState(() {});
      _scrollToBottom();
    }
  }

  @override
  void dispose() {
    chat.removeListener(_onChatUpdated);
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _sendMessage() {
    final text = _controller.text.trim();
    if (text.isEmpty || chat.isTyping) return;
    _controller.clear();
    chat.sendMessage(text);
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          elevation: 0,
          backgroundColor: Colors.white,
          leading: const BackButton(color: Color(0xFF1B4332)),
          centerTitle: true,
          title: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    Icon(Icons.smart_toy_outlined, size: 30),
                    SizedBox(width: 6),
                    Text(
                      "Dr. Green AI",
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                const Text(
                  "متصل",
                  style: TextStyle(fontSize: 16, color: Colors.green),
                ),
              ],
            ),
          ),

          actions: [
            IconButton(
              icon: const Icon(Icons.delete_outline, color: Colors.black),
              onPressed: () => chat.clearChat(),
            ),
          ],
        ),
        body: Stack(
          children: [
            const BackgroundBlobs(),

            Column(
              children: [
                Expanded(child: _buildMessages()),
                _buildInputArea(),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMessages() {
    final messages = chat.messages;

    return ListView.builder(
      controller: _scrollController,
      padding: const EdgeInsets.all(16),
      itemCount: messages.length + (chat.isTyping ? 1 : 0),
      itemBuilder: (context, index) {
        if (chat.isTyping && index == messages.length) {
          return _typing();
        }

        final msg = messages[index];
        final isUser = msg['role'] == 'user';

        return Align(
          alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
          child: Container(
            margin: const EdgeInsets.symmetric(vertical: 6),
            padding: const EdgeInsets.all(14),
            constraints: const BoxConstraints(maxWidth: 300),
            decoration: BoxDecoration(
              color: isUser
                  ? const Color.fromARGB(255, 183, 246, 141)
                  : const Color.fromARGB(255, 235, 233, 233).withOpacity(.7),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Text(
              msg['text'] ?? '',
              style: TextStyle(
                color: isUser
                    ? const Color.fromARGB(255, 18, 18, 18)
                    : Colors.black,
                height: 1.5,
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildInputArea() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 16),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(30),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 183, 246, 141).withOpacity(.8),
              borderRadius: BorderRadius.circular(30),
              border: Border.all(color: Colors.white54),
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      hintText: "اكتب سؤالك عن الاستدامة...",
                      border: InputBorder.none,
                    ),
                    onSubmitted: (_) => _sendMessage(),
                  ),
                ),
                IconButton(
                  icon: Icon(
                    Icons.send,
                    color: chat.isTyping
                        ? Colors.grey
                        : const Color(0xFF1B4332),
                  ),
                  onPressed: chat.isTyping ? null : _sendMessage,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _typing() {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Text("Dr.Green يكتب...", style: TextStyle(color: Colors.grey)),
      ),
    );
  }
}
