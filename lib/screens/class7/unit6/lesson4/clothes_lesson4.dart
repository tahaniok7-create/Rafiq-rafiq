import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class ClothesLesson4 extends StatefulWidget {
  const ClothesLesson4({super.key});

  @override
  State<ClothesLesson4> createState() => _ClothesLesson4State();
}

class _ClothesLesson4State extends State<ClothesLesson4> {
  final FlutterTts _flutterTts = FlutterTts();

  // قائمة الملابس بناءً على الصورة (الصفحة 39)
  final List<Map<String, String>> _clothes = [
    {"name": "Dress", "emoji": "👗", "color": "0xFFFF7675"},
    {"name": "Trousers", "emoji": "👖", "color": "0xFF74B9FF"},
    {"name": "Shirt", "emoji": "👕", "color": "0xFFFFE66D"},
    {"name": "Blouse", "emoji": "👚", "color": "0xFFFD79A8"},
    {"name": "T-shirt", "emoji": "👕", "color": "0xFFFAB1A0"},
    {"name": "Sweater", "emoji": "🧥", "color": "0xFFD63031"},
    {"name": "Jacket", "emoji": "🧥", "color": "0xFF2D3436"},
    {"name": "Skirt", "emoji": "👗", "color": "0xFFE17055"},
    {"name": "Shoes", "emoji": "👟", "color": "0xFF636E72"},
    {"name": "Socks", "emoji": "🧦", "color": "0xFF00CEC9"},
    {"name": "Belt", "emoji": "🎗️", "color": "0xFFAD8E70"}, // Emoji fallback: 🎗️
    {"name": "Scarf", "emoji": "🧣", "color": "0xFF6C5CE7"},
  ];

  @override
  void initState() {
    super.initState();
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.4); // نطق بطيء ليتمكن الطالب من التعلم
  }

  Future<void> _speak(String text) async {
    await _flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FC),
      appBar: AppBar(
        title: const Text("Unit 6: Clothes", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFFFF7675), // لون الكتاب المدرسي
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // قسم العنوان والصورة التعليمية
            _buildHeader(),

            // شبكة المفردات (الكلمة + الصورة + النطق)
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  mainAxisSpacing: 15,
                  crossAxisSpacing: 15,
                  childAspectRatio: 0.8,
                ),
                itemCount: _clothes.length,
                itemBuilder: (context, index) {
                  return _buildItemCard(_clothes[index]);
                },
              ),
            ),

            // قسم "Who is he?" بناءً على التمرين في الصورة
            _buildRiddleSection(),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        color: Color(0xFFFF7675),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
      ),
      child: Column(
        children: [
          const Text(
            "Look, Listen and Say!",
            style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(15),
            ),
            child: const Text(
              "اضغط على الملابس لسماع النطق الصحيح",
              style: TextStyle(color: Colors.white70, fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildItemCard(Map<String, String> item) {
    return GestureDetector(
      onTap: () => _speak(item['name']!),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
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
            Text(
              item['emoji']!,
              style: const TextStyle(fontSize: 40),
            ),
            const SizedBox(height: 8),
            Text(
              item['name']!,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Color(int.parse(item['color']!)),
              ),
            ),
            const Icon(Icons.volume_up, size: 16, color: Colors.grey),
          ],
        ),
      ),
    );
  }

  Widget _buildRiddleSection() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: const Color(0xFFFF7675), width: 2),
      ),
      child: Column(
        children: [
          Row(
            children: [
              const Icon(Icons.psychology, color: Colors.orange, size: 40),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  "Who is he?",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.grey[800]),
                ),
              ),
            ],
          ),
          const Divider(),
          const Text(
            "He is wearing a red shirt.\nHis trousers are blue.\nHe has got black shoes and white socks.",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16, height: 1.5, fontStyle: FontStyle.italic),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: ['A', 'B', 'C'].map((label) {
              return ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: label == 'B' ? Colors.green : Colors.grey[200],
                  shape: const CircleBorder(),
                  padding: const EdgeInsets.all(20),
                ),
                onPressed: () {
                  if (label == 'B') {
                    _speak("Correct! This is Boy B.");
                  } else {
                    _speak("Try again.");
                  }
                },
                child: Text(label, style: TextStyle(color: label == 'B' ? Colors.white : Colors.black)),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _flutterTts.stop();
    super.dispose();
  }
}