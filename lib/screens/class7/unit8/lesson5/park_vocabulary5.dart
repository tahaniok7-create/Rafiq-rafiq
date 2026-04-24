import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class ParkVocabulary5 extends StatefulWidget {
  const ParkVocabulary5({super.key});

  @override
  State<ParkVocabulary5> createState() => _ParkVocabulary5State();
}

class _ParkVocabulary5State extends State<ParkVocabulary5> {
  final FlutterTts _flutterTts = FlutterTts();
  int? _activeStoryIndex;

  final List<Map<String, dynamic>> _stories = [
    {
      "title": "Beach Adventure",
      "icon": Icons.beach_access_rounded,
      "color": Colors.orange,
      "gradient": [const Color(0xFFFF9800), const Color(0xFFFFB74D)],
      "dialogue": [
        {"en": "A: Let's go to the beach today.", "ar": "أ: لنذهب إلى الشاطئ اليوم."},
        {"en": "B: No, we went to the beach last Friday.", "ar": "ب: لا، ذهبنا إلى الشاطئ الجمعة الماضية."},
        {"en": "A: Well, let's swim in the pool then.", "ar": "أ: حسناً، لنسبح في المسبح إذاً."},
        {"en": "B: That's a good idea! Let's go.", "ar": "ب: هذه فكرة جيدة! لنذهب."},
      ],
    },
    {
      "title": "Zoo Visit",
      "icon": Icons.pets_rounded,
      "color": Colors.green,
      "gradient": [const Color(0xFF4CAF50), const Color(0xFF81C784)],
      "dialogue": [
        {"en": "A: Let's go to the zoo to see the lions.", "ar": "أ: لنذهب لحديقة الحيوان لنرى الأسود."},
        {"en": "B: No, we visited the zoo yesterday morning.", "ar": "ب: لا، زرنا الحديقة صباح أمس."},
        {"en": "A: How about going to the farm?", "ar": "أ: ماذا عن الذهاب إلى المزرعة؟"},
        {"en": "B: OK, I like the farm. Let's go.", "ar": "ب: حسناً، أنا أحب المزرعة. لنذهب."},
      ],
    },
    {
      "title": "Restaurant Night",
      "icon": Icons.restaurant_rounded,
      "color": Colors.red,
      "gradient": [const Color(0xFFF44336), const Color(0xFFE57373)],
      "dialogue": [
        {"en": "A: Let's eat pizza at the restaurant.", "ar": "أ: لنأكل البيتزا في المطعم."},
        {"en": "B: No, we ate at the restaurant two days ago.", "ar": "ب: لا، أكلنا في المطعم قبل يومين."},
        {"en": "A: Let's cook some pasta at home then.", "ar": "أ: لنطبخ المعكرونة في المنزل إذاً."},
        {"en": "B: Fine, I will help you. Let's do it.", "ar": "ب: جيد، سأساعدك. لنفعل ذلك."},
      ],
    },
    {
      "title": "Mountain Trip",
      "icon": Icons.terrain_rounded,
      "color": Colors.blueGrey,
      "gradient": [const Color(0xFF607D8B), const Color(0xFF90A4AE)],
      "dialogue": [
        {"en": "A: Let's climb the mountains this afternoon.", "ar": "أ: لنصعد الجبال بعد ظهر اليوم."},
        {"en": "B: No, we climbed the mountains last month.", "ar": "ب: لا، صعدنا الجبال الشهر الماضي."},
        {"en": "A: Let's walk by the river instead.", "ar": "أ: لنتمشى بجانب النهر بدلاً من ذلك."},
        {"en": "B: OK, the river is very beautiful. Let's walk.", "ar": "ب: حسناً، النهر جميل جداً. لنتمشى."},
      ],
    },
    {
      "title": "Theme Park Fun",
      "icon": Icons.attractions_rounded,
      "color": Colors.purple,
      "gradient": [const Color(0xFF9C27B0), const Color(0xFFBA68C8)],
      "dialogue": [
        {"en": "A: Let's go to the theme park now.", "ar": "أ: لنذهب إلى مدينة الألعاب الآن."},
        {"en": "B: No, we went to the theme park last weekend.", "ar": "ب: لا، ذهبنا لمدينة الألعاب نهاية الأسبوع الماضي."},
        {"en": "A: Let's play a video game at home.", "ar": "أ: لنلعب ألعاب الفيديو في المنزل."},
        {"en": "B: Great! I love video games. Let's play.", "ar": "ب: رائع! أنا أحب ألعاب الفيديو. لنلعب."},
      ],
    },
  ];

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.45);
    _flutterTts.setCompletionHandler(() => setState(() => _activeStoryIndex = null));
  }

  Future<void> _speak(List<dynamic> dialogue, int index) async {
    await _flutterTts.stop();
    setState(() => _activeStoryIndex = index);
    String fullText = dialogue.map((e) => e['en']).join(" ");
    await _flutterTts.speak(fullText);
  }

  @override
  void dispose() {
    _flutterTts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F2F5),
      appBar: AppBar(
        elevation: 0,
        title: const Text("Chat & Learn", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        centerTitle: true,
        backgroundColor: const Color(0xFF1A237E),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        itemCount: _stories.length,
        itemBuilder: (context, index) {
          final story = _stories[index];
          bool isActive = _activeStoryIndex == index;

          return GestureDetector(
            onTap: () => _speak(story['dialogue'], index),
            child: AnimatedScale(
              scale: isActive ? 1.02 : 1.0,
              duration: const Duration(milliseconds: 300),
              child: Container(
                margin: const EdgeInsets.only(bottom: 25),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(
                      color: isActive ? story['color'].withOpacity(0.4) : Colors.black12,
                      blurRadius: 15,
                      offset: const Offset(0, 10),
                    )
                  ],
                ),
                child: Column(
                  children: [
                    // رأس الكرت (Header)
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(colors: story['gradient']),
                        borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
                      ),
                      child: Row(
                        children: [
                          Icon(story['icon'], color: Colors.white),
                          const SizedBox(width: 10),
                          Text(
                            story['title'],
                            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),
                          ),
                          const Spacer(),
                          if (isActive)
                            const Icon(Icons.volume_up, color: Colors.white),
                        ],
                      ),
                    ),
                    // محتوى المحادثة
                    Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        children: List.generate(story['dialogue'].length, (i) {
                          bool isA = story['dialogue'][i]['en'].startsWith("A:");
                          return Align(
                            alignment: isA ? Alignment.centerLeft : Alignment.centerRight,
                            child: Container(
                              margin: const EdgeInsets.symmetric(vertical: 6),
                              padding: const EdgeInsets.all(12),
                              constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.7),
                              decoration: BoxDecoration(
                                color: isA ? Colors.blue.shade50 : Colors.grey.shade100,
                                borderRadius: BorderRadius.only(
                                  topLeft: const Radius.circular(15),
                                  topRight: const Radius.circular(15),
                                  bottomLeft: isA ? Radius.zero : const Radius.circular(15),
                                  bottomRight: isA ? const Radius.circular(15) : Radius.zero,
                                ),
                              ),
                              child: Column(
                                crossAxisAlignment: isA ? CrossAxisAlignment.start : CrossAxisAlignment.end,
                                children: [
                                  Text(
                                    story['dialogue'][i]['en'],
                                    style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                      color: isA ? Colors.blue.shade900 : Colors.black87,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    story['dialogue'][i]['ar'],
                                    textDirection: TextDirection.rtl,
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.grey.shade600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}