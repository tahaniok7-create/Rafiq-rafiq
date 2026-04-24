import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class AtHomeVocabulary1 extends StatefulWidget {
  const AtHomeVocabulary1({super.key});

  @override
  State<AtHomeVocabulary1> createState() => _AtHomeVocabulary1State();
}

class _AtHomeVocabulary1State extends State<AtHomeVocabulary1> {
  final FlutterTts _flutterTts = FlutterTts();

  final List<Map<String, String>> _vocabList = [
    {"en": "Reading", "ar": "يقرأ", "emoji": "📖"},
    {"en": "Writing", "ar": "يكتب", "emoji": "✍️"},
    {"en": "Eating", "ar": "يأكل", "emoji": "🍴"},
    {"en": "Drinking", "ar": "يشرب", "emoji": "🥤"},
    {"en": "Sleeping", "ar": "ينام", "emoji": "😴"},
    {"en": "Playing", "ar": "يلعب", "emoji": "⚽"},
    {"en": "Watching", "ar": "يشاهد", "emoji": "📺"},
    {"en": "Listening", "ar": "يستمع", "emoji": "🎧"},
    {"en": "Talking", "ar": "يتحدث", "emoji": "🗣️"},
    {"en": "Walking", "ar": "يمشي", "emoji": "🚶"},
    {"en": "Running", "ar": "يجري", "emoji": "🏃"},
    {"en": "Cooking", "ar": "يطبخ", "emoji": "🍳"},
    {"en": "Cleaning", "ar": "ينظف", "emoji": "🧹"},
    {"en": "Studying", "ar": "يدرس", "emoji": "📚"},
    {"en": "Drawing", "ar": "يرسم", "emoji": "🎨"},
    {"en": "Singing", "ar": "يغني", "emoji": "🎤"},
    {"en": "Dancing", "ar": "يرقص", "emoji": "💃"},
    {"en": "Swimming", "ar": "يسبح", "emoji": "🏊"},
    {"en": "Jumping", "ar": "يقفز", "emoji": "🦘"},
    {"en": "Climbing", "ar": "يتسلق", "emoji": "🧗"},
    {"en": "Sitting", "ar": "يجلس", "emoji": "🪑"},
    {"en": "Standing", "ar": "يقف", "emoji": "🧍"},
    {"en": "Buying", "ar": "يشتري", "emoji": "🛒"},
    {"en": "Selling", "ar": "يبيع", "emoji": "💰"},
    {"en": "Helping", "ar": "يساعد", "emoji": "🤝"},
    {"en": "Working", "ar": "يعمل", "emoji": "💼"},
    {"en": "Thinking", "ar": "يفكر", "emoji": "🤔"},
    {"en": "Smiling", "ar": "يبتسم", "emoji": "😊"},
    {"en": "Laughing", "ar": "يضحك", "emoji": "😂"},
    {"en": "Crying", "ar": "يبكي", "emoji": "😢"},
    {"en": "Washing", "ar": "يغسل", "emoji": "🧼"},
    {"en": "Driving", "ar": "يقود", "emoji": "🚗"},
    {"en": "Flying", "ar": "يطير", "emoji": "✈️"},
    {"en": "Painting", "ar": "يلون", "emoji": "🖌️"},
    {"en": "Opening", "ar": "يفتح", "emoji": "🔓"},
    {"en": "Closing", "ar": "يغلق", "emoji": "🔒"},
    {"en": "Giving", "ar": "يعطي", "emoji": "🎁"},
    {"en": "Taking", "ar": "يأخذ", "emoji": "🤲"},
    {"en": "Waiting", "ar": "ينتظر", "emoji": "⏳"},
    {"en": "Looking", "ar": "ينظر", "emoji": "👀"},
  ];

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.5);
  }

  Future<void> _speak(String text) async {
    await _flutterTts.stop();
    await _flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),
      appBar: AppBar(
        title: const Text("Vocabulary Lab", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFFF9CA24), // لون أصفر مميز للمفردات
        foregroundColor: Colors.white,
        centerTitle: true,
        elevation: 0,
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(15),
            color: const Color(0xFFF9CA24).withOpacity(0.1),
            child: const Row(
              children: [
                Icon(Icons.info_outline, color: Color(0xFFF9CA24)),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    "Click on any card to hear the pronunciation!",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(15),
              physics: const BouncingScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                childAspectRatio: 1.5,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
              ),
              itemCount: _vocabList.length,
              itemBuilder: (context, index) {
                final item = _vocabList[index];
                return _buildVocabCard(item);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVocabCard(Map<String, String> item) {
    return InkWell(
      onTap: () => _speak(item['en']!),
      borderRadius: BorderRadius.circular(20),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.03),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(item['emoji']!, style: const TextStyle(fontSize: 28)),
            const SizedBox(height: 5),
            Text(
              item['en']!,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w900,
                color: Color(0xFF2D3436),
              ),
            ),
            Text(
              item['ar']!,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey.shade400, // ترجمة باهتة
                fontWeight: FontWeight.bold,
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