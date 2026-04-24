import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class GrammarLesson8 extends StatefulWidget {
  const GrammarLesson8({super.key});

  @override
  State<GrammarLesson8> createState() => _GrammarLesson8State();
}

class _GrammarLesson8State extends State<GrammarLesson8> with SingleTickerProviderStateMixin {
  final FlutterTts _flutterTts = FlutterTts();
  late TabController _tabController;
  
  // متغيرات لتتبع الكلمة الحالية المنطوقة لتطبيق التلوين
  String? _currentWords;
  int? _start, _end;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _setupTts();
  }

  // إعداد مستمع النطق لمتابعة مكان الكلمة الحالية
  void _setupTts() {
    _flutterTts.setProgressHandler((String text, int start, int end, String word) {
      setState(() {
        _currentWords = text;
        _start = start;
        _end = end;
      });
    });

    _flutterTts.setCompletionHandler(() {
      setState(() {
        _currentWords = null;
        _start = null;
        _end = null;
      });
    });
  }

  Future<void> _speak(String text) async {
    await _flutterTts.stop();
    await _flutterTts.setLanguage("en-US");
    await _flutterTts.speak(text);
  }

  // ويدجت مسؤولة عن عرض النص وتلوين الكلمة التي تُنطق حالياً
  Widget _buildHighlightedText(String text, {double fontSize = 15, Color defaultColor = Colors.black, bool isBold = false}) {
    if (_currentWords != text || _start == null || _end == null) {
      return Text(text, style: TextStyle(color: defaultColor, fontSize: fontSize, fontWeight: isBold ? FontWeight.bold : FontWeight.normal));
    }

    return RichText(
      text: TextSpan(
        style: TextStyle(color: defaultColor, fontSize: fontSize, fontWeight: isBold ? FontWeight.bold : FontWeight.normal),
        children: [
          TextSpan(text: text.substring(0, _start)),
          TextSpan(
            text: text.substring(_start!, _end),
            style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold, backgroundColor: Colors.yellowAccent),
          ),
          TextSpan(text: text.substring(_end!)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Language Summary", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        centerTitle: true,
        backgroundColor: Colors.red.shade700,
        elevation: 2,
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.white,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          isScrollable: true,
          tabs: const [
            Tab(icon: Icon(Icons.history), text: "Past Tense"),
            Tab(icon: Icon(Icons.location_on), text: "Places & Preps"),
            Tab(icon: Icon(Icons.bolt), text: "Past Continuous"),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildPastTenseTab(),
          _buildPlacesTab(),
          _buildPastContinuousTab(),
        ],
      ),
    );
  }

  // --- التبويب الثالث: الماضي المستمر ---
  Widget _buildPastContinuousTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Center(
          child: InkWell(
            onTap: () => _speak("Past Continuous Tense"),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.red.withOpacity(0.1),
                borderRadius: BorderRadius.circular(30),
                border: Border.all(color: Colors.red),
              ),
              child: _buildHighlightedText("Past Continuous Tense", fontSize: 20, defaultColor: Colors.red, isBold: true),
            ),
          ),
        ),
        const SizedBox(height: 25),

        _infoSectionEnglish("Definition", "An action that was in progress at a specific time in the past.", "فعل كان مستمراً في وقت معين في الماضي"),
        _infoSectionEnglish("Usage", "To describe a long action interrupted by a shorter one.", "لوصف أحداث طويلة قطعها حدث آخر"),
        _infoSectionEnglish("Keywords", "While, When, All day yesterday, At 7:00 PM.", "الكلمات الدالة مثل بينما وعندما"),

        const SizedBox(height: 20),
        _sectionHeader("Grammar Structure"),
        _buildFormulaCard(),

        const SizedBox(height: 20),
        _sectionHeader("Examples (Tap to Speak)"),
        _buildExampleRow("I", "I was reading.", "I was not reading.", "Was I reading?"),
        _buildExampleRow("He/She/It", "She was cooking.", "She wasn't cooking.", "Was she cooking?"),
        _buildExampleRow("You/We/They", "They were playing.", "They weren't playing.", "Were they playing?"),
      ],
    );
  }

  // --- التبويب الأول: الماضي البسيط ---
  Widget _buildPastTenseTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _sectionHeader("Asking about the Past (Was / Were)"),
        _buildInstructionCard("Where was I yesterday?", "Where were you yesterday?"),
        const SizedBox(height: 20),
        _sectionHeader("Actions in the Past (Did)"),
        _buildInstructionCard("What did you do last night?", "I watched TV or played football."),
        const SizedBox(height: 20),
        _sectionHeader("Short Answers"),
        Row(
          children: [
            Expanded(child: _buildAnswerTile("Yes, I did.", Colors.green.shade700)),
            const SizedBox(width: 10),
            Expanded(child: _buildAnswerTile("No, I didn't.", Colors.red.shade700)),
          ],
        ),
      ],
    );
  }

  // --- التبويب الثاني: الأماكن وحروف الجر ---
  Widget _buildPlacesTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _sectionHeader("Where do you live?"),
        _buildSpeechBubble("I live in a house in Sana'a.", "My house is next to the Post Office."),
        const SizedBox(height: 20),
        _sectionHeader("Prepositions of Place"),
        _buildPrepositionGrid(),
        const SizedBox(height: 20),
        _sectionHeader("Singular & Plural"),
        _buildInstructionCard("There is a pencil on the table.", "There are some books on the shelf."),
      ],
    );
  }

  // --- المكونات المساعدة ---

  Widget _infoSectionEnglish(String title, String eng, String trans) {
    return InkWell(
      onTap: () => _speak(eng),
      child: Padding(
        padding: const EdgeInsets.only(bottom: 15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.red, fontSize: 16)),
            Row(
              children: [
                const Icon(Icons.volume_up, size: 14, color: Colors.black26),
                const SizedBox(width: 5),
                Expanded(child: _buildHighlightedText(eng)),
              ],
            ),
            Text(trans, style: const TextStyle(color: Colors.black38, fontSize: 12)),
          ],
        ),
      ),
    );
  }

  Widget _buildFormulaCard() {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        children: [
          _formulaRow("Positive (+)", "Sub + was/were + V-ing"),
          const Divider(),
          _formulaRow("Negative (-)", "Sub + was/were + not + V-ing"),
          const Divider(),
          _formulaRow("Question (?)", "Was/Were + Sub + V-ing?"),
        ],
      ),
    );
  }

  Widget _formulaRow(String type, String formula) {
    return InkWell(
      onTap: () => _speak(formula),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(type, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.red)),
            _buildHighlightedText(formula, fontSize: 13, defaultColor: Colors.black87),
          ],
        ),
      ),
    );
  }

  Widget _buildExampleRow(String pronoun, String pos, String neg, String ques) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Subject: $pronoun", style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.red)),
          const SizedBox(height: 8),
          _exampleTile(pos, "إثبات", Colors.green.shade700),
          _exampleTile(neg, "نفي", Colors.red.shade700),
          _exampleTile(ques, "سؤال", Colors.blue.shade700),
        ],
      ),
    );
  }

  Widget _exampleTile(String eng, String trans, Color color) {
    return InkWell(
      onTap: () => _speak(eng),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          children: [
            Icon(Icons.volume_up, color: color.withOpacity(0.6), size: 18),
            const SizedBox(width: 10),
            Expanded(child: _buildHighlightedText(eng)),
            Text(trans, style: const TextStyle(color: Colors.black26, fontSize: 11)),
          ],
        ),
      ),
    );
  }

  Widget _sectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Text(title, style: const TextStyle(color: Colors.red, fontSize: 17, fontWeight: FontWeight.bold)),
    );
  }

  Widget _buildInstructionCard(String text1, String text2) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        children: [
          _clickableText(text1),
          const Divider(height: 20),
          _clickableText(text2),
        ],
      ),
    );
  }

  Widget _clickableText(String text) {
    return InkWell(
      onTap: () => _speak(text),
      child: Row(
        children: [
          const Icon(Icons.volume_up, color: Colors.black26, size: 18),
          const SizedBox(width: 10),
          Expanded(child: _buildHighlightedText(text)),
        ],
      ),
    );
  }

  Widget _buildAnswerTile(String text, Color color) {
    return InkWell(
      onTap: () => _speak(text),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withOpacity(0.4)),
        ),
        child: Center(child: _buildHighlightedText(text, defaultColor: color, isBold: true)),
      ),
    );
  }

  Widget _buildPrepositionGrid() {
    final preps = ['in', 'on', 'under', 'next to', 'in front of', 'behind'];
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3, childAspectRatio: 1.2, crossAxisSpacing: 10, mainAxisSpacing: 10
      ),
      itemCount: preps.length,
      itemBuilder: (context, i) => InkWell(
        onTap: () => _speak(preps[i]),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.shade300),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.location_on, color: Colors.red, size: 20),
              _buildHighlightedText(preps[i], fontSize: 13, isBold: true),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSpeechBubble(String text1, String text2) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.red.withOpacity(0.05),
        borderRadius: const BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20), bottomRight: Radius.circular(20)),
        border: Border.all(color: Colors.red.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _clickableText(text1),
          const SizedBox(height: 10),
          _clickableText(text2),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    _flutterTts.stop();
    super.dispose();
  }
}