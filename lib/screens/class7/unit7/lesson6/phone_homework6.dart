import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class PhoneHomework6 extends StatefulWidget {
  const PhoneHomework6({super.key});

  @override
  State<PhoneHomework6> createState() => _PhoneHomework6State();
}

class _PhoneHomework6State extends State<PhoneHomework6> {
  final FlutterTts _flutterTts = FlutterTts();
  String? _currentlySpeakingId;
  int? _start, _end;

  // تعريف بيانات الصور والجمل المرتبطة بها بناءً على التمرين
  final List<Map<String, String>> _activities = [
    {"id": "1a", "label": "1-A", "text": "Sam is buying bananas.", "emoji": "🍌"},
    {"id": "1b", "label": "1-B", "text": "Sam is buying bread.", "emoji": "🍞"},
    {"id": "1c", "label": "1-C", "text": "Sam is buying meat.", "emoji": "🥩"},
    {"id": "2a", "label": "2-A", "text": "Sam is washing his hair.", "emoji": "🧼"},
    {"id": "2b", "label": "2-B", "text": "Sam is brushing his teeth.", "emoji": "🪥"},
    {"id": "2c", "label": "2-C", "text": "Sam is washing his face.", "emoji": "💦"},
    {"id": "3a", "label": "3-A", "text": "Sam is sitting on the sofa.", "emoji": "🛋️"},
    {"id": "3b", "label": "3-B", "text": "Sam is sitting on the rug.", "emoji": "🧶"},
    {"id": "3c", "label": "3-C", "text": "Sam is sitting on the armchair.", "emoji": "🪑"},
    {"id": "4a", "label": "4-A", "text": "Sam is watching TV.", "emoji": "📺"},
    {"id": "4b", "label": "4-B", "text": "Sam is singing a song.", "emoji": "🎶"},
    {"id": "4c", "label": "4-C", "text": "Sam is reading a book.", "emoji": "📖"},
    {"id": "5a", "label": "5-A", "text": "Sam is sleeping on the grass.", "emoji": "🌱"},
    {"id": "5b", "label": "5-B", "text": "Sam is playing football.", "emoji": "⚽"},
    {"id": "5c", "label": "5-C", "text": "Sam is swimming in the sea.", "emoji": "🌊"},
    {"id": "6a", "label": "6-A", "text": "Sam is riding a bicycle.", "emoji": "🚲"},
    {"id": "6b", "label": "6-B", "text": "Sam is looking at the fruit.", "emoji": "🍎"},
    {"id": "6c", "label": "6-C", "text": "Sam is talking to a man.", "emoji": "👨‍💼"},
  ];

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.4);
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
    await _flutterTts.stop();
    setState(() {
      _currentlySpeakingId = id;
    });
    await _flutterTts.speak(text);
  }

  @override
  void dispose() {
    _flutterTts.stop(); // توقف الصوت عند الخروج ✅
    super.dispose();
  }

  Widget _buildHighlightedText(String id, String text) {
    if (_currentlySpeakingId != id || _start == null || _end == null) {
      return Text(text, textAlign: TextAlign.center, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold));
    }
    return RichText(
      textAlign: TextAlign.center,
      text: TextSpan(
        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.black),
        children: [
          TextSpan(text: text.substring(0, _start)),
          TextSpan(
            text: text.substring(_start!, _end!),
            style: const TextStyle(color: Colors.red, backgroundColor: Colors.yellowAccent),
          ),
          TextSpan(text: text.substring(_end!)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Homework - What is Sam doing?"),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(15.0),
            child: Text(
              "7.10 Listen and do.\nClick on any picture to hear the sentence!",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.indigo),
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(10),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3, // 3 أعمدة (A, B, C) كما في الصورة
                childAspectRatio: 0.8,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
              itemCount: _activities.length,
              itemBuilder: (context, index) {
                final item = _activities[index];
                bool isSelected = _currentlySpeakingId == item['id'];

                return GestureDetector(
                  onTap: () => _speak(item['id']!, item['text']!),
                  child: Container(
                    decoration: BoxDecoration(
                      color: isSelected ? Colors.blue.shade50 : Colors.white,
                      border: Border.all(color: isSelected ? Colors.blue : Colors.grey.shade300, width: 2),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(item['label']!, style: const TextStyle(fontSize: 12, color: Colors.grey)),
                        const SizedBox(height: 5),
                        // هنا نضع الإيموجي أو الصورة
                        Text(item['emoji']!, style: const TextStyle(fontSize: 40)),
                        const SizedBox(height: 5),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          child: _buildHighlightedText(item['id']!, item['text']!),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const Padding(
            padding: EdgeInsets.all(10.0),
            child: Text("Page 65", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey)),
          ),
        ],
      ),
    );
  }
}