import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class LessonSongsScreen extends StatefulWidget {
  final String lessonTitle;
  final Color themeColor;

  const LessonSongsScreen({
    super.key, 
    required this.lessonTitle, 
    required this.themeColor,
  });

  @override
  State<LessonSongsScreen> createState() => _LessonSongsScreenState();
}

class _LessonSongsScreenState extends State<LessonSongsScreen> with SingleTickerProviderStateMixin {
  final FlutterTts _tts = FlutterTts();
  late TabController _tabController;
  
  int? _currentWordStart;
  int? _currentWordEnd;
  String _activeKey = "";

  final Map<String, String> _songs = {
    "apples": "I like apples. I like dates. Do you like apples? Do you like dates? Yes, I like apples and I like dates. Do you like bananas? Do you like cakes? No, I don't like bananas and I don't like cakes. I like apples and I like dates.",
    "hassan": "Where's Hassan? Where, oh where, is he, is he? Where, oh where, is he? Is he here, is he there? Is he really anywhere? Tell me, where, oh where, is he? Is he sitting in the park? No, it's late. It's getting dark. Tell me, where, oh where, is he? Is he sitting by the sea? Is he watching the TV? Tell me, where, oh where, is he?",
    "house": "My house. I live in a house in London town. My house has six rooms, some up, some down. Three bedrooms, a bathroom, some stairs and a hall, a living room, kitchen, I think that's all."
  };

