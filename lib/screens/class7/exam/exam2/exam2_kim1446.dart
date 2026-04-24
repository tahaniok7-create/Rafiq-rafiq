import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class Exam2Kim1446 extends StatefulWidget {
  const Exam2Kim1446({super.key});

  @override
  State<Exam2Kim1446> createState() => _Exam2Kim1446State();
}

class _Exam2Kim1446State extends State<Exam2Kim1446> {
  final FlutterTts flutterTts = FlutterTts();

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() async {
    await flutterTts.setLanguage("en-US");
    await flutterTts.setPitch(1.0);
    await flutterTts.setSpeechRate(0.5);
  }

  Future<void> _speak(String text) async {
    await flutterTts.stop();
    if (text.isNotEmpty) {
      String cleanText = text.replaceAll('√', 'True').replaceAll('X', 'False').trim();
      await flutterTts.speak(cleanText);
    }
  }

  void _showTranslation(BuildContext context, String translation) {
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(translation, textAlign: TextAlign.center, style: const TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold)),
        backgroundColor: Colors.orange.shade700,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  Widget _clickableText({required BuildContext context, required String enText, required String arTranslation, TextStyle? style}) {
    return InkWell(
      onTap: () {
        _speak(enText);
        _showTranslation(context, arTranslation);
      },
      child: Text(enText, style: style ?? const TextStyle(fontSize: 16)),
    );
  }

