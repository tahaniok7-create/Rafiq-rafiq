import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class SalwaLesson7 extends StatefulWidget {
  const SalwaLesson7({super.key});

  @override
  State<SalwaLesson7> createState() => _SalwaLesson7State();
}

class _SalwaLesson7State extends State<SalwaLesson7> {
  final FlutterTts _flutterTts = FlutterTts();

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setPitch(1.0);
    _flutterTts.setSpeechRate(0.5);
  }

  Future<void> _speak(String text) async {
    await _flutterTts.stop();
    await _flutterTts.speak(text);
  }

  @override
  void dispose() {
    _flutterTts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: true,
      onPopInvoked: (didPop) => _flutterTts.stop(),
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: const Text("Fatma and Salwa", style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold)),
          backgroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              // عنوان القصة مع إيموجي
              const Text(
                "🏠 Fatma and Salwa 📚",
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Colors.indigo),
              ),
              const SizedBox(height: 20),

              // المشهد الأول: الوصف
              _buildDescriptionBox("Fatma is at her friend's house. They are doing their homework. ✍️"),

              const SizedBox(height: 20),

              // شبكة القصة المصورة بالإيموجي
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                mainAxisSpacing: 15,
                crossAxisSpacing: 15,
                childAspectRatio: 0.85,
                children: [
                  _buildEmojiPanel("Fatma! 👧", "🙋‍♀️", Colors.orange.shade50),
                  _buildEmojiPanel("I can see a man in your house. 🕵️‍♂️", "🏠🔍", Colors.blue.shade50),
                  _buildEmojiPanel("Who is it? 🤔", "❓", Colors.purple.shade50),
                  _buildEmojiPanel("What's he doing? 🧐", "⚡", Colors.green.shade50),
                ],
              ),

              const SizedBox(height: 20),

              // مشهد طويل ختامي
              _buildLargeEmojiPanel(
                "He's taking some money. Look! 💸",
                "💰🏃‍♂️",
                Colors.red.shade50,
              ),

              const SizedBox(height: 20),

              _buildDescriptionBox("Oh, that's my father. Hi, Dad! 👋👨"),
              
              const SizedBox(height: 10),
              
              _buildSpeechBubble("Hello, Fatma. Hello, Salwa. 😊", isLeft: false),
            ],
          ),
        ),
      ),
    );
  }

  // مستطيل الوصف السردي
  Widget _buildDescriptionBox(String text) {
    return GestureDetector(
      onTap: () => _speak(text),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.amber.shade100,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.black, width: 2),
        ),
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87),
        ),
      ),
    );
  }

  // الفقاعة الكلامية
  Widget _buildSpeechBubble(String text, {bool isLeft = true}) {
    return GestureDetector(
      onTap: () => _speak(text),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(20),
            topRight: const Radius.circular(20),
            bottomLeft: isLeft ? Radius.zero : const Radius.circular(20),
            bottomRight: isLeft ? const Radius.circular(20) : Radius.zero,
          ),
          border: Border.all(color: Colors.black, width: 2),
          boxShadow: const [BoxShadow(color: Colors.black26, offset: Offset(3, 3))],
        ),
        child: Text(
          text,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w900),
        ),
      ),
    );
  }

  // لوحة القصة باستخدام الإيموجي
  Widget _buildEmojiPanel(String dialogue, String emoji, Color bgColor) {
    return Container(
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.black, width: 2.5),
      ),
      child: Stack(
        children: [
          Center(
            child: Text(
              emoji,
              style: const TextStyle(fontSize: 60),
            ),
          ),
          Positioned(
            bottom: 8,
            left: 5,
            right: 5,
            child: _buildSpeechBubble(dialogue),
          ),
        ],
      ),
    );
  }

  // لوحة كبيرة ختامية
  Widget _buildLargeEmojiPanel(String dialogue, String emoji, Color bgColor) {
    return Container(
      width: double.infinity,
      height: 180,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.black, width: 2.5),
      ),
      child: Stack(
        children: [
          Center(
            child: Text(
              emoji,
              style: const TextStyle(fontSize: 80),
            ),
          ),
          Positioned(
            top: 10,
            right: 10,
            child: _buildSpeechBubble(dialogue, isLeft: false),
          ),
        ],
      ),
    );
  }
}