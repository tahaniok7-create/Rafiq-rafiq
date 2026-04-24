import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class TimeLesson3 extends StatefulWidget {
  const TimeLesson3({super.key});

  @override
  State<TimeLesson3> createState() => _TimeLesson3State();
}

class _TimeLesson3State extends State<TimeLesson3> {
  final FlutterTts flutterTts = FlutterTts();

  // دالة النطق الصوتي
  Future<void> _speak(String text) async {
    await flutterTts.setLanguage("en-US"); // تعيين اللغة الإنجليزية
    await flutterTts.speak(text);
  }

  // قائمة بيانات الساعات (الإيموجي، النص، القيمة للنطق)
  final List<Map<String, String>> clockData = const [
    {"emoji": "🕐", "text": "one", "speak": "one o'clock"},
    {"emoji": "🕑", "text": "two", "speak": "two o'clock"},
    {"emoji": "🕒", "text": "three", "speak": "three o'clock"},
    {"emoji": "🕓", "text": "four", "speak": "four o'clock"},
    {"emoji": "🕔", "text": "five", "speak": "five o'clock"},
    {"emoji": "🕕", "text": "six", "speak": "six o'clock"},
    {"emoji": "🕖", "text": "seven", "speak": "seven o'clock"},
    {"emoji": "🕗", "text": "eight", "speak": "eight o'clock"},
    {"emoji": "🕘", "text": "nine", "speak": "nine o'clock"},
    {"emoji": "🕙", "text": "ten", "speak": "ten o'clock"},
    {"emoji": "🕚", "text": "eleven", "speak": "eleven o'clock"},
    {"emoji": "🕛", "text": "twelve", "speak": "twelve o'clock"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE0EAFC), // خلفية زرقاء فاتحة تشبه الصورة
      appBar: AppBar(
        title: const Text("Unit 5: Learning Time"),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            // ترويسة الدرس
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text("5.6   5.7", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.indigo, fontSize: 16)),
                const SizedBox(width: 20),
                GestureDetector(
                  onTap: () => _speak("Learn the words"),
                  child: const Text("Learn the words.", style: TextStyle(fontSize: 18, color: Colors.blueAccent)),
                ),
              ],
            ),
            const SizedBox(height: 25),
            
            // عنوان الدرس الرئيسي
            GestureDetector(
              onTap: () => _speak("What's the time"),
              child: const Text(
                "What's the time?",
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Color(0xFF1E293B)),
              ),
            ),
            const SizedBox(height: 30),

            // شبكة الساعات (4 أعمدة كما في الصورة)
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4, // 4 ساعات في كل صف
                childAspectRatio: 0.8, // تناسب الطول والعرض لعرض الإيموجي والنص
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
              itemCount: clockData.length,
              itemBuilder: (context, index) {
                return _buildClockCard(clockData[index]);
              },
            ),

            const SizedBox(height: 40),
            
            // قسم المحادثة السفلي
            _buildConversationSection(),
            
            const SizedBox(height: 20),
            const Align(
              alignment: Alignment.centerRight,
              child: Text("31", style: TextStyle(color: Colors.grey, fontSize: 16)),
            ),
          ],
        ),
      ),
    );
  }

  // بناء بطاقة الساعة التفاعلية
  Widget _buildClockCard(Map<String, String> data) {
    return GestureDetector(
      onTap: () => _speak(data["speak"]!),
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 5,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // إيموجي الساعة بحجم كبير
            Text(data["emoji"]!, style: const TextStyle(fontSize: 55)),
            const SizedBox(height: 10),
            // النص المقروء للوقت
            Text(
              data["text"]!,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.black87),
            ),
          ],
        ),
      ),
    );
  }

  // بناء قسم المحادثة السفلي وتفاعل نطق الجمل
  Widget _buildConversationSection() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(Icons.person, color: Colors.redAccent, size: 30),
              const SizedBox(width: 10),
              Expanded(
                child: GestureDetector(
                  onTap: () => _speak("What's the time, please"),
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(color: Colors.grey[100], borderRadius: BorderRadius.circular(10)),
                    child: const Text("What's the time, please?", style: TextStyle(fontSize: 16)),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              const Icon(Icons.person, color: Colors.blueAccent, size: 30),
              const SizedBox(width: 10),
              Expanded(
                child: GestureDetector(
                  onTap: () => _speak("It's ten o'clock"),
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(color: Colors.blue[50], borderRadius: BorderRadius.circular(10)),
                    child: const Text("It's ten o'clock.", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.blueAccent)),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}