  Widget _answerText(String text) => Text(text, style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 16));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("English Exam 1445/1446"),
        backgroundColor: const Color(0xFFF97316),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Q1: Reading Section
            _buildHeader("Q1", "Read the text then answer:", "اقرأ النص ثم أجب"),
            _buildReadingPassage(context),
            const SizedBox(height: 10),
            _buildTrueFalseTable(context),

            // Q2: Conversation
            _buildHeader("Q2", "Complete the conversation:", "أكمل المحادثة التالية"),
            _buildConversationSection(context),

            // Q3: Words in Table
            _buildHeader("Q3", "Write words in the correct place:", "ضع الكلمات في مكانها المخصص"),
            _buildClassificationTable(context),

            // Q4: Multiple Choice
            _buildHeader("Q4", "Choose the correct answer:", "اختر الإجابة الصحيحة"),
            _buildMCQSection(context),

            // Q5: Missing Letters
            _buildHeader("Q5", "Write the missing letter:", "اكتب الحرف الناقص"),
            _buildMissingLetters(context),

            // Q6: Reorder
            _buildHeader("Q6", "Re-order the sentences:", "رتب الجمل التالية"),
            _buildReorderSection(context),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(String q, String en, String ar) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(8),
      margin: const EdgeInsets.symmetric(vertical: 10),
      // ignore: deprecated_member_use
      color: Colors.orange.withOpacity(0.1),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("$q: $en", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          Text(ar, style: const TextStyle(color: Colors.grey, fontSize: 14)),
        ],
      ),
    );
  }

  Widget _buildReadingPassage(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(border: Border.all(color: Colors.grey.shade300), borderRadius: BorderRadius.circular(10)),
      child: _clickableText(
        context: context,
        enText: "This is Amna. She gets up at 7:00 in the morning. She eats breakfast. She goes to school at 8:00. After school, she plays basketball with her friends. In the afternoon, she goes to English class. At night, she does her homework. She goes to sleep at 10:00.",
        arTranslation: "هذه آمنة. تستيقظ الساعة 7 صباحاً. تأكل الفطور. تذهب للمدرسة الساعة 8. بعد المدرسة تلعب السلة مع أصدقائها. في المساء تذهب لدرس الإنجليزية. في الليل تحل واجباتها وتنام الساعة 10.",
      ),
    );
  }

  Widget _buildTrueFalseTable(BuildContext context) {
    List<Map<String, String>> questions = [
      {"en": "1- Amna gets up at 7:00.", "ar": "آمنة تستيقظ الساعة 7", "ans": "√"},
      {"en": "2- She plays football.", "ar": "هي تلعب كرة القدم", "ans": "X"},
      {"en": "3- She goes to school at 8:00.", "ar": "تذهب للمدرسة الساعة 8", "ans": "√"},
      {"en": "4- She has English in the afternoon.", "ar": "عندها إنجليزي في المساء", "ans": "√"},
      {"en": "5- She goes to sleep at 9:00.", "ar": "تنام الساعة 9", "ans": "X"},
    ];
    return Table(
      border: TableBorder.all(color: Colors.grey.shade300),
      children: questions.map((q) => TableRow(children: [
        Padding(padding: const EdgeInsets.all(8), child: _clickableText(context: context, enText: q['en']!, arTranslation: q['ar']!)),
        Center(child: _answerText(q['ans']!)),
      ])).toList(),
    );
  }

  Widget _buildConversationSection(BuildContext context) {
    return Column(
      children: [
        const Text(" [ juice - like - red - food - meat ] ", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue)),
        const SizedBox(height: 10),
        _conversationRow(context, "A: What colour do you ", "like", "?", "أ: ما اللون الذي تحبه؟"),
        _conversationRow(context, "B: I like ", "red", ".", "ب: أنا أحب الأحمر."),
        _conversationRow(context, "A: What's your favourite ", "food", "?", "أ: ما هو طعامك المفضل؟"),
        _conversationRow(context, "B: I like ", "meat", ".", "ب: أنا أحب اللحم."),
      ],
    );
  }

  Widget _conversationRow(BuildContext context, String pre, String ans, String post, String trans) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(children: [
        _clickableText(context: context, enText: pre, arTranslation: trans),
        _answerText(ans),
        _clickableText(context: context, enText: post, arTranslation: trans),
      ]),
    );
  }

  Widget _buildClassificationTable(BuildContext context) {
    return Table(
      border: TableBorder.all(color: Colors.black),
      children: [
        const TableRow(children: [Center(child: Text("Clothes")), Center(child: Text("Furniture")), Center(child: Text("Places")), Center(child: Text("Numbers")), Center(child: Text("Body"))]),
        TableRow(children: [
          Center(child: _answerText("Jacket")),
          Center(child: _answerText("Lamp")),
          Center(child: _answerText("Mosque")),
          Center(child: _answerText("Seven")),
          Center(child: _answerText("Head")),
        ]),
      ],
    );
  }

  Widget _buildMCQSection(BuildContext context) {
    List<Map<String, dynamic>> mcqs = [
      {"q": "1- She ........ TV every day.", "a": "watches", "t": "هي تشاهد التلفاز يومياً"},
      {"q": "2- ....... they talking now?", "a": "Are", "t": "هل يتحدثون الآن؟"},
      {"q": "3- I want to ........", "a": "go", "t": "أريد أن أذهب"},
      {"q": "4- There is ........ pen.", "a": "a", "t": "يوجد قلم"},
      {"q": "5- Let's ........ the house.", "a": "clean", "t": "لننظف المنزل"},
      {"q": "6- There are two ........ in the bus.", "a": "women", "t": "يوجد امرأتان في الحافلة"},
      {"q": "7- This ........ my book.", "a": "is", "t": "هذا كتابي"},
      {"q": "8- He ........ basketball.", "a": "plays", "t": "هو يلعب كرة السلة"},
    ];
    return Column(
      children: mcqs.map((m) => Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Row(children: [
          Expanded(child: _clickableText(context: context, enText: m['q'], arTranslation: m['t'])),
          _answerText(m['a']),
        ]),
      )).toList(),
    );
  }

  Widget _buildMissingLetters(BuildContext context) {
    return Column(
      children: [
        const Text(" [ v - y - a - e ] ", style: TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
          Row(children: [const Text("Se"), _answerText("v"), const Text("en")]),
          Row(children: [const Text("Bake"), _answerText("r"), const Text("y")]), // تصحيح من الصورة
          Row(children: [const Text("So"), _answerText("f"), const Text("a")]),
          Row(children: [const Text("Hous"), _answerText("e")]),
        ]),
      ],
    );
  }

  Widget _buildReorderSection(BuildContext context) {
    return Column(
      children: [
        _clickableText(context: context, enText: "1- goes / She / shopping .", arTranslation: "رتب: هي تذهب للتسوق"),
        _answerText("She goes shopping."),
        const SizedBox(height: 10),
        _clickableText(context: context, enText: "2- they / Did / come / ?", arTranslation: "رتب: هل هم أتوا؟"),
        _answerText("Did they come?"),
      ],
    );
  }
}