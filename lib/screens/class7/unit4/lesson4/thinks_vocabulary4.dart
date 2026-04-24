import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class ThinksVocabulary4 extends StatefulWidget {
  const ThinksVocabulary4({super.key});

  @override
  State<ThinksVocabulary4> createState() => _ThinksVocabulary4State();
}

class _ThinksVocabulary4State extends State<ThinksVocabulary4> {
  final FlutterTts _flutterTts = FlutterTts();
  // متغير لحفظ الكلمة المختارة حالياً لتغيير لونها
  String _selectedWord = "";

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
    await _flutterTts.speak(text);
  }

  final Map<String, List<Map<String, String>>> _vocabularyData = {
    "Drinks (مشروبات)": [
      {"en": "Water", "ar": "ماء", "emoji": "💧"},
      {"en": "Milk", "ar": "حليب", "emoji": "🥛"},
      {"en": "Coffee", "ar": "قهوة", "emoji": "☕"},
      {"en": "Tea", "ar": "شاي", "emoji": "🍵"},
      {"en": "Juice", "ar": "عصير", "emoji": "🧃"},
      {"en": "Soda", "ar": "صودا", "emoji": "🥤"},
      {"en": "Lemonade", "ar": "ليموناضة", "emoji": "🍋"},
      {"en": "Smoothie", "ar": "مخفوق", "emoji": "🍹"},
      {"en": "Cocoa", "ar": "كاكاو", "emoji": "🍫"},
      {"en": "Soup", "ar": "حساء", "emoji": "🥣"},
    ],
    "Meat (لحوم)": [
      {"en": "Chicken", "ar": "دجاج", "emoji": "🍗"},
      {"en": "Beef", "ar": "لحم بقر", "emoji": "🥩"},
      {"en": "Fish", "ar": "سمك", "emoji": "🐟"},
      {"en": "Lamb", "ar": "لحم ضأن", "emoji": "🐑"},
      {"en": "Turkey", "ar": "ديك رومي", "emoji": "🦃"},
      {"en": "Shrimp", "ar": "جمبري", "emoji": "🍤"},
      {"en": "Steak", "ar": "شريحة لحم", "emoji": "🍖"},
      {"en": "Salami", "ar": "سلامي", "emoji": "🍕"},
      {"en": "Crab", "ar": "سلطعون", "emoji": "🦀"},
      {"en": "Duck", "ar": "بط", "emoji": "🦆"},
    ],
    "General (متنوعة)": [
      {"en": "Bread", "ar": "خبز", "emoji": "🍞"},
      {"en": "Cheese", "ar": "جبن", "emoji": "🧀"},
      {"en": "Rice", "ar": "أرز", "emoji": "🍚"},
      {"en": "Eggs", "ar": "بيض", "emoji": "🥚"},
      {"en": "Apples", "ar": "تفاح", "emoji": "🍎"},
      {"en": "Dates", "ar": "بلح", "emoji": "🌴"},
      {"en": "Bananas", "ar": "موز", "emoji": "🍌"},
      {"en": "Oranges", "ar": "برتقال", "emoji": "🍊"},
      {"en": "Honey", "ar": "عسل", "emoji": "🍯"},
      {"en": "Butter", "ar": "زبدة", "emoji": "🧈"},
    ],
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F4F8),
      appBar: AppBar(
        title: const Text("Vocabulary Lab 4",
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: Colors.orangeAccent,
        elevation: 0,
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(15),
        itemCount: _vocabularyData.length,
        itemBuilder: (context, index) {
          String category = _vocabularyData.keys.elementAt(index);
          List<Map<String, String>> items = _vocabularyData[category]!;
          return _buildCategorySection(category, items);
        },
      ),
    );
  }

  Widget _buildCategorySection(String title, List<Map<String, String>> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 5),
          child: Text(
            title,
            style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.blueGrey),
          ),
        ),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 0.85,
          ),
          itemCount: items.length,
          itemBuilder: (context, index) {
            return _buildVocabCard(items[index]);
          },
        ),
      ],
    );
  }

  Widget _buildVocabCard(Map<String, String> item) {
    // التحقق مما إذا كانت هذه الكلمة هي المختارة حالياً
    bool isSelected = _selectedWord == item['en'];

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedWord = item['en']!; // تحديث الكلمة المختارة
        });
        _speak(item['en']!);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        decoration: BoxDecoration(
          // يتغير اللون إلى اللون البرتقالي الخفيف عند الضغط
          color: isSelected ? Colors.orangeAccent.withOpacity(0.2) : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? Colors.orangeAccent : Colors.transparent,
            width: 2,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(item['emoji']!, style: const TextStyle(fontSize: 35)),
            const SizedBox(height: 8),
            Text(
              item['en']!,
              style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                  color: isSelected ? Colors.orange.shade900 : Colors.black87),
              textAlign: TextAlign.center,
            ),
            Text(
              item['ar']!,
              style: const TextStyle(fontSize: 12, color: Colors.grey),
              textAlign: TextAlign.center,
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