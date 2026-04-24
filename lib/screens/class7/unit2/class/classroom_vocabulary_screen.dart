import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class ClassroomVocabularyScreen extends StatefulWidget {
  const ClassroomVocabularyScreen({super.key});

  @override
  State<ClassroomVocabularyScreen> createState() => _ClassroomVocabularyScreenState();
}

class _ClassroomVocabularyScreenState extends State<ClassroomVocabularyScreen> {
  final FlutterTts _tts = FlutterTts();
  String? _currentlySpokenText; // النص الذي يتم نطقه حالياً (شرح أو جملة)
  int _currentWordStart = 0;
  int _currentWordEnd = 0;

  final List<Map<String, dynamic>> _prepositionsData = [
    {
      "p": "at",
      "usageEn": "Used for specific points, small places, and exact time.",
      "usageAr": "تستخدم للنقاط المحددة، الأماكن الصغيرة، والوقت المحدد.",
      "sentences": [
        {"en": "I am at school.", "ar": "أنا في المدرسة."},
        {"en": "Meet me at 5:00.", "ar": "قابلني في الساعة الخامسة."},
        {"en": "He stands at the gate.", "ar": "إنه يقف عند البوابة."}
      ]
    },
    {
      "p": "on",
      "usageEn": "Used for surfaces, days of the week, and specific dates.",
      "usageAr": "تستخدم للأسطح، وأيام الأسبوع، والتاريخ المحدد.",
      "sentences": [
        {"en": "The book is on the desk.", "ar": "الكتاب على المكتب."},
        {"en": "We play on Monday.", "ar": "نلعب يوم الاثنين."},
        {"en": "Sit on the chair.", "ar": "اجلس على الكرسي."}
      ]
    },
    {
      "p": "in",
      "usageEn": "Used for enclosed spaces, cities, countries, months, and years.",
      "usageAr": "تستخدم للأماكن المغلقة، المدن، الدول، الشهور، والسنوات.",
      "sentences": [
        {"en": "The keys are in the box.", "ar": "المفاتيح في الصندوق."},
        {"en": "It rains in January.", "ar": "تمطر في يناير."},
        {"en": "Birds fly in the sky.", "ar": "الطيور تطير في السماء."}
      ]
    },
    {
      "p": "since",
      "usageEn": "Used to show the starting point of a period of time.",
      "usageAr": "تستخدم لتحديد نقطة بداية زمنية (منذ وقت معين).",
      "sentences": [
        {"en": "I am here since 9:00.", "ar": "أنا هنا منذ الساعة التاسعة."},
        {"en": "She is happy since May.", "ar": "هي سعيدة منذ شهر مايو."},
        {"en": "He works since morning.", "ar": "هو يعمل منذ الصباح."}
      ]
    },
    {
      "p": "for",
      "usageEn": "Used to show a specific period or duration of time.",
      "usageAr": "تستخدم للتعبير عن مدة زمنية محددة (لمدة كذا).",
      "sentences": [
        {"en": "Wait for ten minutes.", "ar": "انتظر لمدة عشر دقائق."},
        {"en": "I study for two hours.", "ar": "أذاكر لمدة ساعتين."},
        {"en": "This gift is for you.", "ar": "هذه الهدية لك."}
      ]
    },
    {
      "p": "during",
      "usageEn": "Used to show that an action happened within a period of time.",
      "usageAr": "تستخدم للتعبير عن وقوع حدث أثناء فترة زمنية معينة.",
      "sentences": [
        {"en": "Don't talk during class.", "ar": "لا تتحدث أثناء الحصة."},
        {"en": "I slept during the film.", "ar": "نمت أثناء الفيلم."},
        {"en": "Stay inside during rain.", "ar": "ابقَ في الداخل أثناء المطر."}
      ]
    },
    {
      "p": "until/till",
      "usageEn": "Used to show an action continuing up to a specific time.",
      "usageAr": "تستخدم للتعبير عن استمرار الفعل حتى وقت محدد.",
      "sentences": [
        {"en": "Wait until I come.", "ar": "انتظر حتى آتي."},
        {"en": "Stay till the end.", "ar": "ابقَ حتى النهاية."},
        {"en": "I work until evening.", "ar": "أعمل حتى المساء."}
      ]
    },
    {
      "p": "over",
      "usageEn": "Used to show something is above or covering another thing.",
      "usageAr": "تستخدم للتعبير عن شيء فوق شيء آخر أو يغطيه.",
      "sentences": [
        {"en": "Jump over the wall.", "ar": "اقفز فوق الجدار."},
        {"en": "A bridge over the river.", "ar": "جسر فوق النهر."},
        {"en": "The bird is over the tree.", "ar": "الطائر فوق الشجرة."}
      ]
    },
    {
      "p": "between",
      "usageEn": "Used when something is in the middle of two things or people.",
      "usageAr": "تستخدم عند الحديث عن شيء يقع وسط شيئين أو شخصين.",
      "sentences": [
        {"en": "Sit between your friends.", "ar": "اجلس بين أصدقائك."},
        {"en": "B is between A and C.", "ar": "حرف B بين A و C."},
        {"en": "Divide it between two.", "ar": "قسمها بين اثنين."}
      ]
    },
    {
      "p": "behind",
      "usageEn": "Used to show a position at the back of something.",
      "usageAr": "تستخدم للتعبير عن مكان يقع في الخلف.",
      "sentences": [
        {"en": "The cat is behind the sofa.", "ar": "القطة خلف الأريكة."},
        {"en": "Don't hide behind the door.", "ar": "لا تختبئ خلف الباب."},
        {"en": "Park behind the car.", "ar": "اركن خلف السيارة."}
      ]
    },
    {
      "p": "in front of",
      "usageEn": "Used to show a position at the face or forward part of something.",
      "usageAr": "تستخدم للتعبير عن مكان يقع في الأمام (عكس behind).",
      "sentences": [
        {"en": "Stand in front of me.", "ar": "قف أمامي."},
        {"en": "The bus is in front of us.", "ar": "الحافلة أمامنا."},
        {"en": "Wait in front of school.", "ar": "انتظر أمام المدرسة."}
      ]
    },
    {
      "p": "next to",
      "usageEn": "Used to show a position very close to or beside something.",
      "usageAr": "تستخدم للتعبير عن القرب الشديد أو الوجود بجانب شيء ما.",
      "sentences": [
        {"en": "Sit next to the window.", "ar": "اجلس بجانب النافذة."},
        {"en": "The bank is next to us.", "ar": "البنك بجوارنا."},
        {"en": "He sits next to me.", "ar": "هو يجلس بجانبي."}
      ]
    },
  ];

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    _tts.setLanguage("en-US");
    _tts.setSpeechRate(0.35);

