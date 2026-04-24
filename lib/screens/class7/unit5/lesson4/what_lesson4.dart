import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class WhatLesson4 extends StatefulWidget {
  const WhatLesson4({super.key});

  @override
  State<WhatLesson4> createState() => _WhatLesson4State();
}

class _WhatLesson4State extends State<WhatLesson4> {
  final FlutterTts _flutterTts = FlutterTts();

  // دالة النطق
  Future<void> _speak(String text) async {
    await _flutterTts.setLanguage("en-US");
    await _flutterTts.setPitch(1.0);
    await _flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDEEF4), // لون خلفية وردي فاتح
      appBar: AppBar(
        title: const Text("Ali and Tom"),
        backgroundColor: Colors.pinkAccent,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            const Text(
              "Ali and Tom",
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Colors.brown),
            ),
            const SizedBox(height: 20),
            
            // الصف الأول: الاستيقاظ (إيموجي الاستيقاظ 🌅)
            Row(
              children: [
                _buildActivityCard("Ali", "1", "He gets up at six.", "هو يستيقظ في السادسة", "🌅", Colors.blue),
                _buildActivityCard("Tom", "2", "He gets up at eight.", "هو يستيقظ في الثامنة", "⏰", Colors.orange),
              ],
            ),
            
            // الصف الثاني: الذهاب للمدرسة (إيموجي المدرسة 🏫)
            Row(
              children: [
                _buildActivityCard("Ali", "3", "He comes to school at seven.", "يأتي للمدرسة في السابعة", "🏫", Colors.blue),
                _buildActivityCard("Tom", "4", "He comes to school at nine.", "يأتي للمدرسة في التاسعة", "🎒", Colors.orange),
              ],
            ),
            
            // الصف الثالث: العودة للمنزل (إيموجي المنزل 🏠)
            Row(
              children: [
                _buildActivityCard("Ali", "5", "He goes home at one.", "يذهب للمنزل في الواحدة", "🏠", Colors.blue),
                _buildActivityCard("Tom", "6", "He goes home at four.", "يذهب للمنزل في الرابعة", "🏡", Colors.orange),
              ],
            ),
            
            const SizedBox(height: 30),
            
            // قسم الأسئلة في أسفل الصورة
            _buildQuestionsSection(),
          ],
        ),
      ),
    );
  }

  // بناء بطاقة النشاط (Activity Card) مع دعم الإيموجي
  Widget _buildActivityCard(String name, String number, String text, String translation, String emoji, Color color) {
    return Expanded(
      child: GestureDetector(
        onTap: () => _speak(text),
        child: Container(
          margin: const EdgeInsets.all(5),
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: color.withOpacity(0.5), width: 2),
            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 5)],
          ),
          child: Column(
            children: [
              // اسم الشخصية في الأعلى
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 2),
                decoration: BoxDecoration(color: Colors.grey.shade200, border: Border.all(color: Colors.black)),
                child: Text(name),
              ),
              const SizedBox(height: 10),
              // رقم الصورة والإيموجي
              Stack(
                children: [
                  Container(
                    height: 100,
                    width: double.infinity,
                    alignment: Alignment.center,
                    color: Colors.grey.shade100,
                    child: Text(emoji, style: const TextStyle(fontSize: 50)), // عرض الإيموجي هنا
                  ),
                  Positioned(
                    left: 0, top: 0,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      color: Colors.yellow.shade200,
                      child: Text(number, style: const TextStyle(fontWeight: FontWeight.bold)),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              // النص الإنجليزي والترجمة
              Container(
                padding: const EdgeInsets.all(8),
                color: Colors.yellow.shade100,
                child: Column(
                  children: [
                    Text(text, textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                    const SizedBox(height: 4),
                    Text(translation, textAlign: TextAlign.center, style: TextStyle(color: Colors.grey.shade500, fontSize: 11)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // قسم الأسئلة التفاعلية
  Widget _buildQuestionsSection() {
    return Container(
      padding: const EdgeInsets.all(15),
      child: Column(
        children: [
          _questionItem("When does Ali get up?"),
          _questionItem("When does Tom come to school?"),
          _questionItem("When do you go home?"),
        ],
      ),
    );
  }

  Widget _questionItem(String q) {
    return InkWell(
      onTap: () => _speak(q),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: Text(
          q,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500, color: Colors.indigo),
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