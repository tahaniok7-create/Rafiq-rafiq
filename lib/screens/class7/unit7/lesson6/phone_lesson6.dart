import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class PhoneLesson6 extends StatefulWidget {
  const PhoneLesson6({super.key});

  @override
  State<PhoneLesson6> createState() => _PhoneLesson6State();
}

class _PhoneLesson6State extends State<PhoneLesson6> {
  final FlutterTts _flutterTts = FlutterTts();
  
  // تتبع النص المنطوق للتلوين
  String? _currentlySpeakingId;
  int? _start, _end;

  // نصوص الحوار من الصورة
  final Map<String, String> dialogue = {
    "title": "The telephone is ringing",
    "mr_white": "Tom! Tom! Answer the phone, please. I'm watching TV.",
    "tom": "I can't. I'm washing my hair. Anne! Can you answer the phone, please?",
    "anne": "No. Kim and I are doing our homework. Mother! Mother! The phone is ringing.",
    "mrs_white": "OK. I'm going.",
  };

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.4); // سرعة هادئة للتعليم

    _flutterTts.setProgressHandler((text, start, end, word) {
      setState(() {
        _start = start;
        _end = end;
      });
    });

    _flutterTts.setCompletionHandler(() {
      setState(() {
        _currentlySpeakingId = null;
        _start = null;
        _end = null;
      });
    });
  }

  Future<void> _speak(String id, String text) async {
    if (_currentlySpeakingId == id) {
      await _flutterTts.stop();
      setState(() => _currentlySpeakingId = null);
    } else {
      await _flutterTts.stop();
      setState(() => _currentlySpeakingId = id);
      await _flutterTts.speak(text);
    }
  }

  @override
  void dispose() {
    _flutterTts.stop(); // توقف القراءة فور الخروج من الصفحة ✅
    super.dispose();
  }

  // ويدجت بناء النص الملون كلمة بكلمة
  Widget _buildHighlightedText(String id, String speaker, String text, Color speakerColor) {
    bool isSpeaking = _currentlySpeakingId == id;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: InkWell(
        onTap: () => _speak(id, text),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("$speaker: ", style: TextStyle(fontWeight: FontWeight.bold, color: speakerColor, fontSize: 18)),
            Expanded(
              child: isSpeaking && _start != null && _end != null
                  ? RichText(
                      text: TextSpan(
                        style: const TextStyle(fontSize: 18, color: Colors.black, height: 1.4),
                        children: [
                          TextSpan(text: text.substring(0, _start)),
                          TextSpan(
                            text: text.substring(_start!, _end!),
                            style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold, backgroundColor: Colors.yellowAccent),
                          ),
                          TextSpan(text: text.substring(_end!)),
                        ],
                      ),
                    )
                  : Text(text, style: const TextStyle(fontSize: 18, color: Colors.black, height: 1.4)),
            ),
            if (isSpeaking) const Icon(Icons.volume_up, color: Colors.blue, size: 20),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Unit 7 - Lesson 6"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // صورة المنزل من الدرس (استبدل الرابط بصورتك المحلية إذا أردت)
            Container(
              margin: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(10),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.network(
                  'https://i.imgur.com/example_house_image.png', 
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) => const Icon(Icons.home, size: 200, color: Colors.grey),
                ),
              ),
            ),

            const Padding(
              padding: EdgeInsets.symmetric(vertical: 10),
              child: Text("Who answers the telephone?", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.indigo)),
            ),

            // مربع الحوار
            Container(
              margin: const EdgeInsets.all(15),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
              ),
              child: Column(
                children: [
                  _buildHighlightedText("1", "Mr White", dialogue["mr_white"]!, Colors.blue.shade800),
                  const Divider(),
                  _buildHighlightedText("2", "Tom", dialogue["tom"]!, Colors.green.shade800),
                  const Divider(),
                  _buildHighlightedText("3", "Anne", dialogue["anne"]!, Colors.orange.shade800),
                  const Divider(),
                  _buildHighlightedText("4", "Mrs White", dialogue["mrs_white"]!, Colors.purple.shade800),
                ],
              ),
            ),

            const SizedBox(height: 20),
            const Text("49", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.grey)),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}