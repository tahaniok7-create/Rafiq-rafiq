import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class SchoolLesson6 extends StatefulWidget {
  const SchoolLesson6({super.key});

  @override
  State<SchoolLesson6> createState() => _SchoolLesson6State();
}

class _SchoolLesson6State extends State<SchoolLesson6> {
  final FlutterTts _flutterTts = FlutterTts();
  String? _currentlySpoken;

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.4);
    _flutterTts.setCompletionHandler(() {
      setState(() => _currentlySpoken = null);
    });
  }

  Future<void> _speak(String text) async {
    await _flutterTts.stop();
    setState(() => _currentlySpoken = text);
    await _flutterTts.speak(text);
  }

  @override
  void dispose() {
    // إيقاف النطق فوراً عند مغادرة الصفحة
    _flutterTts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 212, 239, 245),
      appBar: AppBar(
        title: const Text("All on my way to school", style: TextStyle(color: Colors.black)),
        backgroundColor: const Color.fromARGB(255, 121, 155, 236),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
        actions: [
          IconButton(
            icon: const Icon(Icons.stop_circle_outlined),
            onPressed: () => _flutterTts.stop(),
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // القسم الأول: المشي للمدرسة (نص يسار - صورة يمين)
            _buildLessonSection(
              text: "I went to school one morning\nand I walked like this,\nwalked like this,\nwalked like this.\nI went to school one morning\nand I walked like this,\nall on my way to school.",
              emoji: "🚶‍♂️🏫",
              isImageRight: true,
              color: Colors.blue.shade50,
            ),

            const SizedBox(height: 30),

            // القسم الثاني: التحدث مع الصديق (صورة يسار - نص يمين)
            _buildLessonSection(
              text: "I saw my friend one morning\nand I talked like this . . .",
              emoji: "👦💬👦",
              isImageRight: false,
              color: Colors.green.shade50,
            ),

            const SizedBox(height: 30),

            // القسم الثالث: الركض للحافلة (نص يسار - صورة يمين)
            _buildLessonSection(
              text: "I heard the school bus coming\nand I ran like this . . .",
              emoji: "🚌🏃‍♂️💨",
              isImageRight: true,
              color: Colors.orange.shade50,
            ),
            
            const SizedBox(height: 40),
            const Text("Page 59", style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }

  Widget _buildLessonSection({
    required String text,
    required String emoji,
    required bool isImageRight,
    required Color color,
  }) {
    bool isSpeaking = _currentlySpoken == text;

    Widget textContent = Expanded(
      flex: 3,
      child: GestureDetector(
        onTap: () => _speak(text),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: isSpeaking ? color : Colors.transparent,
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: isSpeaking ? Colors.blue : Colors.transparent),
          ),
          child: Text(
            text,
            style: TextStyle(
              fontSize: 18,
              height: 1.6,
              fontWeight: isSpeaking ? FontWeight.bold : FontWeight.w500,
              color: isSpeaking ? Colors.blue.shade900 : Colors.black87,
            ),
          ),
        ),
      ),
    );

    Widget emojiContent = Expanded(
      flex: 2,
      child: Center(
        child: Text(
          emoji,
          style: const TextStyle(fontSize: 60),
        ),
      ),
    );

    return Row(
      children: isImageRight 
          ? [textContent, emojiContent] 
          : [emojiContent, textContent],
    );
  }
}