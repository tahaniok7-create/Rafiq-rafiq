import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class BillLessonPage extends StatefulWidget {
  final Color themeColor;
  const BillLessonPage({super.key, this.themeColor = Colors.blue});

  @override
  State<BillLessonPage> createState() => _BillLessonPageState();
}

class _BillLessonPageState extends State<BillLessonPage> {
  final FlutterTts flutterTts = FlutterTts();
  
  int? start, end;
  String activeText = "";

  final List<Map<String, String>> dialogue = [
    {"speaker": "Tom", "text": "What's your name?"},
    {"speaker": "Bill", "text": "Bill. B-i-l-l."},
    {"speaker": "Tom", "text": "How old are you?"},
    {"speaker": "Bill", "text": "Thirteen."},
    {"speaker": "Tom", "text": "Where are you from?"},
    {"speaker": "Bill", "text": "I'm from England."},
    {"speaker": "Tom", "text": "How many brothers have you got?"},
    {"speaker": "Bill", "text": "One."},
    {"speaker": "Tom", "text": "How many sisters have you got?"},
    {"speaker": "Bill", "text": "Two."},
    {"speaker": "Tom", "text": "What do you do after school?"},
    {"speaker": "Bill", "text": "I watch TV and I go swimming every Tuesday."},
    {"speaker": "Tom", "text": "Do you play football?"},
    {"speaker": "Bill", "text": "No, I don't."},
  ];

  @override
  void initState() {
    super.initState();
    _setupTts();
  }

  void _setupTts() {
    flutterTts.setLanguage("en-US");
    flutterTts.setSpeechRate(0.4);
    
    flutterTts.setProgressHandler((text, start, end, word) {
      setState(() {
        activeText = text;
        this.start = start;
        this.end = end;
      });
    });

    flutterTts.setCompletionHandler(() {
      setState(() {
        start = null;
        end = null;
        activeText = "";
      });
    });
  }

  Future<void> _speak(String text) async {
    await flutterTts.stop();
    await flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text("Lesson: Bill", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: widget.themeColor,
        elevation: 0,
      ),
      body: Column(
        children: [
          _buildHeaderIcon(), // تم تغيير اسم الدالة لتتناسب مع التعديل
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(15),
              itemCount: dialogue.length,
              itemBuilder: (context, index) {
                final item = dialogue[index];
                bool isTom = item['speaker'] == "Tom";
                return _buildDialogueBubble(item['speaker']!, item['text']!, isTom);
              },
            ),
          ),
        ],
      ),
    );
  }

  // ✅ تم استبدال الصورة بأيقونة مستخدم لشخصين (حوار)
  Widget _buildHeaderIcon() {
    return Container(
      height: 180, // قمنا بتقليل الارتفاع قليلاً ليتناسب مع الأيقونة
      width: double.infinity,
      margin: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 10)],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // أيقونة المستخدم الأول (إلى اليسار قليلاً)
          Positioned(
            left: 80,
            child: Icon(
              Icons.account_circle,
              size: 100,
              color: widget.themeColor.withOpacity(0.5),
            ),
          ),
          // أيقونة المستخدم الثاني (إلى اليمين قليلاً ومع إزاحة للأسفل)
          Positioned(
            right: 80,
            bottom: 30,
            child: Icon(
              Icons.account_circle,
              size: 100,
              color: widget.themeColor,
            ),
          ),
          // أيقونة فقاعة حوار صغيرة لتوضيح الفكرة
          Positioned(
            top: 40,
            child: Icon(
              Icons.chat_bubble_outline,
              size: 40,
              color: widget.themeColor.withOpacity(0.7),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDialogueBubble(String speaker, String text, bool isTom) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: isTom ? MainAxisAlignment.start : MainAxisAlignment.end,
        children: [
          if (isTom) _avatar(speaker, widget.themeColor.withOpacity(0.7)), // استخدام لون السمة لتوم
          const SizedBox(width: 10),
          Flexible(
            child: GestureDetector(
              onTap: () => _speak(text),
              child: Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: isTom ? widget.themeColor.withOpacity(0.3) : Colors.green.withOpacity(0.3)),
                ),
                child: RichText(
                  text: TextSpan(
                    children: _getHighlightedText(text),
                    style: const TextStyle(fontSize: 17, color: Colors.black87, height: 1.4, fontWeight: FontWeight.w500),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          if (!isTom) _avatar(speaker, Colors.green), // إبقاء اللون الأخضر لبيل
        ],
      ),
    );
  }

  Widget _avatar(String name, Color color) {
    return CircleAvatar(
      backgroundColor: color,
      child: Text(name[0], style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
    );
  }

  List<TextSpan> _getHighlightedText(String text) {
    if (activeText == text && start != null && end != null) {
      return [
        TextSpan(text: text.substring(0, start)),
        TextSpan(
          text: text.substring(start!, end!),
          style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
        ),
        TextSpan(text: text.substring(end!)),
      ];
    }
    return [TextSpan(text: text)];
  }
}