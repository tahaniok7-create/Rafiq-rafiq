import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class PhoneVocabulary6 extends StatefulWidget {
  const PhoneVocabulary6({super.key});

  @override
  State<PhoneVocabulary6> createState() => _PhoneVocabulary6State();
}

class _PhoneVocabulary6State extends State<PhoneVocabulary6> {
  final FlutterTts _flutterTts = FlutterTts();
  String? _currentlySpeakingId;
  int? _start, _end;

  // 5 قطع مفردات جديدة بأسلوب الدرس
  final List<Map<String, String>> _vocabularyParts = [
    {
      "id": "p1",
      "title": "At the Restaurant",
      "text": "The phone is ringing in the restaurant. Dad is eating pizza. He can't answer now.",
      "translation": "الهاتف يرن في المطعم. الأب يأكل البيتزا. لا يمكنه الرد الآن.",
      "color": "orange"
    },
    {
      "id": "p2",
      "title": "Grandmother's Call",
      "text": "Grandmother is calling. Sara is helping her mother in the kitchen. She is happy.",
      "translation": "الجدة تتصل. سارة تساعد والدتها في المطبخ. إنها سعيدة.",
      "color": "pink"
    },
    {
      "id": "p3",
      "title": "At School",
      "text": "Please turn off your phone at school. The students are reading books in the library.",
      "translation": "من فضلك أطفئ هاتفك في المدرسة. الطلاب يقرأون الكتب في المكتبة.",
      "color": "blue"
    },
    {
      "id": "p4",
      "title": "Lost Phone",
      "text": "Oh no! Where is my phone? It is under the sofa in the living room.",
      "translation": "أوه لا! أين هاتفي؟ إنه تحت الأريكة في غرفة المعيشة.",
      "color": "red"
    },
    {
      "id": "p5",
      "title": "Taking a Photo",
      "text": "Smile! I am taking a photo with my new phone. It has a great camera.",
      "translation": "ابتسم! أنا ألتقط صورة بهاتفي الجديد. لديه كاميرا رائعة.",
      "color": "green"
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
    _flutterTts.setProgressHandler((text, start, end, word) {
      setState(() { _start = start; _end = end; });
    });
    _flutterTts.setCompletionHandler(() {
      setState(() { _currentlySpeakingId = null; _start = null; _end = null; });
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
    _flutterTts.stop();
    super.dispose();
  }

  // بناء النص مع التلوين
  Widget _buildHighlightedText(String id, String text) {
    if (_currentlySpeakingId != id || _start == null || _end == null) {
      return Text(text, style: const TextStyle(fontSize: 18, height: 1.4, fontWeight: FontWeight.w500));
    }
    return RichText(
      text: TextSpan(
        style: const TextStyle(fontSize: 18, height: 1.4, color: Colors.black, fontWeight: FontWeight.w500),
        children: [
          TextSpan(text: text.substring(0, _start)),
          TextSpan(
            text: text.substring(_start!, _end!),
            style: const TextStyle(color: Colors.red, backgroundColor: Colors.yellowAccent, fontWeight: FontWeight.bold),
          ),
          TextSpan(text: text.substring(_end!)),
        ],
      ),
    );
  }

  Color _getColor(String colorName) {
    switch(colorName) {
      case "orange": return Colors.orange;
      case "pink": return Colors.pink;
      case "blue": return Colors.blue;
      case "red": return Colors.red;
      case "green": return Colors.green;
      default: return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F4F8),
      appBar: AppBar(
        title: const Text("Phone Vocabulary Plus"),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(15),
        itemCount: _vocabularyParts.length,
        itemBuilder: (context, index) {
          final part = _vocabularyParts[index];
          final mainColor = _getColor(part['color']!);
          bool isSpeaking = _currentlySpeakingId == part['id'];

          return AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            margin: const EdgeInsets.only(bottom: 20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: isSpeaking ? mainColor : Colors.transparent, width: 2),
              boxShadow: [BoxShadow(color: mainColor.withOpacity(0.1), blurRadius: 10, offset: const Offset(0, 5))],
            ),
            child: Column(
              children: [
                // رأس البطاقة
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                  decoration: BoxDecoration(
                    color: mainColor.withOpacity(0.1),
                    borderRadius: const BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20)),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(part['title']!, style: TextStyle(fontWeight: FontWeight.bold, color: mainColor, fontSize: 16)),
                      Icon(isSpeaking ? Icons.volume_up : Icons.play_circle_outline, color: mainColor),
                    ],
                  ),
                ),
                // محتوى البطاقة
                Padding(
                  padding: const EdgeInsets.all(15),
                  child: InkWell(
                    onTap: () => _speak(part['id']!, part['text']!),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildHighlightedText(part['id']!, part['text']!),
                        const SizedBox(height: 10),
                        // الترجمة الباهتة
                        Text(
                          part['translation']!,
                          style: TextStyle(fontSize: 14, color: Colors.grey.shade400, fontStyle: FontStyle.italic),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}