    _tts.setProgressHandler((String text, int start, int end, String word) {
      if (mounted) {
        setState(() {
          _currentWordStart = start;
          _currentWordEnd = end;
        });
      }
    });

    _tts.setCompletionHandler(() {
      if (mounted) {
        setState(() {
          _currentlySpokenText = null;
          _currentWordStart = 0;
          _currentWordEnd = 0;
        });
      }
    });
  }

  void _speak(String text) async {
    setState(() {
      _currentlySpokenText = text;
      _currentWordStart = 0;
      _currentWordEnd = 0;
    });
    await _tts.stop();
    await _tts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F5F9),
      appBar: AppBar(
        title: const Text("Prepositions Master Class 🎓"),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Column(
        children: [
          _buildHeader(),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              itemCount: _prepositionsData.length,
              itemBuilder: (context, index) => _buildExpansionCard(_prepositionsData[index]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      color: Colors.white,
      child: const Text(
        "Tap English text to hear it word by word!",
        textAlign: TextAlign.center,
        style: TextStyle(fontWeight: FontWeight.bold, color: Colors.teal, fontSize: 13),
      ),
    );
  }

  Widget _buildExpansionCard(Map<String, dynamic> item) {
    return Card(
      elevation: 0.5,
      margin: const EdgeInsets.symmetric(vertical: 4),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: ExpansionTile(
        leading: CircleAvatar(
          backgroundColor: Colors.teal[50],
          child: Text(item['p'][0].toUpperCase(), style: const TextStyle(color: Colors.teal, fontWeight: FontWeight.bold)),
        ),
        title: Text(item['p'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 17, color: Colors.black87)),
        children: [
          // لوحة شرح الاستخدام (الإنجليزية والعربية)
          GestureDetector(
            onTap: () => _speak(item['usageEn']),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
              decoration: BoxDecoration(
                color: Colors.teal.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.teal.withValues(alpha: 0.1))
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.lightbulb, size: 18, color: _currentlySpokenText == item['usageEn'] ? Colors.red : Colors.orange),
                      const SizedBox(width: 8),
                      const Text("Usage Guide:", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.teal, fontSize: 14)),
                    ],
                  ),
                  const SizedBox(height: 5),
                  _buildHighlightableText(item['usageEn'], isUsage: true),
                  const Divider(height: 15),
                  Text(item['usageAr'], style: const TextStyle(fontSize: 13, color: Colors.black54, fontWeight: FontWeight.w500)),
                ],
              ),
            ),
          ),
          // الجمل التعليمية
          ...((item['sentences'] as List<Map<String, String>>).map((data) => _buildSentenceTile(data['en']!, data['ar']!))),
          const SizedBox(height: 10),
        ],
      ),
    );
  }

  Widget _buildHighlightableText(String text, {bool isUsage = false}) {
    bool isBeingSpoken = _currentlySpokenText == text;
    
    return RichText(
      text: TextSpan(
        style: TextStyle(
          fontSize: isUsage ? 14 : 16, 
          color: Colors.black87, 
          fontWeight: isUsage ? FontWeight.w500 : FontWeight.normal,
          fontStyle: isUsage ? FontStyle.italic : FontStyle.normal,
        ),
        children: isBeingSpoken
            ? [
                TextSpan(text: text.substring(0, _currentWordStart)),
                TextSpan(
                  text: text.substring(_currentWordStart, _currentWordEnd),
                  style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold, decoration: TextDecoration.underline),
                ),
                TextSpan(text: text.substring(_currentWordEnd)),
              ]
            : [TextSpan(text: text)],
      ),
    );
  }

  Widget _buildSentenceTile(String en, String ar) {
    bool isBeingSpoken = _currentlySpokenText == en;

    return ListTile(
      onTap: () => _speak(en),
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
      title: _buildHighlightableText(en),
      subtitle: Text(ar, style: TextStyle(fontSize: 13, color: Colors.grey[600])),
      trailing: Icon(Icons.volume_up, color: isBeingSpoken ? Colors.red : Colors.teal[200], size: 20),
    );
  }

  @override
  void dispose() {
    _tts.stop();
    super.dispose();
  }
}