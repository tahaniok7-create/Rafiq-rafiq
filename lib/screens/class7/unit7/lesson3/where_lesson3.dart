import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class WhereLesson3 extends StatefulWidget {
  const WhereLesson3({super.key});

  @override
  State<WhereLesson3> createState() => _WhereLesson3State();
}

class _WhereLesson3State extends State<WhereLesson3> {
  final FlutterTts _flutterTts = FlutterTts();
  int? _highlightIndex;

  // النص الكامل للدرس كما في الكتاب
  final List<String> _sentences = [
    "Salwa has got two brothers, Ahmed and Ali.",
    "She has got two sisters, Aisha and Sameera.",
    "Ali is reading a book, Ahmed is cleaning his shoes and Aisha is drinking a Pepsi.",
    "Salwa's little sister, Sameera, is watching TV.",
    "Salwa is doing her homework."
  ];

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.4);
    _flutterTts.setCompletionHandler(() {
      setState(() => _highlightIndex = null);
    });
  }

  @override
  void dispose() {
    _flutterTts.stop(); // توقف النطق فور الخروج
    super.dispose();
  }

  Future<void> _speak(int index) async {
    await _flutterTts.stop();
    setState(() => _highlightIndex = index);
    await _flutterTts.speak(_sentences[index]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Where are they?"),
        backgroundColor: const Color(0xFF6C5CE7),
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: [
            // 1. قسم الصورة (تم استبدالها بلوحة إيموجي تعبيرية للمنزل)
            _buildEmojiHouseSection(),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 30),
              child: Divider(thickness: 1.5, height: 40),
            ),

            // 2. قسم النص (مكتوب أسفل الصورة تماماً كما في الكتاب)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: List.generate(_sentences.length, (index) {
                  bool isSelected = _highlightIndex == index;
                  return GestureDetector(
                    onTap: () => _speak(index),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      padding: const EdgeInsets.all(12),
                      margin: const EdgeInsets.only(bottom: 10),
                      decoration: BoxDecoration(
                        color: isSelected ? const Color(0xFFF1F0FF) : Colors.transparent,
                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(
                          color: isSelected ? const Color(0xFF6C5CE7) : Colors.transparent,
                        ),
                      ),
                      child: Text(
                        _sentences[index],
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 19,
                          height: 1.6,
                          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                          color: isSelected ? const Color(0xFF6C5CE7) : Colors.black87,
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
            
            const SizedBox(height: 20),
            _buildTipAction(),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  // تصميم "المنزل التعبيري" ليحاكي صورة غرف المنزل في الكتاب
  Widget _buildEmojiHouseSection() {
    return Container(
      margin: const EdgeInsets.all(20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F9FA),
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: const Color(0xFF6C5CE7).withOpacity(0.3), width: 2),
      ),
      child: Column(
        children: [
          const Text("🏠 Salwa's Home Map", 
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF6C5CE7))),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildRoomIcon("🛏️", "Bedroom\n(Salwa)", Colors.orange),
              _buildRoomIcon("📖", "Study Room\n(Ali)", Colors.blue),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildRoomIcon("📺", "Living Room\n(Sameera)", Colors.green),
              _buildRoomIcon("🍳", "Kitchen\n(Aisha)", Colors.red),
            ],
          ),
          const SizedBox(height: 20),
          _buildRoomIcon("👞", "Hall\n(Ahmed)", Colors.brown),
        ],
      ),
    );
  }

  Widget _buildRoomIcon(String emoji, String label, Color color) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Text(emoji, style: const TextStyle(fontSize: 30)),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
        ),
      ],
    );
  }

  Widget _buildTipAction() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Icon(Icons.touch_app, color: Colors.grey),
        Text(" Tap on sentences to read along!", 
          style: TextStyle(color: Colors.grey.shade600, fontSize: 14)),
      ],
    );
  }
}