import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class WayLesson1 extends StatefulWidget {
  const WayLesson1({super.key});

  @override
  State<WayLesson1> createState() => _WayLesson1State();
}

class _WayLesson1State extends State<WayLesson1> {
  final FlutterTts _flutterTts = FlutterTts();

  // البيانات مقسمة حسب السطور المطلوبة
  final Map<String, dynamic> mainHeader = {
    "day": "Saturday",
    "action": "wash my face",
    "emoji": "👦🚿",
    "story": "This is the way I wash my face, wash my face, wash my face. This is the way I wash my face, all on a Saturday morning.",
    "color": const Color(0xFFE3F2FD)
  };

  final List<Map<String, dynamic>> row2 = [
    {"day": "Sunday", "action": "wash my hands", "emoji": "🧼🙌", "color": const Color(0xFFFFF1F1)},
    {"day": "Monday", "action": "brush my teeth", "emoji": "🪥🦷", "color": const Color(0xFFE8F5E9)},
    {"day": "Tuesday", "action": "brush my hair", "emoji": "💇‍♂️✨", "color": const Color(0xFFFFF8E1)},
  ];

  final List<Map<String, dynamic>> row3 = [
    {"day": "Wednesday", "action": "clean my shoes", "emoji": "👟✨", "color": const Color(0xFFF3E5F5)},
    {"day": "Thursday", "action": "eat my food", "emoji": "🍽️😋", "color": const Color(0xFFE0F2F1)},
    {"day": "Friday", "action": "drink my tea", "emoji": "🍵☕", "color": const Color(0xFFFFF3E0)},
  ];

  Future<void> _speak(String text) async {
    await _flutterTts.setLanguage("en-US");
    await _flutterTts.setPitch(1.1); // جعل الصوت أكثر حيوية للأطفال
    await _flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: const Text("Unit 5: This is the way", 
          style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // السطر الأول: صندوق واحد كبير (Saturday)
            _buildMainHeroCard(),
            const SizedBox(height: 20),
            
            // السطر الثاني: 3 صناديق
            Row(
              children: row2.map((data) => Expanded(child: _buildSmallCard(data))).toList(),
            ),
            const SizedBox(height: 15),
            
            // السطر الثالث: 3 صناديق
            Row(
              children: row3.map((data) => Expanded(child: _buildSmallCard(data))).toList(),
            ),
          ],
        ),
      ),
    );
  }

  // تصميم الصندوق العلوي الكبير (Saturday)
  Widget _buildMainHeroCard() {
    return GestureDetector(
      onTap: () => _speak(mainHeader['story']),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: mainHeader['color'],
          borderRadius: BorderRadius.circular(25),
          boxShadow: [BoxShadow(color: Colors.blue.withOpacity(0.1), blurRadius: 10)],
          border: Border.all(color: Colors.blue.shade200, width: 2),
        ),
        child: Row(
          children: [
            Expanded(
              flex: 2,
              child: Column(
                children: [
                  Text(mainHeader['day'], style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.blue)),
                  const SizedBox(height: 10),
                  Text(mainHeader['emoji'], style: const TextStyle(fontSize: 60)),
                  const SizedBox(height: 10),
                  Text(mainHeader['action'], style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                ],
              ),
            ),
            const SizedBox(width: 15),
            Expanded(
              flex: 3,
              child: Text(
                mainHeader['story'],
                style: const TextStyle(fontSize: 15, height: 1.5, fontStyle: FontStyle.italic, color: Color(0xFF334155)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // تصميم الصناديق الصغيرة (3 في السطر)
  Widget _buildSmallCard(Map<String, dynamic> data) {
    String sentence = "On ${data['day']}, I ${data['action']}.";
    return GestureDetector(
      onTap: () => _speak(sentence),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 5),
        padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 8),
        decoration: BoxDecoration(
          color: data['color'],
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.black12),
        ),
        child: Column(
          children: [
            Text(data['day'], style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Text(data['emoji'], style: const TextStyle(fontSize: 35)),
            const SizedBox(height: 10),
            Text(
              data['action'],
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }
}