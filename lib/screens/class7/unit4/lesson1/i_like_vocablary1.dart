import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class ILikeVocabulary1 extends StatefulWidget {
  const ILikeVocabulary1({super.key});

  @override
  State<ILikeVocabulary1> createState() => _ILikeVocabulary1State();
}

class _ILikeVocabulary1State extends State<ILikeVocabulary1> {
  final FlutterTts _flutterTts = FlutterTts();
  String? _currentlySpeaking;

  // قائمة الكلمات الـ 60 (10 من كل نوع)
  final Map<String, List<Map<String, String>>> vocabularyData = {
    "🍎 Fruits": [
      {"en": "Apple", "emoji": "🍎"}, {"en": "Banana", "emoji": "🍌"},
      {"en": "Orange", "emoji": "🍊"}, {"en": "Strawberry", "emoji": "🍓"},
      {"en": "Grapes", "emoji": "🍇"}, {"en": "Watermelon", "emoji": "🍉"},
      {"en": "Pineapple", "emoji": "🍍"}, {"en": "Mango", "emoji": "🥭"},
      {"en": "Pear", "emoji": "🍐"}, {"en": "Cherry", "emoji": "🍒"},
    ],
    "🥦 Vegetables": [
      {"en": "Carrot", "emoji": "🥕"}, {"en": "Tomato", "emoji": "🍅"},
      {"en": "Potato", "emoji": "🥔"}, {"en": "Corn", "emoji": "🌽"},
      {"en": "Broccoli", "emoji": "🥦"}, {"en": "Cucumber", "emoji": "🥒"},
      {"en": "Onion", "emoji": "🧅"}, {"en": "Garlic", "emoji": "🧄"},
      {"en": "Pepper", "emoji": "🫑"}, {"en": "Eggplant", "emoji": "🍆"},
    ],
    "🍰 Sweets": [
      {"en": "Cake", "emoji": "🍰"}, {"en": "Cookie", "emoji": "🍪"},
      {"en": "Chocolate", "emoji": "🍫"}, {"en": "Ice Cream", "emoji": "🍦"},
      {"en": "Donut", "emoji": "🍩"}, {"en": "Candy", "emoji": "🍬"},
      {"en": "Cupcake", "emoji": "🧁"}, {"en": "Honey", "emoji": "🍯"},
      {"en": "Pudding", "emoji": "🍮"}, {"en": "Lollipop", "emoji": "🍭"},
    ],
    "🍔 Food": [
      {"en": "Pizza", "emoji": "🍕"}, {"en": "Burger", "emoji": "🍔"},
      {"en": "Rice", "emoji": "🍚"}, {"en": "Bread", "emoji": "🍞"},
      {"en": "Egg", "emoji": "🍳"}, {"en": "Cheese", "emoji": "🧀"},
      {"en": "Chicken", "emoji": "🍗"}, {"en": "Meat", "emoji": "🥩"},
      {"en": "Fish", "emoji": "🐟"}, {"en": "Pasta", "emoji": "🍝"},
    ],
    "🥤 Drinks": [
      {"en": "Water", "emoji": "💧"}, {"en": "Milk", "emoji": "🥛"},
      {"en": "Juice", "emoji": "🧃"}, {"en": "Tea", "emoji": "☕"},
      {"en": "Coffee", "emoji": "☕"}, {"en": "Soda", "emoji": "🥤"},
      {"en": "Lemonade", "emoji": "🍋"}, {"en": "Milkshake", "emoji": "🥤"},
      {"en": "Smoothie", "emoji": "🍹"}, {"en": "Hot Chocolate", "emoji": "☕"},
    ],
    "🥜 Nuts": [
      {"en": "Almond", "emoji": "🌰"}, {"en": "Walnut", "emoji": "🥥"},
      {"en": "Peanut", "emoji": "🥜"}, {"en": "Hazelnut", "emoji": "🌰"},
      {"en": "Pistachio", "emoji": "🎋"}, {"en": "Cashew", "emoji": "🥜"},
      {"en": "Chestnut", "emoji": "🌰"}, {"en": "Coconut", "emoji": "🥥"},
      {"en": "Pecan", "emoji": "🍪"}, {"en": "Seed", "emoji": "🌻"},
    ],
  };

  @override
  void initState() {
    super.initState();
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.45);
  }

  Future<void> _speak(String text) async {
    setState(() => _currentlySpeaking = text);
    await _flutterTts.speak(text);
    setState(() => _currentlySpeaking = null);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Vocabulary Lab 📚"),
        backgroundColor: Colors.orangeAccent,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: vocabularyData.entries.map((entry) => _buildSection(entry.key, entry.value)).toList(),
      ),
    );
  }

  Widget _buildSection(String title, List<Map<String, String>> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 15),
          child: Text(title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.deepOrange)),
        ),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3, // تم التعديل ليكون 3 مربعات في الصف كما طلبت
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 1.5 ,
          ),
          itemCount: items.length,
          itemBuilder: (context, index) {
            final item = items[index];
            bool isSpeaking = _currentlySpeaking == item['en'];
            return GestureDetector(
              onTap: () => _speak(item['en']!),
              child: Container(
                decoration: BoxDecoration(
                  color: isSpeaking ? Colors.orange.withOpacity(0.1) : Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: isSpeaking ? Colors.orange : Colors.grey.shade300, width: 2),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(item['emoji']!, style: const TextStyle(fontSize: 30)),
                    const SizedBox(height: 5),
                    FittedBox(child: Text(item['en']!, style: const TextStyle(fontWeight: FontWeight.bold))),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  @override
  void dispose() {
    _flutterTts.stop();
    super.dispose();
  }
}