import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:shared_preferences/shared_preferences.dart'; // تأكد من إضافة المكتبة في pubspec.yaml

class Unit2Lesson2TestScreen extends StatefulWidget {
  final Color themeColor;
  const Unit2Lesson2TestScreen({super.key, required this.themeColor});

  @override
  State<Unit2Lesson2TestScreen> createState() => _Unit2Lesson2TestScreenState();
}

class _Unit2Lesson2TestScreenState extends State<Unit2Lesson2TestScreen> {
  final FlutterTts flutterTts = FlutterTts();
  int score = 0;
  int wrong = 0;
  String currentlySpeakingWord = "";
  List<String> _scoreHistory = []; // قائمة تخزين السجل

  Map<int, String> selectedMcqAnswers = {};
  Map<int, String> selectedDirectAnswers = {};

  final List<Map<String, dynamic>> mcqs = [
    {"q": "What is this? ✏️", "options": ["Pen", "Pencil", "Eraser"], "correct": "Pencil"},
    {"q": "What is this? 📖", "options": ["Book", "Bag", "Door"], "correct": "Book"},
    {"q": "What is this? 🎒", "options": ["Chair", "Table", "Bag"], "correct": "Bag"},
    {"q": "What is this? 🖊️", "options": ["Pen", "Pencil", "Ruler"], "correct": "Pen"},
    {"q": "What is this? 🪑", "options": ["Window", "Chair", "Desk"], "correct": "Chair"},
  ];

  final List<Map<String, dynamic>> directQuestions = [
    {"q": "Is this a pen? 🖋️", "ans": "Yes"},
    {"q": "Is this a book? 🍎", "ans": "No"},
    {"q": "What color is the pencil? ✏️ (Yellow)", "ans": "Yellow"},
    {"q": "What is in your hand? 📏", "ans": "Ruler"},
    {"q": "Do you like your school? 🏫", "ans": "Yes"},
  ];

  final Map<String, String> matchingData = {
    "Apple 🍎": "Fruit",
    "Pencil ✏️": "Write",
    "Book 📚": "Read",
    "Bag 🎒": "Carry",
    "Chair 🪑": "Sit",
  };
  List<String> shuffledValues = [];
  Map<String, String?> userMatching = {};

  @override
  void initState() {
    super.initState();
    shuffledValues = matchingData.values.toList()..shuffle();
    _setupTts();
    _loadScoreHistory(); // تحميل السجل عند فتح الصفحة
  }

