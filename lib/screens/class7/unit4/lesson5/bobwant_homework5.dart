import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class BobWantHomework5 extends StatefulWidget {
  const BobWantHomework5({super.key});

  @override
  State<BobWantHomework5> createState() => _BobWantHomework5State();
}

class _BobWantHomework5State extends State<BobWantHomework5> {
  final FlutterTts _flutterTts = FlutterTts();
  final TextEditingController _ahmedController = TextEditingController();
  final TextEditingController _samiController = TextEditingController();

  // متغيرات تتبع النطق والتلوين
  String? _currentText;
  int? _start, _end;
  bool _isSpeaking = false;

  // منطق الصفحة الثانية
  final Map<String, String?> _selectedPerson = {}; 

  // الإجابات الصحيحة الشاملة (حسب القصة المسموعة)
  final Map<String, String> _storyKey = {
    "Cakes": "Ahmed",
    "Oranges": "Ahmed",
    "Bread": "Neither", 
    "Cheese": "Sami",
    "Meat": "Sami",
    "Juice": "Neither", 
    "Tea": "Ahmed",    
    "Coffee": "Sami",
  };

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.4);

    _flutterTts.setProgressHandler((text, start, end, word) {
      setState(() { 
        _currentText = text; 
        _start = start; 
        _end = end; 
      });
    });

    _flutterTts.setStartHandler(() => setState(() => _isSpeaking = true));
    _flutterTts.setCompletionHandler(() {
      setState(() { 
        _currentText = null; 
        _start = null; 
        _end = null; 
        _isSpeaking = false; 
      });
    });
  }

  Future<void> _speak(String text) async => await _flutterTts.speak(text);

  // ودجت تلوين الكلمات (تستخدم المتغيرات لحل تحذير unused_field)
  Widget _highlightedText(String text, {TextStyle? style}) {
    if (_currentText != text || _start == null || _end == null) {
      return Text(text, style: style);
    }
    return RichText(
      text: TextSpan(
        style: style ?? const TextStyle(color: Colors.black, fontSize: 16),
        children: [
          TextSpan(text: text.substring(0, _start)),
          TextSpan(
            text: text.substring(_start!, _end),
            style: const TextStyle(backgroundColor: Colors.yellow, color: Colors.red, fontWeight: FontWeight.bold),
          ),
          TextSpan(text: text.substring(_end!)),
        ],
      ),
    );
  }

  // دالة التصحيح (تستخدم samiInput لحل تحذير unused_local_variable)
  void _checkWriting() {
    String ahmedInput = _ahmedController.text.toLowerCase().trim();
    String samiInput = _samiController.text.toLowerCase().trim();

    bool ahmedOk = ahmedInput.contains("ahmed") && ahmedInput.contains("likes");
    bool samiOk = samiInput.contains("sami") && samiInput.contains("likes");

    if (ahmedOk && samiOk) {
      _speak("Excellent! Both sentences are correct.");
    } else {
      _speak("Please check your sentences again.");
    }
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Unit 4 Homework", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
          backgroundColor: const Color(0xFFFFECB3),
          elevation: 2,
          bottom: const TabBar(
            labelColor: Colors.deepOrange,
            unselectedLabelColor: Colors.blueGrey,
            indicatorColor: Colors.deepOrange,
            indicatorWeight: 3,
            tabs: [
              Tab(icon: Icon(Icons.edit_note), text: "WB Page 24"),
              Tab(icon: Icon(Icons.hearing), text: "Listening Test"),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildPage24(),
            _buildPage25(),
          ],
        ),
      ),
    );
  }

  // --- الصفحة الأولى: عادت لتصميمها الأصلي الملون ---
  Widget _buildPage24() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Colors.orange.shade50, Colors.white],
        ),
      ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _sectionHeader(Icons.psychology, "A. Think and write.", "قواعد المضارع البسيط"),
            
            _buildGrammarCard(
              title: "Verb: Want (يريد)",
              color: Colors.blue.shade700,
              content: Column(
                children: [
                  _grammarRowGroup("I / You / We / They", "want", ""),
                  const Divider(height: 20),
                  _grammarRowGroup("He / She / It", "wants", ""),
                ],
              ),
            ),
            const SizedBox(height: 15),
            _buildGrammarCard(
              title: "Verb: Like (يحب)",
              color: Colors.teal.shade600,
              content: Column(
                children: [
                  _grammarRowGroup("I / You / We / They", "like", ""),
                  const Divider(height: 20),
                  _grammarRowGroup("He / She / It", "likes", ""),
                ],
              ),
            ),
            const SizedBox(height: 15),
            _buildGrammarCard(
              title: "Negative: Don't / Doesn't like",
              color: Colors.red.shade600,
              content: Column(
                children: [
                  _grammarRowGroup("I / You / We / They", "don't like", ""),
                  const Divider(height: 20),
                  _grammarRowGroup("He / She / It", "doesn't like", ""),
                ],
              ),
            ),
            const SizedBox(height: 25),
            _sectionHeader(Icons.menu_book, "B. Read and write.", "حل جمل الكتاب"),
            _buildModernSolvedLine("1", "Tom likes meat.", "توم يحب اللحم", Icons.person),
            _buildModernSolvedLine("2", "He doesn't like juice.", "هو لا يحب العصير", Icons.no_drinks),
            _buildModernSolvedLine("3", "He wants some water.", "هو يريد بعض الماء", Icons.water_drop),
          ],
        ),
      ),
    );
  }

  // --- الصفحة الثانية: تحدي الاستماع والكتابة ---
  Widget _buildPage25() {
    return Container(
      color: Colors.blue.shade50,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _sectionHeader(Icons.headset, "Listening Challenge", "استمع جيداً ثم حدد من المتحدث"),
            _buildAudioOnlyCard(),
            const SizedBox(height: 20),
            _buildTableHeader(),
            ..._storyKey.keys.map((item) => _buildTableEmojiRow(item)).toList(),
            const SizedBox(height: 30),
            _sectionHeader(Icons.history_edu, "C. Practice Writing", "اكتب الجمل التي سمعتها"),
            _buildWritingSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildAudioOnlyCard() {
    String storyText = "Ahmed says: I like cakes, oranges and tea. "
                       "Sami says: I like cheese, meat and coffee.";
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 30),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(25)),
      child: Column(
        children: [
          Icon(Icons.volume_up, size: 60, color: _isSpeaking ? Colors.orange : Colors.blue),
          const SizedBox(height: 10),
          ElevatedButton(
            onPressed: () => _speak(storyText),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.blue, foregroundColor: Colors.white),
            child: Text(_isSpeaking ? "Listening..." : "Listen to the Story"),
          ),
        ],
      ),
    );
  }

  Widget _buildTableHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: const BoxDecoration(color: Color(0xFF2D3436), borderRadius: BorderRadius.vertical(top: Radius.circular(15))),
      child: const Row(
        children: [
          Expanded(flex: 2, child: Text("  Food", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
          Expanded(flex: 1, child: Center(child: Text("Ahmed", style: TextStyle(color: Colors.orange, fontWeight: FontWeight.bold)))),
          Expanded(flex: 1, child: Center(child: Text("Sami", style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold)))),
        ],
      ),
    );
  }

  Widget _buildTableEmojiRow(String item) {
    return Container(
      color: Colors.white,
      child: Row(
        children: [
          Expanded(flex: 2, child: Padding(padding: const EdgeInsets.all(12), child: Text(item, style: const TextStyle(fontWeight: FontWeight.bold)))),
          Expanded(flex: 1, child: _buildSelectionCell(item, "Ahmed")),
          Expanded(flex: 1, child: _buildSelectionCell(item, "Sami")),
        ],
      ),
    );
  }

  Widget _buildSelectionCell(String item, String person) {
    bool isSelected = _selectedPerson[item] == person;
    bool isCorrect = _storyKey[item] == person;
    return InkWell(
      onTap: () {
        setState(() => _selectedPerson[item] = person);
        _speak(isCorrect ? "Correct" : "Try again");
      },
      child: SizedBox( // حل تحذير sized_box_for_whitespace
        height: 50,
        child: Icon(
          isSelected ? (isCorrect ? Icons.check_circle : Icons.cancel) : Icons.radio_button_off,
          color: isSelected ? (isCorrect ? Colors.green : Colors.red) : Colors.grey.shade300,
        ),
      ),
    );
  }

  Widget _buildWritingSection() {
    return Column(
      children: [
        _writingField(_ahmedController, "Ahmed likes..."),
        const SizedBox(height: 10),
        _writingField(_samiController, "Sami likes..."),
        const SizedBox(height: 15),
        ElevatedButton.icon(
          onPressed: _checkWriting,
          icon: const Icon(Icons.spellcheck),
          label: const Text("Check My Answers"),
        )
      ],
    );
  }

  Widget _writingField(TextEditingController controller, String hint) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(hintText: hint, filled: true, fillColor: Colors.white, border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none)),
    );
  }

  // --- عناصر التصميم المساعدة (الصفحة 1) ---
  Widget _sectionHeader(IconData icon, String title, String sub) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15, left: 5),
      child: Row(
        children: [
          Icon(icon, color: Colors.deepOrange, size: 28),
          const SizedBox(width: 10),
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
            Text(sub, style: const TextStyle(fontSize: 12, color: Colors.grey)),
          ]),
        ],
      ),
    );
  }

  Widget _buildGrammarCard({required String title, required Color color, required Widget content}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: color.withOpacity(0.2))),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4), decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(8)), child: Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13))),
        const SizedBox(height: 15),
        content,
      ]),
    );
  }

  Widget _grammarRowGroup(String pronoun, String verb1, String verb2) {
    return Row(children: [
      Expanded(flex: 2, child: Text(pronoun, style: const TextStyle(fontWeight: FontWeight.bold))),
      Expanded(flex: 2, child: _clickableTaskText(verb1)),
      if (verb2.isNotEmpty) Expanded(flex: 2, child: _clickableTaskText(verb2)),
    ]);
  }

  Widget _clickableTaskText(String text) {
    return InkWell(
      onTap: () => _speak(text),
      child: Container(alignment: Alignment.center, padding: const EdgeInsets.all(6), decoration: BoxDecoration(color: Colors.grey.shade50, borderRadius: BorderRadius.circular(8)), child: _highlightedText(text, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: Colors.indigo))),
    );
  }

  Widget _buildModernSolvedLine(String num, String text, String trans, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15)),
      child: ListTile(
        onTap: () => _speak(text),
        leading: CircleAvatar(backgroundColor: Colors.orange.shade50, child: Text(num, style: const TextStyle(color: Colors.orange))),
        title: _highlightedText(text, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
        subtitle: Text(trans, style: const TextStyle(fontSize: 11)),
        trailing: Icon(icon, color: Colors.orange.shade200),
      ),
    );
  }

  @override
  void dispose() {
    _ahmedController.dispose();
    _samiController.dispose();
    _flutterTts.stop();
    super.dispose();
  }
}