import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class WereYouYesterdayLesson extends StatefulWidget {
  const WereYouYesterdayLesson({super.key});

  @override
  State<WereYouYesterdayLesson> createState() => _WereYouYesterdayLessonState();
}

class _WereYouYesterdayLessonState extends State<WereYouYesterdayLesson> {
  final FlutterTts _flutterTts = FlutterTts();
  String? _currentWord;
  String? _activeText; // لتحديد أي سطر يتم قراءته حالياً

  final List<Map<String, String>> _places = [
    {"en": "at the beach.", "ar": "في الشاطئ"},
    {"en": "at the supermarket.", "ar": "في السوبر ماركت"},
    {"en": "at a friend's house.", "ar": "في منزل صديق"},
    {"en": "in the park.", "ar": "في الحديقة"},
    {"en": "at home.", "ar": "في المنزل"},
  ];

  final List<Map<String, String>> _activities = [
    {"en": "I talked to my friend.", "ar": "تحدثت مع صديقي"},
    {"en": "I phoned my friend.", "ar": "اتصلت بصديقي"},
    {"en": "I bought some fruit.", "ar": "اشتريت بعض الفاكهة"},
    {"en": "I bought some rice.", "ar": "اشتريت بعض الارز"},
    {"en": "I listened to cassettes.", "ar": "لقد استمعت الى الكاسيت  "},
    {"en": "I listened to the radio.", "ar": "لقد استمعت الى الراديو  "},
    {"en": "I helped my father.", "ar": "ساعدت والدي"},
    {"en": "I helped my mother.", "ar": "ساعدت امي"},
    {"en": "I played football.", "ar": "لعبت كرة القدم"},
    {"en": "I watched TV.", "ar": "شاهدت التلفاز"},
    {"en": "I read a book .", "ar": " قرأت الكتاب "},
    {"en": "I did my homework.", "ar": "حللت واجبي"},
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
      setState(() {
        _activeText = text; 
        _currentWord = word.toLowerCase().replaceAll(RegExp(r'[^\w]'), '');
      });
    });
    _flutterTts.setCompletionHandler(() {
      setState(() {
        _currentWord = null;
        _activeText = null;
      });
    });
  }

  Future<void> _speak(String text) async {
    await _flutterTts.stop();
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
      backgroundColor: const Color(0xFFF3E5F5),
      appBar: AppBar(
        title: const Text("Where were you?", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
        child: Column(
          children: [
            _buildConversationSection(
              leftEmoji: "👦",
              rightEmoji: "🙋‍♂️",
              leftBubble: "Where were you yesterday?",
              rightBubble: "I was in the park.",
              boxTitle: "I was",
              items: _places,
              isPlace: true,
            ),
            const SizedBox(height: 40),
            const Divider(color: Colors.deepPurpleAccent, thickness: 1, indent: 100, endIndent: 100),
            const SizedBox(height: 40),
            _buildConversationSection(
              leftEmoji: "👨‍💼",
              rightEmoji: "👦",
              leftBubble: "What did you do?",
              rightBubble: "I played football.",
              boxTitle: "",
              items: _activities,
              isPlace: false,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildConversationSection({
    required String leftEmoji,
    required String rightEmoji,
    required String leftBubble,
    required String rightBubble,
    required String boxTitle,
    required List<Map<String, String>> items,
    required bool isPlace,
  }) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            _buildChatBubble(leftEmoji, leftBubble),
            _buildChatBubble(rightEmoji, rightBubble),
          ],
        ),
        const SizedBox(height: 25),
        // تصغير عرض الصندوق ليصبح متناسقاً
        SizedBox(
          width: MediaQuery.of(context).size.width * 0.85, 
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFFFE0B2),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.orange.shade700, width: 2),
            ),
            child: Column(
              children: items.map((item) {
                String fullText = isPlace ? "$boxTitle ${item['en']}" : item['en']!;
                bool isCurrentlyPlaying = _activeText == fullText;

                return GestureDetector(
                  onTap: () => _speak(fullText),
                  child: Container(
                    width: double.infinity,
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
                    decoration: BoxDecoration(
                      // تلوين الخلفية بشكل خفيف عند تفعيل السطر
                      color: isCurrentlyPlaying ? Colors.white.withOpacity(0.5) : Colors.transparent,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      children: [
                        RichText(
                          textAlign: TextAlign.center,
                          text: TextSpan(
                            children: _getHighlightedSpans(fullText, isCurrentlyPlaying),
                            style: const TextStyle(fontSize: 17, color: Colors.black, fontWeight: FontWeight.w600),
                          ),
                        ),
                        Text(
                          item['ar']!,
                          style: TextStyle(fontSize: 12, color: Colors.black.withOpacity(0.3)),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildChatBubble(String emoji, String text) {
    bool isCurrentlyPlaying = _activeText == text;
    return SizedBox(
      width: MediaQuery.of(context).size.width * 0.42,
      child: Column(
        children: [
          GestureDetector(
            onTap: () => _speak(text),
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                border: Border.all(
                  color: isCurrentlyPlaying ? Colors.orange : Colors.deepPurple.shade100, 
                  width: 1.5
                ),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 4)],
              ),
              child: RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  children: _getHighlightedSpans(text, isCurrentlyPlaying),
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Colors.black),
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(emoji, style: const TextStyle(fontSize: 45)),
        ],
      ),
    );
  }

  List<TextSpan> _getHighlightedSpans(String text, bool isParentActive) {
    List<TextSpan> spans = [];
    List<String> words = text.split(" ");
    for (String word in words) {
      String cleanWord = word.toLowerCase().replaceAll(RegExp(r'[^\w]'), '');
      // تلوين الكلمة فقط إذا كان هذا السطر هو الذي يتم قراءته حالياً
      bool isHighlighted = isParentActive && cleanWord == _currentWord;

      spans.add(TextSpan(
        text: "$word ",
        style: TextStyle(
          color: isHighlighted ? Colors.red : Colors.black,
          backgroundColor: isHighlighted ? Colors.yellow.withOpacity(0.4) : Colors.transparent,
        ),
      ));
    }
    return spans;
  }
}