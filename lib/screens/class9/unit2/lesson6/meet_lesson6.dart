import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class MeetLesson6 extends StatefulWidget {
  const MeetLesson6({super.key});

  @override
  State<MeetLesson6> createState() => _MeetLesson6State();
}

class _MeetLesson6State extends State<MeetLesson6> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final FlutterTts flutterTts = FlutterTts();
  final Color primaryColor = const Color(0xFF1976D2); // أزرق أعمق واحترافي

  int _currentWordIndex = -1;
  String _currentlySpeakingText = "";

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _initTts();
  }

  void _initTts() {
    flutterTts.setLanguage("en-US");
    flutterTts.setSpeechRate(0.4);
    flutterTts.setProgressHandler((String text, int start, int end, String word) {
      setState(() {
        _currentWordIndex = _getWordIndexAtOffset(text, start);
      });
    });
    flutterTts.setCompletionHandler(() {
      setState(() {
        _currentWordIndex = -1;
        _currentlySpeakingText = "";
      });
    });
  }

  int _getWordIndexAtOffset(String text, int offset) {
    if (offset <= 0) return 0;
    return text.substring(0, offset).split(RegExp(r'\s+')).length - 1;
  }

  Future<void> _speak(String text) async {
    String cleanText = text.replaceAll(RegExp(r'[\u{1F600}-\u{1F64F}]', unicode: true), '');
    setState(() {
      _currentlySpeakingText = text;
      _currentWordIndex = 0;
    });
    await flutterTts.speak(cleanText);
  }

  final List<String> verbs = [
    "come", "love", "look", "doing", "helping", "meeting", "playing", "work", "visit", "get", "study", "driving", "watch", "pray", "coming"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text("English Learning App", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: primaryColor,
        elevation: 0,
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.orangeAccent,
          indicatorWeight: 4,
          tabs: const [
            Tab(text: "THE LESSON", icon: Icon(Icons.menu_book)),
            Tab(text: "GRAMMAR HUB", icon: Icon(Icons.auto_stories)),
          ],
        ),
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

  // --- دالة التظليل الموحدة ---
  Widget _highlightText(String text, {double size = 16, Color color = Colors.black87, bool isBold = false}) {
    List<String> words = text.split(RegExp(r'\s+'));
    bool isSpeaking = _currentlySpeakingText == text;
    return Wrap(
      children: List.generate(words.length, (i) {
        String clean = words[i].toLowerCase().replaceAll(RegExp(r'[.,!?()]'), '');
        bool active = isSpeaking && _currentWordIndex == i;
        bool isVerb = verbs.contains(clean);
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 1),
          decoration: BoxDecoration(
            color: active ? Colors.yellow.withOpacity(0.9) : Colors.transparent,
            borderRadius: BorderRadius.circular(4),
          ),
          child: Text("${words[i]} ", 
            style: TextStyle(
              fontSize: size, 
              color: isVerb ? Colors.red : (active ? Colors.black : color), 
              fontWeight: active || isVerb || isBold ? FontWeight.bold : FontWeight.normal,
            )),
        );
      }),
    );
  }

  // ==================== التبويب الأول: الدرس الأصلي ====================
  Widget _buildLessonTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          _clickableItem("Arranging to meet someone", size: 22, color: primaryColor, isBold: true),
          const SizedBox(height: 20),
          _lessonCard(child: Column(children: [
            _convRow("Ali", "Would you like to come to my house next week, Fuad?", "علي: هل تود المجيء إلى منزلي الأسبوع القادم؟"),
            _convRow("Fuad", "Yes, I'd love to. When?", "فؤاد: نعم، أحب ذلك. متى؟"),
            _convRow("Ali", "Can you come on Saturday?", "علي: هل تستطيع المجيء يوم السبت؟"),
            _convRow("Fuad", "Let me look in my diary. Sorry, I can't come on Saturday.", "فؤاد: دعني أنظر في مفكرتي. لا أستطيع."),
            _convRow("Ali", "What are you doing on Saturday?", "علي: ماذا ستفعل يوم السبت؟"),
            _convRow("Fuad", "I'm helping Dad at six o'clock. Then I'm meeting Rashid later.", "فؤاد: سأقوم بمساعدة والدي لاحقاً."),
          ])),
          const SizedBox(height: 25),
          _lessonCard(color: Colors.yellow[50], child: Column(children: [
            _schedRow("Sat.", "6:00 - Help Dad. Meet Rashid later."),
            _schedRow("Sun.", "Football at 5:15. Look at motor-bike."),
            _schedRow("Mon.", "5:00 - Work in the garden. 7:00 - Friends coming."),
            _schedRow("Tue.", "Visit Khalid in the hospital after school\n 6.30 - Get photos from the shop study for exam."),
            _schedRow("Wed.", "Exam."),
            _schedRow("Thur.", "5.10 - Driving lesson \n 6.30 - Hospital . \n 8.00 - Watch football match on Tv."),
            _schedRow("Fri.", "Morning - pray at the mosque.\n Afternoon-Family picnic in the mountains"),
          ])),
        ],
      ),
    );
  }

  // ==================== التبويب الثاني: صفحة القاعدة الاحترافية ====================
  Widget _buildGrammarTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // عنوان الصفحة
          Center(child: _clickableItem("Present Continuous Guide", size: 26, color: primaryColor, isBold: true)),
          const SizedBox(height: 10),
          const Center(child: Text("(الشرح الكامل للمضارع المستمر)", style: TextStyle(color: Colors.grey))),
          const Divider(height: 40, thickness: 1),

          // 1. التعريف
          _grammarSection("1. Definition (التعريف)", [
            "Present Continuous describes actions happening now or fixed future plans.",
            "المضارع المستمر يصف الأحداث الجارية الآن أو الخطط المستقبلية المؤكدة."
          ]),

          // 2. الكلمات الدالة
          _grammarSection("2. Key Words (الكلمات الدالة)", [
            "Now - At the moment - Today - Tonight - Next week",
            "الآن - في هذه اللحظة - اليوم - الليلة - الأسبوع القادم"
          ], icon: Icons.vpn_key),

          // 3. القاعدة الهيكلية
          _buildSectionHeader("3. The Rules (القاعدة)"),
          _ruleCard("Positive (+)", "Subject + am / is / are + Verb(ing)", Colors.green),
          _ruleCard("Negative (-)", "Subject + am / is / are + not + Verb(ing)", Colors.red),
          _ruleCard("Question (?)", "Am / Is / Are + Subject + Verb(ing)?", Colors.orange),

          const SizedBox(height: 30),
          _buildSectionHeader("4. Examples (7 نماذج شاملة)"),
          
          _fullExample(1, "I am meeting Ali tonight.", "I am not meeting Ali tonight.", "Are you meeting Ali tonight?", "Yes, I am."),
          _fullExample(2, "She is studying now.", "She is not studying now.", "Is she studying now?", "No, she isn't."),
          _fullExample(3, "We are playing football on Friday.", "We aren't playing football.", "Are you playing football?", "Yes, we are."),
          _fullExample(4, "He is driving to Sana'a tomorrow.", "He isn't driving tomorrow.", "Is he driving tomorrow?", "Yes, he is."),
          _fullExample(5, "They are visiting the hospital.", "They aren't visiting the hospital.", "Are they visiting?", "No, they aren't."),
          _fullExample(6, "It is raining at the moment.", "It isn't raining now.", "Is it raining?", "Yes, it is."),
          _fullExample(7, "You are coming to my house.", "You aren't coming to my house.", "Are you coming?", "Yes, I am."),
        ],
      ),
    );
  }

  // --- مكونات واجهة القاعدة ---
  Widget _buildSectionHeader(String title) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 10),
    child: Text(title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black87)),
  );

  Widget _grammarSection(String title, List<String> contents, {IconData icon = Icons.info}) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(children: [Icon(icon, color: primaryColor), const SizedBox(width: 8), Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18))]),
            const SizedBox(height: 10),
            _clickableItem(contents[0]),
            Text(contents[1], style: const TextStyle(color: Colors.blueGrey, fontSize: 14)),
          ],
        ),
      ),
    );
  }

  Widget _ruleCard(String title, String rule, Color color) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      color: color.withOpacity(0.05),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10), side: BorderSide(color: color.withOpacity(0.3))),
      child: ListTile(
        title: Text(title, style: TextStyle(fontWeight: FontWeight.bold, color: color)),
        subtitle: _clickableItem(rule, size: 16, isBold: true),
      ),
    );
  }

  Widget _fullExample(int n, String p, String ng, String q, String ans) {
    return Card(
      margin: const EdgeInsets.only(bottom: 15),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Example $n", style: TextStyle(fontWeight: FontWeight.bold, color: primaryColor)),
            const Divider(),
            _clickableItem("(+) $p"),
            _clickableItem("(-) $ng"),
            _clickableItem("(?) $q"),
            _clickableItem("Ans: $ans", color: Colors.green, isBold: true),
          ],
        ),
      ),
    );
  }

  // --- مكونات عامة ---
  Widget _clickableItem(String txt, {double size = 15, Color color = Colors.black87, bool isBold = false}) => 
    InkWell(onTap: () => _speak(txt), child: Padding(padding: const EdgeInsets.symmetric(vertical: 2), child: _highlightText(txt, size: size, color: color, isBold: isBold)));

  Widget _lessonCard({Widget? child, Color? color}) => Container(
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(color: color ?? Colors.white, borderRadius: BorderRadius.circular(15), boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4)]),
    child: child,
  );

  Widget _convRow(String name, String en, String ar) => InkWell(onTap: () => _speak(en), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Text("$name:", style: TextStyle(fontWeight: FontWeight.bold, color: primaryColor)),
    _highlightText(en), Text(ar, style: const TextStyle(fontSize: 12, color: Colors.grey)), const Divider()
  ]));

  Widget _schedRow(String d, String t) => InkWell(onTap: () => _speak(t), child: Padding(padding: const EdgeInsets.symmetric(vertical: 6), child: Row(children: [
    SizedBox(width: 45, child: Text(d, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.redAccent))),
    Expanded(child: _highlightText(t, size: 14))
  ])));
}