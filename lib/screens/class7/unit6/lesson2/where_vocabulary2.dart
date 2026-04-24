import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class WhereVocabulary2 extends StatefulWidget {
  const WhereVocabulary2({super.key});

  @override
  State<WhereVocabulary2> createState() => _WhereVocabulary2State();
}

class _WhereVocabulary2State extends State<WhereVocabulary2> {
  final FlutterTts _flutterTts = FlutterTts();

  // قائمة المفردات (30 كلمة كما هي)
  final List<Map<String, String>> atVocab = [
    {"en": "at home", "ar": "في المنزل"},
    {"en": "at school", "ar": "في المدرسة"},
    {"en": "at work", "ar": "في العمل"},
    {"en": "at university", "ar": "في الجامعة"},
    {"en": "at the top", "ar": "في الأعلى"},
    {"en": "at the bottom", "ar": "في الأسفل"},
    {"en": "at the side", "ar": "في الجانب"},
    {"en": "at the reception", "ar": "في الاستقبال"},
    {"en": "at the entrance", "ar": "في المدخل"},
    {"en": "at the exit", "ar": "في المخرج"},
    {"en": "at the airport", "ar": "في المطار"},
    {"en": "at the station", "ar": "في المحطة"},
    {"en": "at the bus stop", "ar": "في موقف الباص"},
    {"en": "at the corner", "ar": "عند الزاوية"},
    {"en": "at the party", "ar": "في الحفلة"},
  ];

  final List<Map<String, String>> inTheVocab = [
    {"en": "in the kitchen", "ar": "في المطبخ"},
    {"en": "in the bedroom", "ar": "في غرفة النوم"},
    {"en": "in the bathroom", "ar": "في الحمام"},
    {"en": "in the garden", "ar": "في الحديقة"},
    {"en": "in the living room", "ar": "في غرفة المعيشة"},
    {"en": "in the car", "ar": "في السيارة"},
    {"en": "in the park", "ar": "في المنتزه"},
    {"en": "in the hospital", "ar": "في المستشفى"},
    {"en": "in the bank", "ar": "في البنك"},
    {"en": "in the shop", "ar": "في المحل"},
    {"en": "in the classroom", "ar": "في الفصل"},
    {"en": "in the playground", "ar": "في الملعب"},
    {"en": "in the office", "ar": "في المكتب"},
    {"en": "in the library", "ar": "في المكتبة"},
    {"en": "in the museum", "ar": "في المتحف"},
  ];

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.4);
    _flutterTts.setPitch(1.0);
  }

  Future<void> _speak(String text) async {
    await _flutterTts.stop();
    await _flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F2F5), // خلفية رمادية فاتحة جداً مريحة
      appBar: AppBar(
        title: const Text("Where? (at vs in the)", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(color: Colors.grey[200], height: 1),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildGrammarTip(),
            const SizedBox(height: 30),
            _buildSectionHeader("Group 1: Using 'at'", Colors.orange[900]!),
            const SizedBox(height: 15),
            _buildVocabGrid(atVocab, Colors.orangeAccent[100]!), // لون التلوين عند الضغط
            const SizedBox(height: 35),
            _buildSectionHeader("Group 2: Using 'in the'", Colors.blue[900]!),
            const SizedBox(height: 15),
            _buildVocabGrid(inTheVocab, Colors.blueAccent[100]!), // لون التلوين عند الضغط
            const SizedBox(height: 50),
          ],
        ),
      ),
    );
  }

  // نصيحة قواعدية أنيقة
  Widget _buildGrammarTip() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, 4))],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: Colors.amber[50], shape: BoxShape.circle),
            child: const Icon(Icons.lightbulb_rounded, color: Colors.amber, size: 28),
          ),
          const SizedBox(width: 18),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("Quick Rule:", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17, color: Colors.black87)),
                const SizedBox(height: 4),
                Text("Use 'at' for a specific point or place.\nUse 'in the' for an enclosed area or room.",
                    style: TextStyle(fontSize: 14, color: Colors.grey[800], height: 1.4)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title, Color color) {
    return Row(
      children: [
        Container(width: 6, height: 24, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(3))),
        const SizedBox(width: 12),
        Text(title, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: color, letterSpacing: 0.5)),
      ],
    );
  }

  Widget _buildVocabGrid(List<Map<String, String>> data, Color highlightColor) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 1.6, // نسبة العرض إلى الارتفاع لبطاقات أنيقة
        crossAxisSpacing: 14,
        mainAxisSpacing: 14,
      ),
      itemCount: data.length,
      itemBuilder: (context, index) {
        final phrase = data[index]["en"]!;
        final preposition = phrase.startsWith("at") ? "at" : "in the";
        final place = phrase.substring(preposition.length);

        return Card(
          elevation: 2,
          shadowColor: Colors.black12,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          color: Colors.white,
          clipBehavior: Clip.antiAlias, // لضمان بقاء تأثير InkWell داخل الحدود
          child: InkWell(
            onTap: () => _speak(phrase),
            splashColor: highlightColor.withOpacity(0.5), // لون التموج السائل عند النقر
            highlightColor: highlightColor.withOpacity(0.3), // لون خلفية البطاقة عند الضغط المستمر
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      style: const TextStyle(fontSize: 17, color: Colors.black87),
                      children: [
                        TextSpan(text: preposition, style: const TextStyle(fontWeight: FontWeight.bold, decoration: TextDecoration.underline)),
                        TextSpan(text: place),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(data[index]["ar"]!,
                      style: TextStyle(fontSize: 14, color: Colors.grey[600], fontWeight: FontWeight.w500)),
                  const SizedBox(height: 4),
                  const Icon(Icons.volume_up_rounded, size: 16, color: Colors.grey),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    _flutterTts.stop();
    super.dispose();
  }
}