  // --- دالات حفظ واسترجاع الدرجات محلياً ---
  Future<void> _loadScoreHistory() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      // مفتاح فريد لهذا الاختبار ليكون مستقلاً عن الوحدات الأخرى
      _scoreHistory = prefs.getStringList('unit2_lesson2_history') ?? [];
    });
  }

  Future<void> _saveScoreToHistory() async {
    final prefs = await SharedPreferences.getInstance();
    String timestamp = "${DateTime.now().day}/${DateTime.now().month} ${DateTime.now().hour}:${DateTime.now().minute}";
    String record = "Score: $score/15 ($timestamp)";
    
    _scoreHistory.insert(0, record); // إضافة النتيجة الجديدة في الأعلى
    if (_scoreHistory.length > 10) _scoreHistory = _scoreHistory.sublist(0, 10);
    
    await prefs.setStringList('unit2_lesson2_history', _scoreHistory);
    setState(() {});
  }

  Future<void> _clearHistory() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('unit2_lesson2_history');
    setState(() => _scoreHistory = []);
  }

  void _setupTts() {
    flutterTts.setLanguage("en-US");
    flutterTts.setSpeechRate(0.4);
  }

  Future<void> _speak(String text) async {
    await flutterTts.stop();
    await flutterTts.speak(text);
  }

  void _checkAnswer(bool isCorrect) {
    if (isCorrect) {
      score++;
      _speak("Great! Correct answer.");
    } else {
      wrong++;
      _speak("Oh no! Try again.");
    }
    setState(() {});
    
    // حفظ التلقائي عند اكتمال الـ 15 سؤالاً
    if ((selectedMcqAnswers.length + selectedDirectAnswers.length + userMatching.length) == 15) {
       _saveScoreToHistory();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F4F8),
      appBar: AppBar(
        title: const Text("Unit 2 - Quiz 2", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: widget.themeColor,
        elevation: 0,
        actions: [
          // زر القائمة المنسدلة للسجل (History)
          PopupMenuButton<String>(
            icon: const Icon(Icons.history_edu_rounded, color: Colors.white),
            onSelected: (val) {
              if (val == 'clear') _clearHistory();
            },
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            itemBuilder: (context) {
              if (_scoreHistory.isEmpty) {
                return [const PopupMenuItem(enabled: false, child: Text("No records yet"))];
              }
              return [
                const PopupMenuItem(
                  enabled: false,
                  child: Text("Recent Results 🏆", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue)),
                ),
                const PopupMenuDivider(),
                ..._scoreHistory.map((s) => PopupMenuItem(enabled: false, child: Text(s, style: const TextStyle(fontSize: 13)))),
                const PopupMenuDivider(),
                const PopupMenuItem(value: 'clear', child: Text("Clear History", style: TextStyle(color: Colors.red))),
              ];
            },
          ),
        ],
      ),
      body: Column(
        children: [
          _buildScoreBoard(),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  _buildSectionHeader("Multiple Choice 🧩"),
                  ...Iterable<int>.generate(mcqs.length).map((i) => _buildMCQCard(mcqs[i], i)),
                  const Divider(height: 50),
                  _buildSectionHeader("Direct Questions 🗣️"),
                  ...Iterable<int>.generate(directQuestions.length).map((i) => _buildDirectCard(directQuestions[i], i)),
                  const Divider(height: 50),
                  _buildSectionHeader("Matching Challenge 🔗"),
                  _buildMatchingSection(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // (بقية الـ Widgets المساعدة كما هي تماماً لضمان عدم تغيير منطق التطبيق)
  Widget _buildScoreBoard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: widget.themeColor,
        borderRadius: const BorderRadius.only(bottomLeft: Radius.circular(30), bottomRight: Radius.circular(30)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _scoreItem("Score", score, Colors.white),
          _scoreItem("Mistakes", wrong, Colors.redAccent),
          _scoreItem("Total", 15, Colors.amberAccent),
        ],
      ),
    );
  }

  Widget _scoreItem(String label, dynamic val, Color col) {
    return Column(
      children: [
        Text(label, style: const TextStyle(color: Colors.white70, fontSize: 12)),
        Text("$val", style: TextStyle(color: col, fontSize: 24, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Text(title, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: widget.themeColor)),
    );
  }

  Widget _buildMCQCard(Map<String, dynamic> data, int index) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      margin: const EdgeInsets.only(bottom: 15),
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            GestureDetector(
              onTap: () => _speak(data['q']),
              child: Text(data['q'], style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: data['options'].map<Widget>((opt) {
                Color btnColor = widget.themeColor.withValues(alpha: 0.1);
                if (selectedMcqAnswers[index] == opt) {
                  btnColor = (opt == data['correct']) ? Colors.green : Colors.red;
                }
                return ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: btnColor,
                    foregroundColor: selectedMcqAnswers.containsKey(index) ? Colors.white : Colors.black,
                  ),
                  onPressed: () {
                    setState(() => selectedMcqAnswers[index] = opt);
                    _checkAnswer(opt == data['correct']);
                  },
                  child: Text(opt),
                );
              }).toList(),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildDirectCard(Map<String, dynamic> data, int index) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: IconButton(icon: const Icon(Icons.volume_up), onPressed: () => _speak(data['q'])),
        title: Text(data['q']),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: ["Yes", "No"].map((btn) {
             Color textColor = Colors.blue;
             if (selectedDirectAnswers[index] == btn) {
               textColor = (btn == data['ans']) ? Colors.green : Colors.red;
             }
             return TextButton(
              onPressed: () {
                setState(() => selectedDirectAnswers[index] = btn);
                _checkAnswer(btn == data['ans']);
              },
              child: Text(btn, style: TextStyle(color: textColor, fontWeight: FontWeight.bold)),
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildMatchingSection() {
    return Column(
      children: matchingData.keys.map((key) {
        Color dropdownBg = Colors.transparent;
        if (userMatching[key] != null) {
          dropdownBg = (userMatching[key] == matchingData[key]) ? Colors.green.withValues(alpha: 0.1) : Colors.red.withValues(alpha: 0.1);
        }
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 5),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              ElevatedButton(onPressed: () => _speak(key), child: Text(key)),
              const Icon(Icons.compare_arrows),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                decoration: BoxDecoration(color: dropdownBg, borderRadius: BorderRadius.circular(10)),
                child: DropdownButton<String>(
                  hint: const Text("Match"),
                  value: userMatching[key],
                  underline: const SizedBox(),
                  items: shuffledValues.map((v) => DropdownMenuItem(value: v, child: Text(v))).toList(),
                  onChanged: (val) {
                    setState(() => userMatching[key] = val);
                    _checkAnswer(val == matchingData[key]);
                  },
                ),
              )
            ],
          ),
        );
      }).toList(),
    );
  }
}