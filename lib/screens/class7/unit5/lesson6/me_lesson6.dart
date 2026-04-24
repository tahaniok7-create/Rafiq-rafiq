import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class MeLesson6 extends StatefulWidget {
  const MeLesson6({super.key});

  @override
  State<MeLesson6> createState() => _MeLesson6State();
}

class _MeLesson6State extends State<MeLesson6> {
  final FlutterTts _flutterTts = FlutterTts();
  
  // متغيرات للتحكم في حالة القراءة والتلوين
  String? _currentlyReadingId; // لتحديد أي بطاقة يتم قراءتها الآن
  int? _start, _end; // لتحديد بداية ونهاية الكلمة الملونة

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.4); // سرعة مناسبة للتتبع البصري

    // معالج لتحديد موقع الكلمة الحالية أثناء النطق
    _flutterTts.setProgressHandler((String text, int start, int end, String word) {
      setState(() {
        _start = start;
        _end = end;
      });
    });

    // عند الانتهاء من القراءة أو التوقف
    _flutterTts.setCompletionHandler(() {
      _resetHighlighting();
    });

    _flutterTts.setCancelHandler(() {
      _resetHighlighting();
    });
  }

  void _resetHighlighting() {
    setState(() {
      _currentlyReadingId = null;
      _start = null;
      _end = null;
    });
  }

  // دالة التشغيل أو التوقف
  void _toggleSpeak(String id, String text) async {
    if (_currentlyReadingId == id) {
      await _flutterTts.stop();
      _resetHighlighting();
    } else {
      await _flutterTts.stop();
      setState(() {
        _currentlyReadingId = id;
      });
      await _flutterTts.speak(text);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Lesson 6: Me"),
        backgroundColor: Colors.blueAccent,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _buildIntroduction(),
            const SizedBox(height: 30),
            
            // بطاقة بيل
            _buildProfileCard(
              id: "bill",
              emoji: "👦🏼",
              name: "Bill",
              fullText: "My name is Bill and I'm 12. I'm from England. I've got 3 brothers and 1 sister. I go swimming every Saturday.",
              color: Colors.blue.shade50,
            ),
            
            const SizedBox(height: 25),
            
            // بطاقة عائشة
            _buildProfileCard(
              id: "aisha",
              emoji: "🧕",
              name: "Aisha",
              fullText: "My name is Aisha and I'm 11. I'm from Egypt. I've got 1 brother and 2 sisters. I help my mother every day.",
              color: Colors.green.shade50,
            ),
            
            const SizedBox(height: 30),
            _buildInstructionNote(),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileCard({
    required String id,
    required String emoji,
    required String name,
    required String fullText,
    required Color color,
  }) {
    bool isReading = _currentlyReadingId == id;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4))
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Text(emoji, style: const TextStyle(fontSize: 50)),
              const SizedBox(width: 15),
              Text(name, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              const Spacer(),
              // زر التشغيل والتوقف
              CircleAvatar(
                backgroundColor: isReading ? Colors.redAccent : Colors.blueAccent,
                child: IconButton(
                  icon: Icon(isReading ? Icons.stop : Icons.play_arrow, color: Colors.white),
                  onPressed: () => _toggleSpeak(id, fullText),
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          // النص مع ميزة تلوين الكلمات
          RichText(
            text: TextSpan(
              children: _buildHighlightedText(id, fullText),
              style: const TextStyle(fontSize: 18, color: Colors.black87, height: 1.5),
            ),
          ),
        ],
      ),
    );
  }

  // دالة بناء النص المقسم لتلوين الكلمة الحالية
  List<TextSpan> _buildHighlightedText(String id, String text) {
    if (_currentlyReadingId != id || _start == null || _end == null) {
      return [TextSpan(text: text)];
    }

    return [
      TextSpan(text: text.substring(0, _start)),
      TextSpan(
        text: text.substring(_start!, _end!),
        style: const TextStyle(
          backgroundColor: Colors.yellow, // لون التحديد
          color: Colors.red,
          fontWeight: FontWeight.bold,
        ),
      ),
      TextSpan(text: text.substring(_end!)),
    ];
  }

  Widget _buildIntroduction() {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Meet our friends!", style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Colors.blueAccent)),
        SizedBox(height: 5),
        Text("Click the play button to listen and follow along.", style: TextStyle(fontSize: 16, color: Colors.grey)),
      ],
    );
  }

  Widget _buildInstructionNote() {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(color: Colors.amber.shade50, borderRadius: BorderRadius.circular(15)),
      child: const Row(
        children: [
          Icon(Icons.tips_and_updates, color: Colors.amber),
          SizedBox(width: 10),
          Expanded(child: Text("Try to read out loud after you listen!")),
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