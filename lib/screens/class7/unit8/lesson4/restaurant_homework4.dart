import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class RestaurantHomework4 extends StatefulWidget {
  const RestaurantHomework4({super.key});

  @override
  State<RestaurantHomework4> createState() => _RestaurantHomework4State();
}

class _RestaurantHomework4State extends State<RestaurantHomework4> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final FlutterTts _flutterTts = FlutterTts();
  
  final Map<int, String?> _answers = {};

  // --- بيانات الصفحة الأولى ---
  final List<String> _fullStory = [
    "Ali went to the Sheba Restaurant with his father. Ali had a sandwich.",
    "Aisha went to the park. She had an orange juice and a burger.",
    "Tim was hungry. He had a cheese sandwich and some orange juice.",
    "Fatma and Salwa were in town. They went to the Park Restaurant for lunch."
  ];

  final List<List<String>> _activity1Groups = [
    ["Ali went to the Sheba Restaurant.", "He had a sandwich."],
    ["Aisha had an apple juice.", "She had a burger."],
    ["Tim had a cheese sandwich.", "He had an orange juice."],
    ["Fatma and Salwa went to the Beach Restaurant.", "They went to the Park Restaurant."]
  ];

  String? _currentlySpeakingText;
  int? _currentWordIndex;
  List<String> _currentWords = [];
  bool _isPlayingStory = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _initTts();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.4);
    _flutterTts.setProgressHandler((String text, int start, int end, String word) {
      if (mounted) {
        setState(() {
          _currentWordIndex = _currentWords.indexWhere((element) => 
            element.replaceAll(RegExp(r'[?.,]'), '') == word.replaceAll(RegExp(r'[?.,]'), ''));
        });
      }
    });
    _flutterTts.setCompletionHandler(() {
      if (mounted) {
        setState(() {
          _currentWordIndex = null;
          if (!_isPlayingStory) _currentlySpeakingText = null;
        });
      }
    });
  }

  Future<void> _playFullStory() async {
    setState(() => _isPlayingStory = true);
    for (String sentence in _fullStory) {
      if (!mounted || !_isPlayingStory) break;
      _currentWords = sentence.split(" ");
      setState(() { _currentlySpeakingText = sentence; _currentWordIndex = null; });
      await _flutterTts.speak(sentence);
      await Future.delayed(Duration(milliseconds: (sentence.length * 80).toInt() + 500));
    }
    if (mounted) setState(() { _isPlayingStory = false; _currentlySpeakingText = null; });
  }

  Future<void> _speak(String text) async {
    await _flutterTts.stop();
    setState(() {
      _isPlayingStory = false;
      _currentlySpeakingText = text;
      _currentWords = text.split(" ");
      _currentWordIndex = null;
    });
    await _flutterTts.speak(text);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _flutterTts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Unit 8.5 - Restaurant", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: Colors.blueGrey.shade800,
        iconTheme: const IconThemeData(color: Colors.white),
        bottom: TabBar(
          controller: _tabController,
          labelColor: Colors.orange,
          unselectedLabelColor: Colors.white70,
          indicatorColor: Colors.orange,
          tabs: const [
            Tab(text: "Listen and do"),
            Tab(text: "Read and talk"),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildActivity1(),
          _buildActivity2(),
        ],
      ),
    );
  }

  // --- واجهة الصفحة الأولى ---
  Widget _buildActivity1() {
    return ListView(
      padding: const EdgeInsets.all(15),
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.orange.shade50,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.orange.shade200),
          ),
          child: Column(
            children: [
              const Text("📖 The Story", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.orange, fontSize: 16)),
              const SizedBox(height: 8),
              ElevatedButton.icon(
                onPressed: _isPlayingStory ? null : _playFullStory,
                icon: Icon(_isPlayingStory ? Icons.record_voice_over : Icons.play_circle_fill),
                label: Text(_isPlayingStory ? "Listening..." : "Listen to the Story"),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.orange, foregroundColor: Colors.white, elevation: 0),
              ),
              if (_isPlayingStory)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: _buildAnimatedText(_currentlySpeakingText ?? ""),
                ),
            ],
          ),
        ),
        const SizedBox(height: 25),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text("Listen and do.", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            Row(children: [_statusIcon("Yes = ✔", Colors.green), const SizedBox(width: 10), _statusIcon("No = ✘", Colors.red)]),
          ],
        ),
        const SizedBox(height: 15),
        _buildExerciseGroup(0, ["👨‍🦳", "👦"]),
        _buildExerciseGroup(1, ["🧕", "👧"]),
        _buildExerciseGroup(2, ["🤵‍♂️"]),
        _buildExerciseGroup(3, ["👭"]),
      ],
    );
  }

  // --- واجهة الصفحة الثانية (معدلة لتشمل نطق كل الكلمات) ---
  Widget _buildActivity2() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text("A. Listen, read and talk.", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 20),
        
        _buildDialogueStep(Icons.help_outline, "What did you do yesterday?", isQuestion: true),
        _buildArrow(),
        _buildDialogueStep(Icons.circle, "I went to a restaurant.", isQuestion: false),
        _buildArrow(),
        _buildDialogueStep(Icons.help_outline, "What did you have?", isQuestion: true),
        _buildArrow(),
        
        Container(
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade300, style: BorderStyle.solid),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Column(
            children: [
              GestureDetector(
                onTap: () => _speak("I had a burger, an egg sandwich, some chicken and some juice."),
                child: Row(
                  children: [
                    const Icon(Icons.circle, size: 12),
                    const SizedBox(width: 10),
                    Expanded(child: _buildAnimatedText("I had a burger, an egg sandwich, some chicken and some juice.")),
                  ],
                ),
              ),
              const SizedBox(height: 15),
              Wrap(
                spacing: 15,
                runSpacing: 10,
                alignment: WrapAlignment.center,
                children: [
                  _foodItem("🍔", "a burger"),
                  _foodItem("🥪", "an egg sandwich"),
                  _foodItem("🥪", "a cheese sandwich"),
                  _foodItem("🍗", "some chicken"),
                  _foodItem("🍹", "some juice"),
                ],
              ),
            ],
          ),
        ),
        
        _buildArrow(),
        _buildDialogueStep(Icons.help_outline, "Was it good?", isQuestion: true),
        
        const SizedBox(height: 15),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Expanded(child: _buildDialogueStep(Icons.circle, "Yes, it was great.", isQuestion: false)),
            Expanded(child: _buildDialogueStep(Icons.circle, "No, it was terrible.", isQuestion: false)),
          ],
        ),

        const Divider(height: 50),
        const Text("📝 Important Words (الكلمات الهامة)", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blueGrey)),
        const SizedBox(height: 10),
        _buildVocabularyList(),

        const SizedBox(height: 30),
        const Text("B. Find the words.", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        _buildWordSearchList(),
      ],
    );
  }

  // --- ويدجت مساعدة للصفحة الثانية ---
  Widget _buildDialogueStep(IconData icon, String text, {required bool isQuestion}) {
    return GestureDetector(
      onTap: () => _speak(text),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Icon(icon, size: isQuestion ? 18 : 10, color: isQuestion ? Colors.orange : Colors.black),
            ),
            const SizedBox(width: 10),
            Expanded(child: _buildAnimatedText(text)),
          ],
        ),
      ),
    );
  }

  Widget _buildArrow() => const Icon(Icons.arrow_downward, color: Colors.grey, size: 20);

  Widget _foodItem(String emoji, String label) {
    return GestureDetector(
      onTap: () => _speak(label),
      child: Column(
        children: [
          Text(emoji, style: const TextStyle(fontSize: 24)),
          _buildAnimatedText(label),
        ],
      ),
    );
  }

  Widget _buildVocabularyList() {
    Map<String, String> words = {
      "Yesterday": "أمس",
      "Restaurant": "مطعم",
      "Great": "رائع / ممتاز",
      "Terrible": "سيء جداً / فظيع",
      "Had": "تناول / أكل (ماضي)",
    };
    return Column(
      children: words.entries.map((e) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: GestureDetector(
          onTap: () => _speak(e.key),
          child: Row(
            children: [
              _buildAnimatedText(e.key),
              const Text(" = "),
              Text(e.value, style: const TextStyle(color: Colors.blueGrey)),
            ],
          ),
        ),
      )).toList(),
    );
  }

  Widget _buildWordSearchList() {
    List<Map<String, String>> searchWords = [
      {"code": "xjpraye", "word": "pray"}, {"code": "tworkru", "word": "work"},
      {"code": "bsvisitb", "word": "visit"}, {"code": "dphonehl", "word": "phone"},
      {"code": "iqdrivet", "word": "drive"}, {"code": "pdbuyz", "word": "buy"},
      {"code": "ghavedl", "word": "have"}, {"code": "sfreadp", "word": "read"},
    ];
    return Wrap(
      spacing: 20,
      children: searchWords.map((item) => GestureDetector(
        onTap: () => _speak(item['word']!),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(item['code']!, style: const TextStyle(color: Colors.grey, decoration: TextDecoration.lineThrough, fontSize: 12)),
            const Icon(Icons.arrow_right, size: 14),
            _buildAnimatedText(item['word']!),
          ],
        ),
      )).toList(),
    );
  }

  // --- توابع المساعدة العامة ---
  Widget _buildExerciseGroup(int groupIndex, List<String> emojis) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            height: 60,
            constraints: const BoxConstraints(minWidth: 60),
            decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(8), border: Border.all(color: Colors.grey.shade300)),
            child: Row(mainAxisSize: MainAxisSize.min, children: emojis.map((e) => Text(e, style: const TextStyle(fontSize: 20))).toList()),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              children: List.generate(2, (sentenceIndex) {
                int uniqueId = (groupIndex * 2) + sentenceIndex;
                String text = _activity1Groups[groupIndex][sentenceIndex];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    children: [
                      Expanded(child: GestureDetector(onTap: () => _speak(text), child: _buildAnimatedText(text))),
                      _buildAnswerDropdown(uniqueId),
                    ],
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAnswerDropdown(int id) {
    return Container(
      margin: const EdgeInsets.only(left: 8),
      padding: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(border: Border.all(color: Colors.grey.shade300), borderRadius: BorderRadius.circular(4)),
      child: DropdownButtonHideUnderline(
        child: SizedBox(
          height: 30,
          child: DropdownButton<String>(
            value: _answers[id],
            hint: const Text("?", style: TextStyle(fontSize: 14)),
            items: ["✔", "✘"].map((String value) => DropdownMenuItem<String>(value: value, child: Text(value, style: TextStyle(color: value == "✔" ? Colors.green : Colors.red, fontWeight: FontWeight.bold, fontSize: 14)))).toList(),
            onChanged: (val) => setState(() => _answers[id] = val),
          ),
        ),
      ),
    );
  }

  Widget _buildAnimatedText(String text) {
    bool isSpeakingThis = _currentlySpeakingText == text;
    List<String> words = text.split(" ");
    return Wrap(
      children: words.asMap().entries.map((entry) {
        bool isHighlighted = isSpeakingThis && _currentWordIndex == entry.key;
        return Text(
          "${entry.value} ",
          style: TextStyle(
            fontSize: 14,
            color: isHighlighted ? Colors.blue.shade800 : Colors.black87,
            fontWeight: isHighlighted ? FontWeight.bold : FontWeight.normal,
            backgroundColor: isHighlighted ? Colors.yellow.shade100 : Colors.transparent,
          ),
        );
      }).toList(),
    );
  }

  Widget _statusIcon(String label, Color color) {
    return Text(label, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 13));
  }
}