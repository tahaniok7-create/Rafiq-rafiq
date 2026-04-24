import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

// ✅ يجب أن يكون الاسم هكذا تماماً ليتعرف عليه ملف القائمة
class PossessionVocabularyScreen extends StatefulWidget {
  const PossessionVocabularyScreen({super.key});

  @override
  State<PossessionVocabularyScreen> createState() => _PossessionVocabularyScreenState();
}

class _PossessionVocabularyScreenState extends State<PossessionVocabularyScreen> {
  final FlutterTts _tts = FlutterTts();

  final List<Map<String, String>> vocabularyList = [
    {"en": "Bicycle", "ar": "دراجة", "icon": "🚲"},
    {"en": "Radio", "ar": "راديو", "icon": "📻"},
    {"en": "Boat", "ar": "قارب", "icon": "🚤"},
    {"en": "Camera", "ar": "كاميرا", "icon": "📷"},
    {"en": "Cake", "ar": "كعكة", "icon": "🍰"},
    {"en": "Table", "ar": "طاولة", "icon": "🏓"},
    {"en": "Car", "ar": "سيارة", "icon": "🚗"},
    {"en": "Bus", "ar": "حافلة", "icon": "🚌"},
    {"en": "Plane", "ar": "طائرة", "icon": "✈️"},
    {"en": "Bag", "ar": "حقيبة", "icon": "🎒"},
    {"en": "Book", "ar": "كتاب", "icon": "📖"},
    {"en": "Pen", "ar": "قلم", "icon": "🖊️"},
    {"en": "Chair", "ar": "كرسي", "icon": "🪑"},
    {"en": "Phone", "ar": "هاتف", "icon": "📞"},
    {"en": "Watch", "ar": "ساعة", "icon": "⌚"},
  ];

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() async {
    await _tts.setLanguage("en-US");
    await _tts.setSpeechRate(0.4);
  }

  void _speak(String text) async {
    await _tts.stop();
    await _tts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Unit 2: Vocabulary", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.orangeAccent,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(15),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          childAspectRatio: 0.85,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),
        itemCount: vocabularyList.length,
        itemBuilder: (context, index) {
          final word = vocabularyList[index];
          return InkWell(
            onTap: () => _speak(word['en']!),
            child: Card(
              elevation: 2,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(word['icon']!, style: const TextStyle(fontSize: 30)),
                  Text(word['en']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                  Text(word['ar']!, style: const TextStyle(fontSize: 10, color: Colors.grey)),
                  const Icon(Icons.volume_up, size: 12, color: Colors.orange),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}