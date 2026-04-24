import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class AfterLesson5 extends StatefulWidget {
  const AfterLesson5({super.key});

  @override
  State<AfterLesson5> createState() => _AfterLesson5State();
}

class _AfterLesson5State extends State<AfterLesson5> {
  final FlutterTts _flutterTts = FlutterTts();

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() async {
    await _flutterTts.setLanguage("en-US");
    await _flutterTts.setSpeechRate(0.5);
  }

  Future<void> _speak(String text) async {
    await _flutterTts.stop();
    await _flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDEEF4),
      appBar: AppBar(
        title: const Text("After School"),
        backgroundColor: Colors.pinkAccent,
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 25),
            _buildSectionTitle("After School Activities"),
            const SizedBox(height: 10),
            _buildActivitiesGrid(), // الآن يعرض 3 مربعات في الصف
            const SizedBox(height: 20),
            _buildSpeechBubble("I watch TV every day."),
            _buildSpeechBubble("I visit friends every Friday."),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      textAlign: TextAlign.center,
      style: const TextStyle(
        fontSize: 24, 
        fontWeight: FontWeight.bold, 
        color: Colors.purple,
      ),
    );
  }

  Widget _buildActivitiesGrid() {
    final List<Map<String, String>> activities = [
      {"text": "read books", "emoji": "📚"},
      {"text": "watch TV", "emoji": "📺"},
      {"text": "play football", "emoji": "⚽"},
      {"text": "visit friends", "emoji": "🤝"},
      {"text": "help my mother", "emoji": "👩‍🍳"},
      {"text": "do my homework", "emoji": "📝"},
      {"text": "listen to cassettes", "emoji": "📻"},
      {"text": "go to the park", "emoji": "🌳"},
      {"text": "go shopping", "emoji": "🛍️"},
      {"text": "go swimming", "emoji": "🏊"},
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.all(12),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3, // تم التغيير إلى 3 مربعات في الصف
        childAspectRatio: 0.85, // تعديل النسبة لتناسب العرض الأصغر
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemCount: activities.length,
      itemBuilder: (context, index) {
        return InkWell(
          onTap: () => _speak("I ${activities[index]['text']!} every day"),
          borderRadius: BorderRadius.circular(12),
          child: Card(
            elevation: 3,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(activities[index]['emoji']!, style: const TextStyle(fontSize: 30)),
                const SizedBox(height: 6),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: Text(
                    activities[index]['text']!,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 12, 
                      fontWeight: FontWeight.bold,
                      color: Colors.pinkAccent,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // ودجت لإنشاء فقاعة الكلام كما في الصورة
  Widget _buildSpeechBubble(String text) {
    return GestureDetector(
      onTap: () => _speak(text),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 30, vertical: 8),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: Colors.grey.shade300, width: 2),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 5,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.volume_up, color: Colors.blueAccent, size: 20),
            const SizedBox(width: 10),
            Flexible(
              child: Text(
                text,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w500,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _flutterTts.stop();
    super.dispose();
  }
}