import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class SchoolHomework6 extends StatefulWidget {
  const SchoolHomework6({super.key});

  @override
  State<SchoolHomework6> createState() => _SchoolHomework6State();
}

class _SchoolHomework6State extends State<SchoolHomework6> {
  final FlutterTts _flutterTts = FlutterTts();
  
  // متغيرات لتتبع النص الجاري نطقه وتلوينه
  String? _currentlySpokenSentence;
  int _start = 0;
  int _end = 0;

  // الحل الافتراضي المقترح للواجب (القسم C صفحة 81)
  final List<Map<String, String>> _homeworkAnswers = [
    {"text": "Yesterday, I went to school by bus.", "emoji": "🚌"},
    {"text": "I talked to my friends in the morning.", "emoji": "💬"},
    {"text": "I did my English homework after lunch.", "emoji": "📝"},
    {"text": "I played football with my brother.", "emoji": "⚽"},
    {"text": "I watched a nice program on TV.", "emoji": "📺"},
  ];

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setPitch(1.1);
    _flutterTts.setSpeechRate(0.45);

    // تحديث مكان الكلمة الجاري نطقها مع حماية لمنع الخطأ البرمجي
    _flutterTts.setProgressHandler((String text, int start, int end, String word) {
      if (mounted && _currentlySpokenSentence == text) {
        setState(() {
          _start = start;
          _end = end;
        });
      }
    });

    // إعادة التعيين عند الانتهاء من نطق الجملة
    _flutterTts.setCompletionHandler(() {
      if (mounted) {
        setState(() {
          _currentlySpokenSentence = null;
          _start = 0;
          _end = 0;
        });
      }
    });

    // معالجة الأخطاء لتجنب توقف التطبيق
    _flutterTts.setErrorHandler((msg) {
      if (mounted) {
        setState(() {
          _currentlySpokenSentence = null;
        });
      }
    });
  }

  Future<void> _speak(String text) async {
    await _flutterTts.stop();
    if (mounted) {
      setState(() {
        _currentlySpokenSentence = text;
        _start = 0;
        _end = 0;
      });
    }
    await _flutterTts.speak(text);
  }

  @override
  void dispose() {
    _flutterTts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F4F8),
      appBar: AppBar(
        title: const Text("Homework Section C"),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            const SizedBox(height: 25),
            const Text(
              "PROPOSED ANSWERS (Tap to listen)",
              style: TextStyle(
                letterSpacing: 1.2, 
                fontWeight: FontWeight.w900, 
                fontSize: 12, 
                color: Colors.grey
              ),
            ),
            const SizedBox(height: 15),
            // عرض قائمة الإجابات
            ..._homeworkAnswers.map((answer) => _buildAnswerCard(answer['text']!, answer['emoji']!)),
            const SizedBox(height: 30),
            _buildTip(),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // بناء بطاقة الإجابة مع خاصية التلوين الذكي
  Widget _buildAnswerCard(String text, String emoji) {
    bool isBeingRead = _currentlySpokenSentence == text;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        elevation: isBeingRead ? 4 : 2,
        shadowColor: isBeingRead ? Colors.indigo.withOpacity(0.4) : Colors.black12,
        child: InkWell(
          onTap: () => _speak(text),
          borderRadius: BorderRadius.circular(15),
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Row(
              children: [
                Text(emoji, style: const TextStyle(fontSize: 24)),
                const SizedBox(width: 15),
                Expanded(
                  child: isBeingRead 
                    ? _buildHighlightedText(text) 
                    : Text(
                        text,
                        style: const TextStyle(
                          fontSize: 16, 
                          fontWeight: FontWeight.w500, 
                          color: Color(0xFF2D3748)
                        ),
                      ),
                ),
                Icon(
                  isBeingRead ? Icons.volume_up_rounded : Icons.volume_mute_rounded, 
                  color: isBeingRead ? Colors.indigo : Colors.grey.shade300, 
                  size: 22
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // دالة بناء النص الملون مع فحص الحدود (Range Check) لمنع الكراش
  Widget _buildHighlightedText(String text) {
    int safeStart = _start.clamp(0, text.length);
    int safeEnd = _end.clamp(0, text.length);

    if (safeStart > safeEnd) {
      return Text(text, style: const TextStyle(fontSize: 16, color: Color(0xFF2D3748)));
    }

    return RichText(
      text: TextSpan(
        style: const TextStyle(fontSize: 16, color: Color(0xFF2D3748)),
        children: [
          TextSpan(text: text.substring(0, safeStart)),
          TextSpan(
            text: text.substring(safeStart, safeEnd),
            style: const TextStyle(
              color: Colors.indigo, 
              fontWeight: FontWeight.bold, 
              backgroundColor: Color(0xFFE8EAF6) // خلفية خفيفة للكلمة المنطوقة
            ),
          ),
          TextSpan(text: text.substring(safeEnd)),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.indigo.withOpacity(0.2)),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Write about yourself", 
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.indigo)
          ),
          SizedBox(height: 8),
          Text(
            "What did you do yesterday?", 
            style: TextStyle(fontSize: 18, color: Colors.black54, fontStyle: FontStyle.italic)
          ),
        ],
      ),
    );
  }

  Widget _buildTip() {
    return Center(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.amber.shade100, 
          borderRadius: BorderRadius.circular(20)
        ),
        child: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.lightbulb, color: Colors.amber, size: 20),
            SizedBox(width: 8),
            Text(
              "Tip: Use the past tense (went, played, did)", 
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600)
            ),
          ],
        ),
      ),
    );
  }
}