import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class TimSalehLessonPage extends StatefulWidget {
  final Color themeColor;
  const TimSalehLessonPage({super.key, required this.themeColor});

  @override
  State<TimSalehLessonPage> createState() => _TimSalehLessonPageState();
}

class _TimSalehLessonPageState extends State<TimSalehLessonPage> {
  final FlutterTts _flutterTts = FlutterTts();
  
  String? _currentlySpeakingId;
  int? _start, _end;

  final List<Map<String, dynamic>> pairedData = [
    {
      "left": {"id": "A", "person": "Tim", "text": "I live in a house behind the Post Office."},
      "right": {"id": "B", "person": "Saleh", "text": "My house is next to the supermarket."}
    },
    {
      "left": {"id": "C", "person": "Tim", "text": "I have got two brothers and one sister."},
      "right": {"id": "D", "person": "Saleh", "text": "I have got one brother and two sisters."}
    },
    {
      "left": {"id": "E", "person": "Tim", "text": "I like listening to cassettes."},
      "right": {"id": "F", "person": "Saleh", "text": "My favourite pastime is playing football."}
    },
    {
      "left": {"id": "G", "person": "Tim", "text": "My family goes to the park every Thursday."},
      "right": {"id": "H", "person": "Saleh", "text": "We go to the beach every Thursday."}
    },
  ];

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.4);

    _flutterTts.setProgressHandler((String text, int start, int end, String word) {
      // التأكد من أن الواجهة لا تزال موجودة قبل تحديث الحالة
      if (mounted) {
        setState(() {
          _start = start;
          _end = end;
        });
      }
    });

    _flutterTts.setCompletionHandler(() {
      if (mounted) {
        setState(() {
          _currentlySpeakingId = null;
          _start = null;
          _end = null;
        });
      }
    });
    
    _flutterTts.setErrorHandler((msg) {
      if (mounted) {
        setState(() {
          _currentlySpeakingId = null;
        });
      }
    });
  }

  void _speak(String id, String text) async {
    await _flutterTts.stop();
    setState(() {
      _currentlySpeakingId = id;
      _start = 0; // إعادة التعيين لتبدأ من أول النص
      _end = 0;
    });
    await _flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Tim and Saleh", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: widget.themeColor,
        elevation: 0,
      ),
      body: Column(
        children: [
          _buildHeader(),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(10),
              itemCount: pairedData.length,
              itemBuilder: (context, index) {
                final pair = pairedData[index];
                return IntrinsicHeight(
                  child: Row(
                    children: [
                      Expanded(child: _buildSpeechBubble(pair['left'], Colors.blue)),
                      const VerticalDivider(width: 1, thickness: 1, color: Colors.black12),
                      Expanded(child: _buildSpeechBubble(pair['right'], Colors.orange)),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 15),
      decoration: BoxDecoration(
        color: widget.themeColor.withOpacity(0.1),
        border: Border(bottom: BorderSide(color: widget.themeColor.withOpacity(0.2))),
      ),
      child: Row(
        children: [
          _buildHeaderAvatar("TIM", Colors.blue),
          _buildHeaderAvatar("SALEH", Colors.orange),
        ],
      ),
    );
  }

  Widget _buildHeaderAvatar(String name, Color color) {
    return Expanded(
      child: Column(
        children: [
          CircleAvatar(backgroundColor: color, radius: 25, child: const Icon(Icons.person, color: Colors.white)),
          const SizedBox(height: 5),
          Text(name, style: TextStyle(fontWeight: FontWeight.bold, color: color, fontSize: 16)),
        ],
      ),
    );
  }

  Widget _buildSpeechBubble(Map<String, dynamic> data, Color color) {
    bool isSpeaking = _currentlySpeakingId == data['id'];
    
    return GestureDetector(
      onTap: () => _speak(data['id'], data['text']),
      child: Container(
        margin: const EdgeInsets.all(8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isSpeaking ? Colors.yellow.withOpacity(0.2) : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSpeaking ? Colors.red : color.withOpacity(0.3),
            width: isSpeaking ? 2 : 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(data['id'], style: TextStyle(color: color, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            _buildSafeHighlightedText(data['text'], isSpeaking),
          ],
        ),
      ),
    );
  }

  // الدالة المنقذة من الخطأ "Safe Highlight"
  Widget _buildSafeHighlightedText(String text, bool isSpeaking) {
    if (!isSpeaking || _start == null || _end == null) {
      return Text(text, style: const TextStyle(fontSize: 15, height: 1.4));
    }

    // تصحيح الحدود برمجياً لتجنب RangeError
    int safeStart = _start!.clamp(0, text.length);
    int safeEnd = _end!.clamp(0, text.length);

    // التأكد من أن البداية ليست أكبر من النهاية بعد الـ clamp
    if (safeStart > safeEnd) safeStart = safeEnd;

    return RichText(
      text: TextSpan(
        style: const TextStyle(fontSize: 15, height: 1.4, color: Colors.black),
        children: [
          TextSpan(text: text.substring(0, safeStart)),
          TextSpan(
            text: text.substring(safeStart, safeEnd),
            style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 17),
          ),
          TextSpan(text: text.substring(safeEnd)),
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