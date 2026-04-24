import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'dart:async';
import 'package:shared_preferences/shared_preferences.dart'; // تأكد من إضافة المكتبة في pubspec.yaml

class ClassroomQuizScreen extends StatefulWidget {
  const ClassroomQuizScreen({super.key});

  @override
  State<ClassroomQuizScreen> createState() => _ClassroomQuizScreenState();
}

class _ClassroomQuizScreenState extends State<ClassroomQuizScreen> {
  final FlutterTts _tts = FlutterTts();
  int currentQuestionIndex = 0;
  int correctAnswers = 0;
  int wrongAnswers = 0;
  String? selectedOption;
  bool isAnswered = false;
  List<String> _scoreHistory = []; // قائمة السجل

  final List<Map<String, dynamic>> questions = [
    {"q": "Where is the ball? It is ..... the chair.", "opt": ["on", "next to", "under"], "corr": "under", "type": "chair_under"},
    {"q": "Where is the boy? He is ..... the door.", "opt": ["at", "over", "in"], "corr": "at", "type": "door_at"},
    {"q": "The ball is ..... the boxes.", "opt": ["between", "in", "on"], "corr": "between", "type": "box_between"},
    {"q": "The cat is ..... the bus.", "opt": ["at", "in front of", "between"], "corr": "in front of", "type": "bus_front"},
    {"q": "The bird sits ..... the tree.", "opt": ["under", "on", "at"], "corr": "on", "type": "tree_branch"},
    {"q": "The bank is ..... the hospital.", "opt": ["next to", "since", "over"], "corr": "next to", "type": "bank_hospital"},
    {"q": "I have been here ..... 9:00.", "opt": ["for", "since", "during"], "corr": "since", "type": "time_since"},
    {"q": "I waited ..... 10 minutes.", "opt": ["since", "until", "for"], "corr": "for", "type": "time_for"},
    {"q": "Don't talk ..... the lesson.", "opt": ["during", "over", "between"], "corr": "during", "type": "reading_lesson"},
    {"q": "Wait ..... the bus arrives.", "opt": ["until", "since", "at"], "corr": "until", "type": "wait_bus"},
  ];

  @override
  void initState() {
    super.initState();
    _initTts();
    _loadScoreHistory(); // تحميل السجل عند البدء
  }

