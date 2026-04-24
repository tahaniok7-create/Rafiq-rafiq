import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class WhatDidTheyDoLesson extends StatefulWidget {
  const WhatDidTheyDoLesson({super.key});

  @override
  State<WhatDidTheyDoLesson> createState() => _WhatDidTheyDoLessonState();
}

class _WhatDidTheyDoLessonState extends State<WhatDidTheyDoLesson> {
  final FlutterTts flutterTts = FlutterTts();
  
  // المتغيرات الضرورية فقط للتلوين
  int? _currentWordStart;
  int? _currentWordEnd;
  String _currentFullText = "";

  final List<Map<String, String>> lessonData = [
    {"id": "1", "time": "Yesterday", "text": "Hassan played football with his friends.", "emoji": "⚽"},
    {"id": "2", "time": "Last Friday", "text": "Najeeb prayed at the mosque.", "emoji": "🕌"},
    {"id": "3", "time": "Last Saturday", "text": "Fatma visited her friend, Salwa.", "emoji": "👭"},
    {"id": "4", "time": "Last Tuesday", "text": "Salwa and Aisha helped their mother.", "emoji": "🧺"},
    {"id": "5", "time": "Last Wednesday", "text": "Ahmed and Saleh worked on the farm.", "emoji": "👨‍🌾"},
    {"id": "6", "time": "Yesterday evening", "text": "Ali phoned a friend.", "emoji": "📞"},
    {"id": "7", "time": "Last Monday", "text": "Najeeb did his homework.", "emoji": "📝"},
    {"id": "8", "time": "Last Sunday", "text": "Ahmed and Saleh went to a restaurant.", "emoji": "🍴"},
    {"id": "9", "time": "Last Saturday", "text": "Ali's family drove to town.", "emoji": "🚗"},
    {"id": "10", "time": "Last Tuesday", "text": "Hassan went swimming in the sea.", "emoji": "🏊‍♂️"},
    {"id": "11", "time": "Last Thursday", "text": "Fatma went shopping with her mother. She bought some shoes.", "emoji": "🛍️"},
    {"id": "12", "time": "Yesterday afternoon", "text": "Salwa read a book.", "emoji": "📖"},
  ];

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    flutterTts.setLanguage("en-US");
    flutterTts.setSpeechRate(0.4);

    // تحديث مكان التلوين بناءً على تقدم النطق
    flutterTts.setProgressHandler((String text, int start, int end, String word) {
      setState(() {
        _currentWordStart = start;
        _currentWordEnd = end;
        _currentFullText = text;
      });
    });

    // إعادة التلوين للوضع الطبيعي عند انتهاء الجملة
    flutterTts.setCompletionHandler(() {
      setState(() {
        _currentWordStart = null;
        _currentWordEnd = null;
      });
    });
  }

  @override
  void dispose() {
    flutterTts.stop(); // إيقاف النطق فوراً عند مغادرة الصفحة
    super.dispose();
  }

  Future<void> _speak(String text) async {
    await flutterTts.stop();
    setState(() {
      _currentFullText = text;
    });
    await flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("What did they do?", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: lessonData.length,
        itemBuilder: (context, index) {
          final item = lessonData[index];
          // التحقق هل هذه الجملة هي التي تُنطق حالياً؟
          bool isThisPlaying = _currentFullText == item['text'] && _currentWordStart != null;

          return Card(
            elevation: 3,
            margin: const EdgeInsets.only(bottom: 15),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            child: InkWell(
              onTap: () => _speak(item['text']!),
              borderRadius: BorderRadius.circular(15),
              child: Padding(
                padding: const EdgeInsets.all(15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.blue.shade50,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: Colors.blueAccent.withOpacity(0.3)),
                          ),
                          child: Text(
                            item['time']!,
                            style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.blueAccent),
                          ),
                        ),
                        Text(item['emoji']!, style: const TextStyle(fontSize: 24)),
                      ],
                    ),
                    const SizedBox(height: 12),
                    _buildHighlightedText(item['id']!, item['text']!, isThisPlaying),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildHighlightedText(String id, String text, bool isPlaying) {
    if (!isPlaying) {
      return Text(
        "$id. $text",
        style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w500, height: 1.5),
      );
    }

    return RichText(
      text: TextSpan(
        style: const TextStyle(fontSize: 17, color: Colors.black, height: 1.5, fontWeight: FontWeight.w500),
        children: [
          TextSpan(text: "$id. "),
          TextSpan(text: text.substring(0, _currentWordStart)),
          TextSpan(
            text: text.substring(_currentWordStart!, _currentWordEnd),
            style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 19),
          ),
          TextSpan(text: text.substring(_currentWordEnd!)),
        ],
      ),
    );
  }
}