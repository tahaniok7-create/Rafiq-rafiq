import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class LearnObjectsScreen extends StatefulWidget {
  const LearnObjectsScreen({super.key});

  @override
  State<LearnObjectsScreen> createState() => _LearnObjectsScreenState();
}

class _LearnObjectsScreenState extends State<LearnObjectsScreen> {
  final FlutterTts _tts = FlutterTts();
  String _currentlySpeaking = "";

  final List<Map<String, String>> _row1 = [
    {"id": "1", "name": "bus", "icon": "🚌"},
    {"id": "2", "name": "car", "icon": "🚗"},
    {"id": "3", "name": "plane", "icon": "✈️"},
  ];

  final List<Map<String, String>> _row2 = [
    {"id": "4", "name": "pencil", "icon": "✏️"},
    {"id": "5", "name": "book", "icon": "📖"},
    {"id": "6", "name": "ruler", "icon": "📏"},
    {"id": "7", "name": "rubber", "icon": "🧽"},
  ];

  final List<Map<String, String>> _row3 = [
    {"id": "8", "name": "pen", "icon": "🖊️"},
    {"id": "9", "name": "desk", "icon": "🗄️"},
    {"id": "10", "name": "chair", "icon": "🪑"},
  ];

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() async {
    await _tts.setLanguage("en-US");
    await _tts.setSpeechRate(0.4);
    await _tts.setPitch(1.0);
  }

  // وظيفة النطق الموحدة
  void _speak(String text) async {
    setState(() => _currentlySpeaking = text);
    await _tts.stop();
    await _tts.speak(text);
    
    // إعادة الحالة للوضع الطبيعي بعد انتهاء النطق (تقريباً)
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) setState(() => _currentlySpeaking = "");
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        // تجعل العنوان قابلاً للنقر والنطق
        title: GestureDetector(
          onTap: () => _speak("Unit 2, Lessons 2.1 and 2.2, Learn the words"),
          child: const Text("2.1 & 2.2 Learn the words", 
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        ),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            children: [
              // نطق السؤال الرئيسي عند النقر
              GestureDetector(
                onTap: () => _speak("What is this?"),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Text("What's this?", 
                    style: TextStyle(
                      fontSize: 24, 
                      fontWeight: FontWeight.bold, 
                      color: _currentlySpeaking == "What is this?" ? Colors.red : Colors.blueGrey
                    )),
                ),
              ),
              const SizedBox(height: 15),
              
              _buildResponsiveRow(_row1, 3),
              const SizedBox(height: 10),
              _buildResponsiveRow(_row2, 4),
              const SizedBox(height: 10),
              _buildResponsiveRow(_row3, 3),
              const SizedBox(height: 25),

              // نطق عنوان المحادثة
              GestureDetector(
                onTap: () => _speak("Conversation practice"),
                child: const Text("— Conversation —", 
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.grey)),
              ),
              const SizedBox(height: 15),

              _buildConversationBox("Ali", "Tom", "What's number 1?", "It's a bus.", Colors.blue.shade50),
              const SizedBox(height: 15),
              _buildConversationBox("Sara", "Lila", "What's this?", "It's a book.", Colors.purple.shade50),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildResponsiveRow(List<Map<String, String>> items, int count) {
    return Row(
      children: items.map((item) => Expanded(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: _buildObjectCard(item),
        ),
      )).toList(),
    );
  }

  Widget _buildObjectCard(Map<String, String> item) {
    bool isSpeaking = _currentlySpeaking == item['name'];
    return InkWell(
      onTap: () => _speak(item['name']!), // نطق عند النقر مرة واحدة
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        height: 100,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: isSpeaking ? Colors.orange : Colors.blue.withValues(alpha: 0.1), width: 2),
          boxShadow: [if(isSpeaking) BoxShadow(color: Colors.orange.withValues(alpha: 0.1), blurRadius: 10)],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(item['id']!, style: const TextStyle(fontSize: 10, color: Colors.grey, fontWeight: FontWeight.bold)),
            Text(item['icon']!, style: const TextStyle(fontSize: 28)),
            const SizedBox(height: 5),
            Text(item['name']!, 
              style: TextStyle(
                fontSize: 13, 
                fontWeight: FontWeight.bold, 
                color: isSpeaking ? Colors.orange : Colors.black87
              )),
          ],
        ),
      ),
    );
  }

  Widget _buildConversationBox(String p1, String p2, String q, String a, Color bgColor) {
    bool isSpeakingQ = _currentlySpeaking == q;
    bool isSpeakingA = _currentlySpeaking == a;

    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: bgColor, width: 2),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 10)],
      ),
      child: Column(
        children: [
          GestureDetector(
            onTap: () => _speak(q), // نطق السؤال عند النقر
            child: Row(
              children: [
                CircleAvatar(backgroundColor: bgColor, child: Text(p1[0])),
                const SizedBox(width: 10),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: isSpeakingQ ? Colors.yellow.shade100 : bgColor.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Text(q, style: TextStyle(
                      fontWeight: isSpeakingQ ? FontWeight.bold : FontWeight.normal,
                      color: isSpeakingQ ? Colors.red : Colors.black87
                    )),
                  ),
                ),
                const SizedBox(width: 40),
              ],
            ),
          ),
          const SizedBox(height: 12),
          GestureDetector(
            onTap: () => _speak(a), // نطق الإجابة عند النقر
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                const SizedBox(width: 40),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: isSpeakingA ? Colors.yellow.shade100 : Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Text(a, textAlign: TextAlign.right, style: TextStyle(
                      fontWeight: isSpeakingA ? FontWeight.bold : FontWeight.normal,
                      color: isSpeakingA ? Colors.red : Colors.black87
                    )),
                  ),
                ),
                const SizedBox(width: 10),
                CircleAvatar(backgroundColor: Colors.grey.shade300, child: Text(p2[0])),
              ],
            ),
          ),
        ],
      ),
    );
  }
}