import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class ColoursVocabularyScreen extends StatefulWidget {
  const ColoursVocabularyScreen({super.key});

  @override
  State<ColoursVocabularyScreen> createState() => _ColoursVocabularyScreenState();
}

class _ColoursVocabularyScreenState extends State<ColoursVocabularyScreen> {
  final FlutterTts _tts = FlutterTts();

  final List<Map<String, dynamic>> _colours = [
    {"name": "Red", "color": Colors.red, "example": "Apple", "icon": "🍎"},
    {"name": "Blue", "color": Colors.blue, "example": "Sky", "icon": "☁️"},
    {"name": "Green", "color": Colors.green, "example": "Leaf", "icon": "🍃"},
    {"name": "Yellow", "color": Colors.yellow, "example": "Sun", "icon": "☀️"},
    {"name": "Orange", "color": Colors.orange, "example": "Orange", "icon": "🍊"},
    {"name": "Purple", "color": Colors.purple, "example": "Grapes", "icon": "🍇"},
    {"name": "Pink", "color": Colors.pink, "example": "Flower", "icon": "🌸"},
    {"name": "Brown", "color": Colors.brown, "example": "Bear", "icon": "🐻"},
    {"name": "Black", "color": Colors.black, "example": "Cat", "icon": "🐈"},
    {"name": "White", "color": Colors.white, "example": "Milk", "icon": "🥛"},
    {"name": "Gray", "color": Colors.grey, "example": "Elephant", "icon": "🐘"},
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
        title: const Text("Colours Vocabulary", style: TextStyle(color: Colors.black, fontSize: 18)),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: Column(
        children: [
          // إرشادات النطق
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: InkWell(
              onTap: () => _speak("Look and say the colours"),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.volume_up, size: 18, color: Colors.blue),
                  SizedBox(width: 8),
                  Text("Look and Say", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          ),
          
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(12),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3, // تم التعديل لـ 3 مربعات في السطر
                childAspectRatio: 1.2, // تقليل الارتفاع ليصبح المربع أصغر وأكثر تناسقاً
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
              itemCount: _colours.length,
              itemBuilder: (context, index) => _buildCompactCard(_colours[index]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCompactCard(Map<String, dynamic> item) {
    bool isWhite = item['name'] == "White";
    
    return GestureDetector(
      onTap: () => _speak(item['name']),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.grey.shade50,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // أيقونة اللون بشكل أصغر
            Container(
              width: 45,
              height: 45,
              decoration: BoxDecoration(
                color: item['color'],
                shape: BoxShape.circle,
                border: isWhite ? Border.all(color: Colors.grey.shade300) : null,
              ),
              child: Center(child: Text(item['icon'], style: const TextStyle(fontSize: 20))),
            ),
            const SizedBox(height: 8),
            // اسم اللون
            Text(
              item['name'],
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}