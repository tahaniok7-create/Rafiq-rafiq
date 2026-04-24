import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class AliLesson2 extends StatefulWidget {
  const AliLesson2({super.key});

  @override
  State<AliLesson2> createState() => _AliLesson2State();
}

class _AliLesson2State extends State<AliLesson2> {
  final FlutterTts flutterTts = FlutterTts();

  Future<void> _speak(String text) async {
    await flutterTts.setLanguage("en-US");
    await flutterTts.setPitch(1.0);
    await flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Ali's day"),
        backgroundColor: Colors.blueAccent,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              const Text(
                "My day . . .",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              // الصف الأول
              Row(
                children: [
                  // تم تغيير الإيموجي ليدل على الاستيقاظ 🥱
                  Expanded(child: _buildLessonCard("1", "I get up.", "🥱")),
                  const SizedBox(width: 10),
                  // تم تغيير الإيموجي ليدل على الإفطار 🍳
                  Expanded(child: _buildLessonCard("2", "I have breakfast.", "🍳")),
                ],
              ),
              const SizedBox(height: 20),
              // العنصر الأوسط
              Center(
                child: SizedBox(
                  width: MediaQuery.of(context).size.width * 0.7,
                  // تم تغيير الإيموجي ليدل على المدرسة 🏫
                  child: _buildLessonCard("3", "I come to school.", "🏫"),
                ),
              ),
              const SizedBox(height: 20),
              // الصف الثالث
              Row(
                children: [
                  // تم تغيير الإيموجي ليدل على العودة للمنزل 🏠
                  Expanded(child: _buildLessonCard("4", "I go home.", "🏠")),
                  const SizedBox(width: 10),
                  // تم تغيير الإيموجي ليدل على النوم 😴
                  Expanded(child: _buildLessonCard("5", "I go to bed.", "😴")),
                ],
              ),
              const SizedBox(height: 30),
              const Text("30", style: TextStyle(color: Colors.grey)),
            ],
          ),
        ),
      ),
    );
  }

  // تم تعديل الدالة لاستقبال نص الإيموجي بدلاً من مسار الصورة
  Widget _buildLessonCard(String number, String text, String emoji) {
    return GestureDetector(
      onTap: () => _speak(text),
      child: Column(
        children: [
          Stack(
            children: [
              Container(
                height: 120, // تحديد ارتفاع ثابت لعنصر الإيموجي
                width: double.infinity,
                alignment: Alignment.center, // تمليط الإيموجي في المنتصف
                decoration: BoxDecoration(
                  color: Colors.grey[100], // خلفية فاتحة خلف الإيموجي
                  border: Border.all(color: Colors.black, width: 1),
                ),
                // عرض الإيموجي كنص بحجم كبير
                child: Text(
                  emoji,
                  style: const TextStyle(fontSize: 60), // حجم الإيموجي
                ),
              ),
              Positioned(
                left: 5,
                top: 5,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  color: Colors.yellow,
                  child: Text(number, style: const TextStyle(fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 8),
            decoration: BoxDecoration(
              color: Colors.yellow[600],
              border: Border.all(color: Colors.black, width: 1),
            ),
            child: Text(
              text,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}