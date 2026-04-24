import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class ThinksLesson4 extends StatefulWidget {
  const ThinksLesson4({super.key});

  @override
  State<ThinksLesson4> createState() => _ThinksLesson4State();
}

class _ThinksLesson4State extends State<ThinksLesson4> {
  final FlutterTts _flutterTts = FlutterTts();
  
  // متغيرات التلوين أثناء النطق
  String? _currentlySpokenText;
  int _startOffset = 0;
  int _endOffset = 0;

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setPitch(1.0);
    _flutterTts.setSpeechRate(0.4);

    _flutterTts.setProgressHandler((String text, int start, int end, String word) {
      if (mounted) {
        setState(() {
          _currentlySpokenText = text;
          _startOffset = start;
          _endOffset = end;
        });
      }
    });

    _flutterTts.setCompletionHandler(() {
      if (mounted) {
        setState(() {
          _startOffset = 0;
          _endOffset = 0;
        });
      }
    });
  }

  Future<void> _speak(String text) async {
    await _flutterTts.speak(text);
  }

  // ويدجت النص الملون التفاعلي
  Widget _buildHighlightText(String text, {double fontSize = 16, Color textColor = Colors.black, bool isBold = true}) {
    if (_currentlySpokenText == text && _endOffset > 0) {
      return RichText(
        textAlign: TextAlign.center,
        text: TextSpan(
          style: TextStyle(
            fontSize: fontSize,
            fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            color: textColor,
            fontFamily: 'Arial',
          ),
          children: [
            TextSpan(text: text.substring(0, _startOffset)),
            TextSpan(
              text: text.substring(_startOffset, _endOffset),
              style: const TextStyle(backgroundColor: Colors.yellow, color: Colors.black),
            ),
            TextSpan(text: text.substring(_endOffset)),
          ],
        ),
      );
    }
    return Text(
      text,
      textAlign: TextAlign.center,
      style: TextStyle(
        fontSize: fontSize,
        fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
        color: textColor,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F9FF),
      appBar: AppBar(
        title: const Text("Things to drink and eat", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text("4.6 - 4.7 🥤 Learn the words", 
              style: TextStyle(fontSize: 16, color: Colors.blueGrey, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            
            // شبكة الأطعمة والمشروبات - 3 مربعات في الصف
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 3, // عرض 3 عناصر في الصف
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 1.3, // تحسين النسبة لتناسب المربعات الصغيرة
              children: [
                _buildFoodCard("coffee", "☕", "قهوة"),
                _buildFoodCard("tea", "🍵", "شاي"),
                _buildFoodCard("juice", "🍹", "عصير"),
                _buildFoodCard("milk", "🥛", "حليب"),
                _buildFoodCard("water", "🚰", "ماء"),
                _buildFoodCard("rice", "🍚", "أرز"),
                _buildFoodCard("bread", "🍞", "خبز"),
                _buildFoodCard("cheese", "🧀", "جبنة"),
                _buildFoodCard("chicken", "🍗", "دجاج"),
                _buildFoodCard("lamb", "🥩", "لحم"),
               
              ],
            ),
            
            const SizedBox(height: 30),
            const Divider(thickness: 2, color: Colors.black12),
            const SizedBox(height: 20),

            // قسم المحادثة التفاعلي
            _buildConversationSection(),
            const SizedBox(height: 50),
          ],
        ),
      ),
    );
  }

  // كرت الطعام التفاعلي المطور للمربعات الثلاثية
  Widget _buildFoodCard(String name, String emoji, String translation) {
    return GestureDetector(
      onTap: () => _speak(name),
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(color: Colors.blue.withOpacity(0.05), blurRadius: 8, spreadRadius: 1),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(emoji, style: const TextStyle(fontSize: 32)), // حجم مناسب للمربعات الثلاثة
            const SizedBox(height: 6),
            _buildHighlightText(name, fontSize: 14),
            Text(translation, style: TextStyle(fontSize: 10, color: Colors.grey.shade400, fontStyle: FontStyle.italic)),
          ],
        ),
      ),
    );
  }

  // قسم المحادثة (الولد يسأل والبنت تجيب)
  Widget _buildConversationSection() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
             const Text("👦", style: TextStyle(fontSize: 70)),
             const SizedBox(width: 8),
             Expanded(
               child: GestureDetector(
                 onTap: () => _speak("Do you like coffee?"),
                 child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.blue.shade50,
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(15),
                        topRight: Radius.circular(15),
                        bottomRight: Radius.circular(15),
                      ),
                      border: Border.all(color: Colors.blue.shade100),
                    ),
                    child: _buildHighlightText("Do you like coffee?", fontSize: 18),
                 ),
               ),
             ),
          ],
        ),
        const SizedBox(height: 15),
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                _buildResponseButton("Yes, I do.", Colors.green),
                const SizedBox(height: 8),
                _buildResponseButton("No, I don't.", Colors.red),
              ],
            ),
            const SizedBox(width: 10),
            const Text("", style: TextStyle(fontSize: 70)),
          ],
        ),
      ],
    );
  }

  Widget _buildResponseButton(String text, Color color) {
    return GestureDetector(
      onTap: () => _speak(text),
      child: Container(
        width: 130,
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 15),
        decoration: BoxDecoration(
          color: color.withOpacity(0.05),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: color.withOpacity(0.5)),
        ),
        child: _buildHighlightText(text, textColor: color, fontSize: 16),
      ),
    );
  }

  @override
  void dispose() {
    _flutterTts.stop();
    super.dispose();
  }
}