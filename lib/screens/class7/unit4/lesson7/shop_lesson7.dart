import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class ShopLesson7 extends StatefulWidget {
  const ShopLesson7({super.key});

  @override
  State<ShopLesson7> createState() => _ShopLesson7State();
}

class _ShopLesson7State extends State<ShopLesson7> {
  final FlutterTts _flutterTts = FlutterTts();
  String _activeText = "";

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.4);
    _flutterTts.setPitch(1.1);
  }

  Future<void> _speak(String text) async {
    setState(() {
      _activeText = text;
    });
    await _flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: const Text("Anne at the shop 🛒", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.orangeAccent,
        elevation: 0,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
        child: Column(
          children: [
            _buildSectionHeader("Part 1: What does Anne want?"),
            _buildDialogue(
              text: "Can I have 10 apples, please?",
              isAnne: true,
              color: Colors.blue.shade100,
            ),
            _buildDialogue(
              text: "Red or green?",
              isAnne: false,
              color: Colors.orange.shade100,
            ),
            _buildDialogue(
              text: "Green, please. I don't like red apples.",
              isAnne: true,
              color: Colors.green.shade100,
            ),
            _buildDialogue(
              text: "Here you are.",
              isAnne: false,
              color: Colors.orange.shade100,
            ),
            _buildDialogue(
              text: "Thanks. And I want 5 bananas, please.",
              isAnne: true,
              color: Colors.blue.shade100,
            ),
            _buildDialogue(
              text: "Anything else?",
              isAnne: false,
              color: Colors.orange.shade100,
            ),
            _buildDialogue(
              text: "Yes. Some bread, please.",
              isAnne: true,
              color: Colors.blue.shade100,
            ),
            _buildDialogue(
              text: "5 bananas and some bread. Anything else?",
              isAnne: false,
              color: Colors.orange.shade100,
            ),
            const Divider(height: 50, thickness: 2),
            _buildSectionHeader("Part 2: Buying Eggs"),
            _buildDialogue(
              text: "I don't know.",
              isAnne: true,
              color: Colors.purple.shade50,
            ),
            _buildDialogue(
              text: "Meat, rice, coffee?",
              isAnne: false,
              color: Colors.orange.shade100,
            ),
            _buildDialogue(
              text: "I don't like coffee.",
              isAnne: true,
              color: Colors.purple.shade50,
            ),
            _buildDialogue(
              text: "Eggs? Do you like eggs?",
              isAnne: false,
              color: Colors.orange.shade100,
            ),
            _buildDialogue(
              text: "Yes, I do. 6 brown eggs, please.",
              isAnne: true,
              color: Colors.green.shade100,
            ),
            _buildDialogue(
              text: "Can I have 6 eggs, please?",
              isAnne: true,
              color: Colors.blue.shade100,
            ),
            _buildDialogue(
              text: "Oh!",
              isAnne: true,
              color: Colors.red.shade100,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(10),
      margin: const EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        color: Colors.orangeAccent.withOpacity(0.2),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        title,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.deepOrange),
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget _buildDialogue({required String text, required bool isAnne, required Color color}) {
    bool isActive = _activeText == text;
    return GestureDetector(
      onTap: () => _speak(text),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          mainAxisAlignment: isAnne ? MainAxisAlignment.end : MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (!isAnne) _buildAvatar("👨‍💼"), // صورة الرجل
            const SizedBox(width: 8),
            Flexible(
              child: Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: isActive ? Colors.yellow.shade200 : color,
                  borderRadius: BorderRadius.only(
                    topLeft: const Radius.circular(20),
                    topRight: const Radius.circular(20),
                    bottomLeft: Radius.circular(isAnne ? 20 : 0),
                    bottomRight: Radius.circular(isAnne ? 0 : 20),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 5,
                      offset: const Offset(0, 2),
                    ),
                  ],
                  border: isActive ? Border.all(color: Colors.orange, width: 2) : null,
                ),
                child: Text(
                  text,
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
                    color: Colors.black87,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            if (isAnne) _buildAvatar("👧"), // صورة البنت (آن)
          ],
        ),
      ),
    );
  }

  Widget _buildAvatar(String emoji) {
    return Container(
      width: 45,
      height: 45,
      alignment: Alignment.center,
      decoration: const BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
      ),
      child: Text(emoji, style: const TextStyle(fontSize: 25)),
    );
  }

  @override
  void dispose() {
    _flutterTts.stop();
    super.dispose();
  }
}