  final Map<String, String> _grammarData = {
    "definition": "The Present Simple is a verb tense used to describe habits, unchanging situations, and general truths.",
    "def_ar": "المضارع البسيط هو زمن يستخدم لوصف العادات، المواقف الثابتة، والحقائق العامة.",
    "usage": "We use it for: 1- Repeated actions. 2- Permanent facts. 3- Fixed arrangements.",
    "usage_ar": "نستخدمه لـ: 1- الأفعال المتكررة. 2- الحقائق الدائمة. 3- المواعيد الثابتة.",
    "keywords": "Always, Usually, Often, Sometimes, Rarely, Never, Every day.",
    "singular_rule": "Subject (He, She, It) + verb (s, es, ies) + object",
    "plural_rule": "Subject (I, You, We, They) + verb + object",
    "question_rule": "Do/Does + Subject + verb (base) + ...?",
    "spelling": "1- Add 'es' if verb ends with (ch, sh, ss, o, x).\n2- Add 'ies' if verb ends with 'y' after a consonant.\n3- Add 's' for most other verbs.",
    "ex1": "I study English every day.\nI do not study English every day.\nDo you study English every day?\nYes, I do.",
    "ex2": "She reads books at night.\nShe does not read books at night.\nDoes she read books at night?\nYes, she does.",
    "ex3": "He plays football on Sunday.\nHe does not play football on Sunday.\nDoes He play football on Sunday?\nYes, he does.",
    "ex4": "It eats meat.\nIt does not eat meat.\nDoes it eat meat?\nNo, it doesn't.",
    "ex5": "They play football on Sunday.\nThey do not play football on Sunday.\nDo they play football on Sunday?\nYes, they do.",
    "ex6": "We watch TV every day.\nWe don't watch TV every day.\nDo you watch TV every day?\nYes, we do.",
    "ex7": "You clean your car every day.\nYou don't clean your car every day.\nDo you clean your car every day?\nYes, I do.",
  };

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _initTts();
  }

  void _initTts() async {
    await _tts.setLanguage("en-US");
    await _tts.setSpeechRate(0.4); 

    _tts.setProgressHandler((String text, int start, int end, String word) {
      if (mounted) setState(() { _currentWordStart = start; _currentWordEnd = end; });
    });

    _tts.setCompletionHandler(() {
      if (mounted) setState(() { _currentWordStart = null; _currentWordEnd = null; _activeKey = ""; });
    });
  }

  void _speak(String key, String text) async {
    if (_activeKey == key) {
      await _tts.stop();
      if (mounted) setState(() => _activeKey = "");
    } else {
      if (mounted) setState(() => _activeKey = key);
      await _tts.speak(text);
    }
  }

  @override
  void dispose() {
    _tts.stop();
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FB),
      appBar: AppBar(
        title: Text(widget.lessonTitle, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: widget.themeColor,
        centerTitle: true,
        bottom: TabBar(
          controller: _tabController,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          indicatorColor: Colors.amber,
          tabs: const [
            Tab(icon: Icon(Icons.music_note), text: "Songs"),
            Tab(icon: Icon(Icons.menu_book_rounded), text: "Grammar"),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildSongsTab(),
          _buildGrammarTab(),
        ],
      ),
    );
  }

  Widget _buildSongsTab() {
    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        _buildOldItemCard("apples", "I like apples.", _songs["apples"]!, Colors.redAccent, Icons.apple),
        const SizedBox(height: 15),
        _buildOldItemCard("hassan", "Where's Hassan?", _songs["hassan"]!, Colors.blueAccent, Icons.person_pin_circle),
        const SizedBox(height: 15),
        _buildOldItemCard("house", "My house", _songs["house"]!, Colors.orangeAccent, Icons.home),
      ],
    );
  }

  Widget _buildGrammarTab() {
    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        _buildGrammarBoxWithTranslation("definition", "Definition", _grammarData["definition"]!, _grammarData["def_ar"]!, Icons.lightbulb_outline, const Color(0xFFE3F2FD), Colors.blue.shade800),
        _buildGrammarBoxWithTranslation("usage", "When to use it?", _grammarData["usage"]!, _grammarData["usage_ar"]!, Icons.help_center_outlined, const Color(0xFFF1F8E9), Colors.green.shade800),
        const SizedBox(height: 20),
        _buildSectionHeader("Keywords", "الكلمات الدالة"),
        _buildKeywordsList(),
        const SizedBox(height: 25),
        _buildSectionHeader("Sentence Structure", "قاعدة تركيب الجملة والسؤال"),
        _buildRuleBox(),
        const SizedBox(height: 25),
        _buildSectionHeader("Spelling Box", "قواعد الإضافة (للأفعال)"),
        _buildSpellingInfoBox(),
        const SizedBox(height: 25),
        _buildSectionHeader("Practice Examples", "أمثلة تطبيقية"),
        ...["ex1", "ex2", "ex3", "ex4", "ex5", "ex6", "ex7"].map((key) => _buildStepByStepExample(key, "Example ${key.replaceAll('ex', '')}", _grammarData[key]!)),
        const SizedBox(height: 30),
        
        // زر تشغيل الفيديو الثابت
        _buildFixedVideoButton(),
        const SizedBox(height: 30),
      ],
    );
  }

  Widget _buildGrammarBoxWithTranslation(String key, String eng, String content, String translation, IconData icon, Color bg, Color textColor) {
    bool isActive = _activeKey == key;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(20), border: Border.all(color: textColor.withOpacity(0.2))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [Icon(icon, color: textColor), const SizedBox(width: 10), Text(eng, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: textColor))]),
          const Divider(),
          RichText(text: TextSpan(style: const TextStyle(fontSize: 15, color: Colors.black87, height: 1.8), children: _getHighlightedText(content, key, textColor))),
          const SizedBox(height: 6),
          Text(translation, style: TextStyle(color: Colors.grey.withOpacity(0.6), fontSize: 13, fontWeight: FontWeight.bold)),
          Align(alignment: Alignment.centerRight, child: IconButton(icon: Icon(isActive ? Icons.stop_circle : Icons.play_circle_fill, color: textColor), onPressed: () => _speak(key, content))),
        ],
      ),
    );
  }

  Widget _buildRuleBox() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: widget.themeColor.withOpacity(0.2))),
      child: Column(
        children: [
          _ruleLine("Singular:", _grammarData["singular_rule"]!, "للمفرد"),
          const Divider(height: 30),
          _ruleLine("Plural:", _grammarData["plural_rule"]!, "للجمع"),
          const Divider(height: 30),
          _ruleLine("Question:", _grammarData["question_rule"]!, "قاعدة السؤال"),
        ],
      ),
    );
  }

  Widget _buildFixedVideoButton() {
    return SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton.icon(
        onPressed: () {
          // مسار الفيديو: videos/video/Present Simple.mp4
          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("جاري تشغيل فيديو شرح القاعدة...")));
        },
        icon: const Icon(Icons.play_circle_filled, size: 28),
        label: const Text("Watch video", style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
        style: ElevatedButton.styleFrom(backgroundColor: widget.themeColor, foregroundColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))),
      ),
    );
  }

  // الدوال المساعدة المتبقية (Keywords, Spelling, Examples, etc.)
  Widget _ruleLine(String title, String rule, String ar) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Text(title, style: TextStyle(fontWeight: FontWeight.bold, color: widget.themeColor, fontSize: 15)),
        Text(ar, style: TextStyle(color: Colors.grey.withOpacity(0.5), fontWeight: FontWeight.bold, fontSize: 12)),
      ]),
      const SizedBox(height: 8),
      Text(rule, style: const TextStyle(fontSize: 15, fontFamily: 'monospace', fontWeight: FontWeight.bold)),
    ]);
  }

  Widget _buildKeywordsList() {
    final List<Map<String, String>> keys = [
      {"en": "Always", "ar": "دائماً"}, {"en": "Usually", "ar": "عادةً"}, {"en": "Often", "ar": "غالباً"},
      {"en": "Sometimes", "ar": "أحياناً"}, {"en": "Rarely", "ar": "نادراً"}, {"en": "Never", "ar": "أبداً"}, {"en": "Every day", "ar": "كل يوم"},
    ];
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
      child: Column(children: [
        ...keys.map((item) => Padding(padding: const EdgeInsets.symmetric(vertical: 4), child: Row(children: [
          Icon(Icons.star_rounded, size: 18, color: Colors.orange.shade300), const SizedBox(width: 10),
          Text(item["en"]!, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold)), const Spacer(),
          Text(item["ar"]!, style: TextStyle(fontSize: 13, color: Colors.grey.withOpacity(0.5), fontWeight: FontWeight.bold)),
        ]))),
        const Divider(),
        TextButton.icon(onPressed: () => _speak("keywords", _grammarData["keywords"]!), icon: Icon(_activeKey == "keywords" ? Icons.stop : Icons.volume_up, color: widget.themeColor), label: Text(_activeKey == "keywords" ? "Stop" : "Listen to Keywords", style: TextStyle(color: widget.themeColor)))
      ]),
    );
  }

  Widget _buildSpellingInfoBox() {
    bool isActive = _activeKey == "spelling";
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(color: const Color(0xFFFFF3E0), borderRadius: BorderRadius.circular(20)),
      child: Column(children: [
        RichText(text: TextSpan(style: const TextStyle(height: 1.8, fontSize: 14, color: Colors.brown, fontWeight: FontWeight.w600), children: _getHighlightedText(_grammarData["spelling"]!, "spelling", Colors.orange))),
        Align(alignment: Alignment.centerRight, child: IconButton(icon: Icon(isActive ? Icons.stop_circle : Icons.play_circle_filled, color: Colors.orange.shade800), onPressed: () => _speak("spelling", _grammarData["spelling"]!))),
      ]),
    );
  }

  Widget _buildStepByStepExample(String key, String title, String content) {
    bool isActive = _activeKey == key;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)), const Spacer(),
          IconButton(icon: Icon(isActive ? Icons.stop_circle : Icons.play_arrow_rounded, color: widget.themeColor, size: 28), onPressed: () => _speak(key, content)),
        ]),
        const Divider(),
        RichText(text: TextSpan(style: const TextStyle(fontSize: 15, color: Colors.black87, height: 2.0, fontFamily: 'monospace'), children: _getHighlightedText(content, key, widget.themeColor))),
      ]),
    );
  }

  Widget _buildSectionHeader(String eng, String arb) {
    return Padding(padding: const EdgeInsets.only(left: 5, bottom: 10), child: Row(children: [
      Text(eng, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: Colors.blueGrey)), const SizedBox(width: 10),
      Text(arb, style: TextStyle(fontSize: 13, color: Colors.grey.withOpacity(0.5), fontWeight: FontWeight.bold)),
    ]));
  }

  Widget _buildOldItemCard(String key, String title, String content, Color accentColor, IconData icon) {
    bool isActive = _activeKey == key;
    return Container(
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        ListTile(leading: Icon(icon, color: accentColor), title: Text(title, style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: accentColor)), trailing: IconButton(icon: Icon(isActive ? Icons.stop_circle : Icons.play_circle_fill, color: accentColor), onPressed: () => _speak(key, content))),
        Padding(padding: const EdgeInsets.fromLTRB(16, 0, 16, 16), child: RichText(text: TextSpan(style: const TextStyle(fontSize: 15, color: Colors.black87, height: 1.6), children: _getHighlightedText(content, key, accentColor)))),
      ]),
    );
  }

  List<TextSpan> _getHighlightedText(String text, String key, Color highlightColor) {
    if (_activeKey != key || _currentWordStart == null) return [TextSpan(text: text)];
    int start = _currentWordStart!, end = _currentWordEnd!;
    if (end > text.length) end = text.length;
    return [TextSpan(text: text.substring(0, start)), TextSpan(text: text.substring(start, end), style: TextStyle(backgroundColor: highlightColor.withOpacity(0.2), fontWeight: FontWeight.bold)), TextSpan(text: text.substring(end))];
  }
}