  // --- دالات حفظ واسترجاع الدرجات ---
  Future<void> _loadScoreHistory() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      // مفتاح خاص بهذا الاختبار ليكون مستقلاً
      _scoreHistory = prefs.getStringList('classroom_quiz_history') ?? [];
    });
  }

  Future<void> _saveScoreToHistory() async {
    final prefs = await SharedPreferences.getInstance();
    String timestamp = "${DateTime.now().day}/${DateTime.now().month} ${DateTime.now().hour}:${DateTime.now().minute}";
    String record = "Score: $correctAnswers/${questions.length} ($timestamp)";
    
    _scoreHistory.insert(0, record);
    if (_scoreHistory.length > 10) _scoreHistory = _scoreHistory.sublist(0, 10);
    
    await prefs.setStringList('classroom_quiz_history', _scoreHistory);
    setState(() {});
  }

  Future<void> _clearHistory() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('classroom_quiz_history');
    setState(() => _scoreHistory = []);
  }

  void _initTts() async {
    await _tts.setLanguage("en-US");
    await _tts.setSpeechRate(0.4);
    _speakQuestion();
  }

  void _speakQuestion() {
    if (!mounted) return;
    String textToSpeak = questions[currentQuestionIndex]['q'].replaceAll(".....", "blank");
    _tts.speak(textToSpeak);
  }

  void _checkAnswer(String option) async {
    if (isAnswered) return;
    await _tts.stop();
    setState(() {
      selectedOption = option;
      isAnswered = true;
    });

    if (option == questions[currentQuestionIndex]['corr']) {
      correctAnswers++;
      await _tts.speak("Correct!");
    } else {
      wrongAnswers++;
      await _tts.speak("Incorrect!");
    }

    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        if (currentQuestionIndex < questions.length - 1) {
          setState(() {
            currentQuestionIndex++;
            selectedOption = null;
            isAnswered = false;
          });
          _speakQuestion();
        } else {
          _saveScoreToHistory(); // حفظ الدرجة عند النهاية
          _showFinalResult();
        }
      }
    });
  }

  // (بقية الـ Widget الخاص بالرسوم البصرية كما هو في الكود الأصلي)
  Widget _buildVisualScene(String type) {
    return Container(
      height: 200, width: double.infinity,
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 8)]),
      child: Stack(
        alignment: Alignment.center,
        children: [
          if (type == "bank_hospital") ...[
            const Positioned(bottom: 30, left: 50, child: Column(children: [Text("🏦", style: TextStyle(fontSize: 70)), Text("Bank", style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold))])),
            const Positioned(bottom: 30, right: 50, child: Column(children: [Text("🏥", style: TextStyle(fontSize: 70)), Text("Hospital", style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold))])),
            const Positioned(bottom: 10, child: Icon(Icons.compare_arrows, color: Colors.teal)),
          ],
          if (type == "chair_on") ...[
            const Positioned(bottom: 20, child: Text("🪑", style: TextStyle(fontSize: 100))),
            const Positioned(bottom: 65, child: Text("📖", style: TextStyle(fontSize: 40))),
          ],
          if (type == "door_at") ...[
            const Positioned(bottom: 20, left: 80, child: Text("🚪", style: TextStyle(fontSize: 100))),
            const Positioned(bottom: 20, right: 90, child: Text("👦", style: TextStyle(fontSize: 60))),
          ],
          if (type == "bus_front") ...[
            const Positioned(bottom: 20, right: 40, child: Text("🚌", style: TextStyle(fontSize: 110))),
            const Positioned(bottom: 15, left: 60, child: Text("🐈", style: TextStyle(fontSize: 50))),
          ],
          if (type == "tree_branch") ...[
            const Positioned(bottom: 10, child: Text("🌳", style: TextStyle(fontSize: 120))),
            const Positioned(top: 60, right: 135, child: Text("🕊️", style: TextStyle(fontSize: 35))),
          ],
          if (type == "time_since") const Text("🧍 🕘", style: TextStyle(fontSize: 80)),
          if (type == "time_for") const Text("🧍 ⏳", style: TextStyle(fontSize: 80)),
          if (type == "reading_lesson") const Text("👨‍🏫📖", style: TextStyle(fontSize: 90)),
          if (type == "wait_bus") const Text("🧍...🚏...🚌", style: TextStyle(fontSize: 50)),
          if (type == "box_in") ...[const Text("📦", style: TextStyle(fontSize: 90)), const Positioned(top: 65, child: Text("⚽", style: TextStyle(fontSize: 32)))],
          if (type == "chair_under") ...[const Positioned(bottom: 20, child: Text("🪑", style: TextStyle(fontSize: 100))), const Positioned(bottom: 15, child: Text("🐈", style: TextStyle(fontSize: 45)))],
          if (type == "box_between") const Text("📦 ⚽ 📦", style: TextStyle(fontSize: 60)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final q = questions[currentQuestionIndex];
    return Scaffold(
      backgroundColor: const Color(0xFFF0F4F8),
      appBar: AppBar(
        title: const Text("Prepositions Quiz"),
        backgroundColor: Colors.teal,
        centerTitle: true,
        actions: [
          // زر القائمة المنسدلة للسجل
          PopupMenuButton<String>(
            icon: const Icon(Icons.history, color: Colors.white),
            onSelected: (val) => val == 'clear' ? _clearHistory() : null,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            itemBuilder: (context) {
              if (_scoreHistory.isEmpty) return [const PopupMenuItem(enabled: false, child: Text("No records yet"))];
              return [
                const PopupMenuItem(enabled: false, child: Text("Recent Scores 🏆", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.teal))),
                const PopupMenuDivider(),
                ..._scoreHistory.map((s) => PopupMenuItem(enabled: false, child: Text(s, style: const TextStyle(fontSize: 13)))),
                const PopupMenuDivider(),
                const PopupMenuItem(value: 'clear', child: Text("Clear History", style: TextStyle(color: Colors.red))),
              ];
            },
          )
        ],
      ),
      body: Column(
        children: [
          _buildTopBar(),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  _buildVisualScene(q['type']),
                  const SizedBox(height: 25),
                  _buildQuestionBox(q['q']),
                  const SizedBox(height: 25),
                  ...q['opt'].map((o) => _buildOption(o, q['corr'])),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // (بقية الـ Widgets المساعدة كما هي لضمان عدم تغيير الكود الأصلي)
  Widget _buildTopBar() {
    return Container(
      padding: const EdgeInsets.all(15),
      color: Colors.white,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Text("✅ $correctAnswers", style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold, fontSize: 18)),
          Text("${currentQuestionIndex + 1}/${questions.length}", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          Text("❌ $wrongAnswers", style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 18)),
        ],
      ),
    );
  }

  Widget _buildQuestionBox(String text) {
    Widget content;
    if (isAnswered && selectedOption != null) {
      List<String> parts = text.split(".....");
      content = RichText(
        textAlign: TextAlign.center,
        text: TextSpan(
          style: const TextStyle(fontSize: 22, color: Colors.black, fontWeight: FontWeight.bold),
          children: [
            TextSpan(text: parts[0]),
            TextSpan(
              text: selectedOption!.toUpperCase(),
              style: TextStyle(color: selectedOption == questions[currentQuestionIndex]['corr'] ? Colors.green : Colors.red, decoration: TextDecoration.underline),
            ),
            if (parts.length > 1) TextSpan(text: parts[1]),
          ],
        ),
      );
    } else {
      content = Text(text, textAlign: TextAlign.center, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold));
    }
    return Container(
      padding: const EdgeInsets.all(20),
      width: double.infinity,
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15)),
      child: Column(
        children: [
          content,
          IconButton(icon: const Icon(Icons.volume_up, color: Colors.teal, size: 40), onPressed: _speakQuestion),
        ],
      ),
    );
  }

  Widget _buildOption(String opt, String corr) {
    bool isCorr = opt == corr;
    bool isSel = opt == selectedOption;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: SizedBox(
        width: double.infinity, height: 60,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: isAnswered ? (isCorr ? Colors.green : (isSel ? Colors.red : Colors.white)) : Colors.white,
            foregroundColor: isAnswered && (isCorr || isSel) ? Colors.white : Colors.black87,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            elevation: 2,
          ),
          onPressed: () => _checkAnswer(opt),
          child: Text(opt, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        ),
      ),
    );
  }

  void _showFinalResult() async {
    await _tts.setPitch(1.2);
    await _tts.speak("Congratulations! Your score is saved.");
    showDialog(
      // ignore: use_build_context_synchronously
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text("Amazing Effort! 👏"),
        content: Text("You got $correctAnswers correct answers! Check the history icon anytime."),
        actions: [
          Center(child: ElevatedButton(onPressed: () {
            Navigator.pop(context);
            setState(() { currentQuestionIndex = 0; correctAnswers = 0; wrongAnswers = 0; isAnswered = false; selectedOption = null; });
            _speakQuestion();
          }, child: const Text("Play Again")))
        ],
      ),
    );
  }

  @override
  void dispose() { _tts.stop(); super.dispose(); }
}