import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class SalwaHomework7 extends StatefulWidget {
  const SalwaHomework7({super.key});

  @override
  State<SalwaHomework7> createState() => _SalwaHomework7State();
}

class _SalwaHomework7State extends State<SalwaHomework7> {
  final FlutterTts _flutterTts = FlutterTts();

  final List<Map<String, String>> punctuationGuide = [
    {
      "symbol": ".",
      "name": "Full Stop",
      "tr": "النقطة",
      "usageEn": "Ends a thought.",
      "usageAr": "تنهي الفكرة.",
      "ex": "I am learning English.",
      "exTr": "أنا أتعلم الإنجليزية."
    },
    {
      "symbol": ",",
      "name": "Comma",
      "tr": "الفاصلة",
      "usageEn": "Separates items.",
      "usageAr": "تفصل بين العناصر.",
      "ex": "I bought apples, oranges, and bananas.",
      "exTr": "اشتريت تفاحاً، وبرتقالاً، وموزاً."
    },
    {
      "symbol": "?",
      "name": "Question Mark",
      "tr": "علامة الاستفهام",
      "usageEn": "Indicates a query.",
      "usageAr": "تشير إلى سؤال.",
      "ex": "Where are you from?",
      "exTr": "من أين أنت؟"
    },
    {
      "symbol": "!",
      "name": "Exclamation Mark",
      "tr": "علامة التعجب",
      "usageEn": "Shows emotion.",
      "usageAr": "تظهر المشاعر.",
      "ex": "What a beautiful day!",
      "exTr": "يا له من يوم جميل!"
    },
    {
      "symbol": ":",
      "name": "Colons",
      "tr": "النقطتان",
      "usageEn": "Introduces lists.",
      "usageAr": "تقدم القوائم.",
      "ex": "You need: pen and paper.",
      "exTr": "تحتاج إلى: قلم وورق."
    },
    {
      "symbol": ";",
      "name": "Semicolon",
      "tr": "الفاصلة المنقوطة",
      "usageEn": "Links thoughts.",
      "usageAr": "تربط الأفكار.",
      "ex": "I like tea; he likes coffee.",
      "exTr": "أنا أحب الشاي؛ هو يحب القهوة."
    },
    {
      "symbol": "'",
      "name": "Apostrophe",
      "tr": "الفاصلة العليا",
      "usageEn": "Shows ownership.",
      "usageAr": "تظهر الملكية.",
      "ex": "This is Sarah’s book.",
      "exTr": "هذا كتاب سارة."
    },
    {
      "symbol": "\"",
      "name": "Quotation Marks",
      "tr": "علامات التنصيص",
      "usageEn": "Marks speech.",
      "usageAr": "تميز الكلام.",
      "ex": "He said, \"Hello!\"",
      "exTr": "قال: \"مرحباً!\"."
    },
    {
      "symbol": "-",
      "name": "Hyphen",
      "tr": "الوصلة",
      "usageEn": "Connects words.",
      "usageAr": "تربط الكلمات.",
      "ex": "A well-known writer.",
      "exTr": "كاتب معروف."
    },
    {
      "symbol": "( )",
      "name": "Parentheses",
      "tr": "القوسان",
      "usageEn": "Adds extra info.",
      "usageAr": "تضيف معلومات.",
      "ex": "He arrived (as usual).",
      "exTr": "وصل (كالعادة)."
    },
  ];

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setPitch(1.1);
    _flutterTts.setSpeechRate(0.4);
  }

  Future<void> _speak(Map<String, String> data) async {
    await _flutterTts.stop();
    String textToSpeak = "${data['name']}. Usage: ${data['usageEn']}. Example: ${data['ex']}";
    await _flutterTts.speak(textToSpeak);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 150.0,
            floating: false,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              centerTitle: true,
              title: const Text("Punctuation Mastery", 
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF6C5CE7), Color(0xFFA29BFE)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                // تم تصحيح اسم الأيقونة هنا من MenuBook إلى menu_book
                child: Icon(Icons.menu_book, size: 80, color: Colors.white.withOpacity(0.2)),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) => _buildPunctuationCard(punctuationGuide[index]),
                childCount: punctuationGuide.length,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPunctuationCard(Map<String, String> data) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.indigo.withOpacity(0.08),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () => _speak(data),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        height: 50,
                        width: 50,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(colors: [Colors.deepPurple.shade400, Colors.deepPurple.shade200]),
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Center(
                          child: Text(data['symbol']!, 
                            style: const TextStyle(fontSize: 22, color: Colors.white, fontWeight: FontWeight.bold)),
                        ),
                      ),
                      const SizedBox(width: 15),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(data['name']!, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
                            Text(data['tr']!, style: TextStyle(fontSize: 13, color: Colors.deepPurple.withOpacity(0.5))),
                          ],
                        ),
                      ),
                      const Icon(Icons.play_circle_fill, color: Color(0xFF6C5CE7), size: 30),
                    ],
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 12),
                    child: Divider(height: 1, thickness: 0.5),
                  ),
                  Wrap(
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      const Icon(Icons.info_outline, size: 14, color: Colors.blueGrey),
                      const SizedBox(width: 5),
                      Text("${data['usageEn']} | ", style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.blueGrey)),
                      Text(data['usageAr']!, style: const TextStyle(fontSize: 12, color: Colors.blueGrey)),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF8F9FE),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.indigo.withOpacity(0.05)),
                    ),
                    child: Row(
                      children: [
                        const Text("Ex: ", style: TextStyle(color: Color(0xFF6C5CE7), fontWeight: FontWeight.bold, fontSize: 13)),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(data['ex']!, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
                              Text(data['exTr']!, style: TextStyle(fontSize: 12, color: Colors.grey.withOpacity(0.4))),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _flutterTts.stop();
    super.dispose();
  }
}