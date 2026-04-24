import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class AtHomeLesson1 extends StatefulWidget {
  const AtHomeLesson1({super.key});

  @override
  State<AtHomeLesson1> createState() => _AtHomeLesson1State();
}

class _AtHomeLesson1State extends State<AtHomeLesson1> with SingleTickerProviderStateMixin {
  final FlutterTts _flutterTts = FlutterTts();
  double _speechRate = 0.5;
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _initTts();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setPitch(1.0);
  }

  Future<void> _speak(String text) async {
    await _flutterTts.setSpeechRate(_speechRate);
    await _flutterTts.stop();
    await _flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),
      appBar: AppBar(
        title: const Text("Unit 6: At Home", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF6C5CE7),
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.white,
          indicatorWeight: 4,
          indicatorSize: TabBarIndicatorSize.label,
          tabs: const [
            Tab(text: "LESSON"),
            Tab(text: "GRAMMAR"),
          ],
        ),
        actions: [
          _buildRateController(),
        ],
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildLessonTab(),
          _buildGrammarTab(),
        ],
      ),
    );
  }

  Widget _buildRateController() {
    return PopupMenuButton<double>(
      icon: const Icon(Icons.speed),
      onSelected: (val) => setState(() => _speechRate = val),
      itemBuilder: (context) => [
        const PopupMenuItem(value: 0.3, child: Text("Slow")),
        const PopupMenuItem(value: 0.5, child: Text("Normal")),
        const PopupMenuItem(value: 0.8, child: Text("Fast")),
      ],
    );
  }

  // --- التبويب الأول: الدرس (تم حذف الصورة) ---
  Widget _buildLessonTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        children: [
          _buildSectionHeader("What is / are ... doing?", Icons.help_outline),
          _buildInfoTable(
            rows: [
              ["What is", "Tom / Anne / he / she", "doing?"],
              ["What are", "they", "doing?"],
            ],
          ),
          const SizedBox(height: 25),
          _buildActionTable(),
        ],
      ),
    );
  }

  // --- التبويب الثاني: القاعدة ---
  Widget _buildGrammarTab() {
    return Container(
      color: const Color(0xFFF0F2F8),
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildProHeader("Present Continuous", "المضارع المستمر"),
            _buildGrammarCard(
              title: "Definition",
              content: "It describes actions happening right now, at the moment of speaking.",
              translation: "يصف الأفعال التي تحدث الآن، في لحظة التحدث.",
              icon: Icons.info_rounded,
              color: Colors.blue,
            ),
            _buildGrammarCard(
              title: "Usage",
              content: "Actions happening now. Temporary situations.",
              translation: "أفعال تحدث الآن. مواقف مؤقتة.",
              icon: Icons.ads_click,
              color: Colors.orange,
            ),
            _buildSectionHeader("Keywords", Icons.vpn_key),
            _buildKeywordsGrid(),
            const SizedBox(height: 20),
            _buildSectionHeader("Sentence Structure", Icons.account_tree_rounded),
            _buildFormulaSection(),
            const SizedBox(height: 20),
            _buildSectionHeader("Examples & Pronouns", Icons.people_alt_rounded),
            _buildExamplesSection(),
          ],
        ),
      ),
    );
  }

  // --- مساعدات التصميم والوظائف ---

  Widget _buildExamplesSection() {
    final List<Map<String, String>> examplesList = [
      {"pronoun": "I", "pos": "I am playing.", "pos_ar": "أنا ألعب", "neg": "I am not playing.", "neg_ar": "أنا لا ألعب", "que": "Am I playing?", "que_ar": "هل أنا ألعب؟"},
      {"pronoun": "He / She / It", "pos": "He is sleeping.", "pos_ar": "هو نائم", "neg": "He is not sleeping.", "neg_ar": "هو ليس نائماً", "que": "Is he sleeping?", "que_ar": "هل هو نائم؟"},
      {"pronoun": "They", "pos": "They are eating lunch.", "pos_ar": "هم يتناولون الغداء", "neg": "They are not eating lunch.", "neg_ar": "هم لا يتناولون الغداء", "que": "Are they eating lunch?", "que_ar": "هل هم يتناولون الغداء؟"},
      {"pronoun": "We", "pos": "We are studying English.", "pos_ar": "نحن ندرس الإنجليزية", "neg": "We are not studying English.", "neg_ar": "نحن لا ندرس الإنجليزية", "que": "Are we studying English?", "que_ar": "هل نحن ندرس الإنجليزية؟"},
      {"pronoun": "You", "pos": "You are reading a story.", "pos_ar": "أنت تقرأ قصة", "neg": "You are not reading a story.", "neg_ar": "أنت لا تقرأ قصة", "que": "Are you reading a story?", "que_ar": "هل أنت تقرأ قصة؟"},
    ];

    return Column(
      children: examplesList.map((ex) => Container(
        margin: const EdgeInsets.only(bottom: 15),
        decoration: BoxDecoration(
          color: Colors.white, 
          borderRadius: BorderRadius.circular(15),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 5)]
        ),
        child: ExpansionTile(
          iconColor: const Color(0xFF6C5CE7),
          title: Text("Pronoun: ${ex['pronoun']}", style: const TextStyle(fontWeight: FontWeight.w900, color: Color(0xFF2D3436))),
          children: [
            _buildExLine(ex['pos']!, ex['pos_ar']!),
            _buildExLine(ex['neg']!, ex['neg_ar']!),
            _buildExLine(ex['que']!, ex['que_ar']!),
          ],
        ),
      )).toList(),
    );
  }

  Widget _buildExLine(String en, String ar) {
    return ListTile(
      title: Text(en, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
      subtitle: Text(ar, style: TextStyle(color: Colors.grey.shade400, fontSize: 12)),
      onTap: () => _speak(en),
      trailing: const Icon(Icons.volume_up, size: 18, color: Color(0xFF6C5CE7)),
    );
  }

  Widget _buildProHeader(String en, String ar) {
    return Center(
      child: Column(
        children: [
          Text(en, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: Color(0xFF2D3436))),
          Text(ar, style: const TextStyle(fontSize: 16, color: Color(0xFF6C5CE7), fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildGrammarCard({required String title, required String content, required String translation, required IconData icon, required Color color}) {
    return GestureDetector(
      onTap: () => _speak(content),
      child: Container(
        margin: const EdgeInsets.only(bottom: 20),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10, offset: const Offset(0, 5))],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(backgroundColor: color.withOpacity(0.1), child: Icon(icon, color: color)),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
                      Icon(Icons.volume_up_rounded, size: 18, color: Colors.grey.shade300),
                    ],
                  ),
                  const SizedBox(height: 5),
                  Text(content, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Color(0xFF2D3436))),
                  Text(translation, style: TextStyle(fontSize: 13, color: Colors.grey.shade400)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildKeywordsGrid() {
    final words = ["Now", "Look!", "Listen!", "At the moment"];
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: words.map((w) => InkWell(
        onTap: () => _speak(w),
        borderRadius: BorderRadius.circular(30),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.white, 
            borderRadius: BorderRadius.circular(30), 
            border: Border.all(color: const Color(0xFF6C5CE7).withOpacity(0.2))
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(w, style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF6C5CE7))),
              const SizedBox(width: 4),
              const Icon(Icons.volume_up_rounded, size: 14, color: Color(0xFF6C5CE7)),
            ],
          ),
        ),
      )).toList(),
    );
  }

  Widget _buildFormulaSection() {
    return Column(
      children: [
        _buildProFormula("Affirmative ✅", "Subject + am/is/are + verb-ing"),
        _buildProFormula("Negative ❌", "Subject + am/is/are + not + verb-ing"),
        _buildProFormula("Question ❓", "Am/Is/Are + Subject + verb-ing?"),
      ],
    );
  }

  Widget _buildProFormula(String label, String formula) {
    return GestureDetector(
      onTap: () => _speak(formula),
      child: Container(
        width: double.infinity,
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.white, 
          borderRadius: BorderRadius.circular(15), 
          border: const Border(left: BorderSide(color: Color(0xFF6C5CE7), width: 5))
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(label, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 14)),
                Icon(Icons.volume_up_rounded, size: 16, color: Colors.grey.shade200),
              ],
            ),
            Text(formula, style: const TextStyle(fontSize: 15, color: Color(0xFF6C5CE7), fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF6C5CE7), size: 22),
          const SizedBox(width: 8),
          Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
        ],
      ),
    );
  }

  Widget _buildInfoTable({required List<List<String>> rows}) {
    return Container(
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15), border: Border.all(color: Colors.black12)),
      child: Column(
        children: rows.map((row) => InkWell(
          onTap: () => _speak(row.join(" ")),
          child: Container(
            padding: const EdgeInsets.all(15),
            decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: Colors.black12))),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: row.map((cell) => Text(cell, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold))).toList(),
            ),
          ),
        )).toList(),
      ),
    );
  }

  Widget _buildActionTable() {
    final actions = [
      {"en": "He is watching TV.", "ar": "هو يشاهد التلفاز", "emoji": "📺"},
      {"en": "She is talking to her father.", "ar": "هي تتحدث مع والدها", "emoji": "🗣️"},
      {"en": "She is eating a banana.", "ar": "هي تأكل موزة", "emoji": "🍌"},
      {"en": "They are reading a book.", "ar": "هم يقرأون كتاباً", "emoji": "📖"},
      {"en": "They are playing football.", "ar": "هم يلعبون كرة القدم", "emoji": "⚽"},
    ];
    return Column(
      children: actions.map((item) => Card(
        margin: const EdgeInsets.only(bottom: 10),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        child: ListTile(
          leading: Text(item['emoji']!, style: const TextStyle(fontSize: 30)),
          title: Text(item['en']!, style: const TextStyle(fontWeight: FontWeight.bold)),
          subtitle: Text(item['ar']!, style: TextStyle(color: Colors.grey.shade400)),
          onTap: () => _speak(item['en']!),
        ),
      )).toList(),
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    _flutterTts.stop();
    super.dispose();
  }
}