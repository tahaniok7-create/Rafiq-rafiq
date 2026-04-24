import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:shared_preferences/shared_preferences.dart'; // ✅ إضافة مكتبة التخزين

class CanQuiz6 extends StatefulWidget {
  const CanQuiz6({super.key});

  @override
  State<CanQuiz6> createState() => _CanQuiz6State();
}

class _CanQuiz6State extends State<CanQuiz6> {
  final FlutterTts _flutterTts = FlutterTts();
  int _currentIndex = 0;
  int _correctAnswers = 0;
  int _wrongAnswers = 0;
  bool _isAnswered = false;
  int? _selectedOptionIndex;
  List<String> _scoreHistory = []; // ✅ قائمة لتخزين السجل محلياً

  final List<Map<String, dynamic>> _questions = [
    {"q": "Can I have a cup ..... tea?", "options": ["of", "and", "or"], "correct": 0, "e": "☕"},
    {"q": "I want apples ..... oranges.", "options": ["of", "and", "or"], "correct": 1, "e": "🍎🍊"},
    {"q": "Do you want tea ..... coffee?", "options": ["of", "and", "or"], "correct": 2, "e": "☕❓"},
    {"q": "A glass ..... water, please.", "options": ["of", "and", "or"], "correct": 0, "e": "🥛"},
    {"q": "I like bread ..... cheese.", "options": ["of", "and", "or"], "correct": 1, "e": "🍞🧀"},
    {"q": "Is it hot ..... cold?", "options": ["of", "and", "or"], "correct": 2, "e": "🔥❄️"},
    {"q": "A bottle ..... Pepsi.", "options": ["of", "and", "or"], "correct": 0, "e": "🍾"},
    {"q": "Meat ..... rice is delicious.", "options": ["of", "and", "or"], "correct": 1, "e": "🥩🍚"},
    {"q": "Red ..... blue? Choose one.", "options": ["of", "and", "or"], "correct": 2, "e": "🔴🔵"},
    {"q": "A piece ..... cake.", "options": ["of", "and", "or"], "correct": 0, "e": "🍰"},
    {"q": "Eggs ..... beans for breakfast.", "options": ["of", "and", "or"], "correct": 1, "e": "🥚🥘"},
    {"q": "Do you like cats ..... dogs?", "options": ["of", "and", "or"], "correct": 2, "e": "🐱🐶"},
    {"q": "A bag ..... dates.", "options": ["of", "and", "or"], "correct": 0, "e": "🛍️🌴"},
    {"q": "Chicken ..... chips.", "options": ["of", "and", "or"], "correct": 1, "e": "🍗🍟"},
    {"q": "Are you happy ..... sad?", "options": ["of", "and", "or"], "correct": 2, "e": "😊😢"},
    {"q": "A box ..... eggs.", "options": ["of", "and", "or"], "correct": 0, "e": "📦🥚"},
    {"q": "Milk ..... juice, please.", "options": ["and", "of", "or"], "correct": 0, "e": "🥛🧃"},
    {"q": "Big ..... small?", "options": ["of", "and", "or"], "correct": 2, "e": "🐘🐭"},
    {"q": "A bowl ..... soup.", "options": ["of", "and", "or"], "correct": 0, "e": "🥣"},
    {"q": "Pen ..... pencil.", "options": ["of", "and", "or"], "correct": 1, "e": "🖊️✏️"},
    {"q": "Can I have a glass ..... milk?", "options": ["of", "and", "or"], "correct": 0, "e": "🥛"},
    {"q": "Ice cream ..... chocolate.", "options": ["of", "and", "or"], "correct": 1, "e": "🍦🍫"},
    {"q": "Tea ..... milk?", "options": ["of", "and", "or"], "correct": 2, "e": "🍵🥛"},
    {"q": "A kilo ..... apples.", "options": ["of", "and", "or"], "correct": 0, "e": "🍎"},
    {"q": "Father ..... Mother.", "options": ["of", "and", "or"], "correct": 1, "e": "👨‍👩‍👦"},
  ];

  @override
  void initState() {
    super.initState();
    _initTts();
    _loadScoreHistory(); // ✅ تحميل السجل عند فتح الصفحة
  }

  // ✅ تحميل الدرجات المخزنة لهذا الاختبار تحديداً (مفتاح مستقل)
  Future<void> _loadScoreHistory() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _scoreHistory = prefs.getStringList('can_quiz6_history') ?? [];
    });
  }

  // ✅ حفظ الدرجة الجديدة مع التاريخ
  Future<void> _saveScore() async {
    final prefs = await SharedPreferences.getInstance();
    final now = DateTime.now();
    String formattedDate = "${now.day}/${now.month} ${now.hour}:${now.minute}";
    String record = "Score: $_correctAnswers/${_questions.length} ($formattedDate)";
    
    _scoreHistory.insert(0, record); // إضافة الأحدث في القمة
    await prefs.setStringList('can_quiz6_history', _scoreHistory);
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.4);
  }

  void _speak(String text) async => await _flutterTts.speak(text);

  void _checkAnswer(int index) {
    if (_isAnswered) return;
    setState(() {
      _isAnswered = true;
      _selectedOptionIndex = index;
      if (index == _questions[_currentIndex]['correct']) {
        _correctAnswers++;
        _speak("Excellent! Correct answer.");
      } else {
        _wrongAnswers++;
        _speak("Try again next time.");
      }
    });
  }

  void _nextQuestion() {
    if (_currentIndex < _questions.length - 1) {
      setState(() {
        _currentIndex++;
        _isAnswered = false;
        _selectedOptionIndex = null;
      });
    } else {
      _saveScore(); // ✅ حفظ النتيجة عند الانتهاء
      _showResultDialog();
    }
  }

  void _showResultDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text("Quiz Finished! 🎉", textAlign: TextAlign.center),
        content: Text("Correct: $_correctAnswers\nWrong: $_wrongAnswers", textAlign: TextAlign.center, style: const TextStyle(fontSize: 18)),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text("Finish"),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    var current = _questions[_currentIndex];
    return Scaffold(
      backgroundColor: const Color(0xFFF0F2F5),
      appBar: AppBar(
        title: const Text("Knowledge Quiz - Unit 4"),
        backgroundColor: Colors.redAccent,
        elevation: 0,
        actions: [
          // ✅ الزر المطلوب: قائمة منسدلة لعرض سجل الدرجات
          PopupMenuButton<String>(
            icon: const Icon(Icons.history, color: Colors.white),
            tooltip: "My Records",
            onSelected: (value) {},
            itemBuilder: (BuildContext context) {
              if (_scoreHistory.isEmpty) {
                return [
                  const PopupMenuItem(child: Text("No records yet 📝")),
                ];
              }
              return _scoreHistory.map((String record) {
                return PopupMenuItem<String>(
                  value: record,
                  child: Text(record, style: const TextStyle(fontSize: 14)),
                );
              }).toList();
            },
          ),
        ],
      ),
      body: Column(
        children: [
          _buildScoreBoard(),
          const SizedBox(height: 20),
          _buildQuestionCard(current),
          const Spacer(),
          if (_isAnswered)
            Padding(
              padding: const EdgeInsets.all(20),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  minimumSize: const Size(double.infinity, 55),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                ),
                onPressed: _nextQuestion,
                child: Text(_currentIndex == _questions.length - 1 ? "Show Results" : "Next Question", style: const TextStyle(fontSize: 18, color: Colors.white)),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildScoreBoard() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 15),
      decoration: const BoxDecoration(
        color: Colors.redAccent,
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _scoreItem("Questions", "${_currentIndex + 1}/${_questions.length}", Colors.white),
          _scoreItem("Correct", "$_correctAnswers", Colors.greenAccent),
          _scoreItem("Wrong", "$_wrongAnswers", Colors.orangeAccent),
        ],
      ),
    );
  }

  Widget _scoreItem(String label, String value, Color col) {
    return Column(
      children: [
        Text(label, style: const TextStyle(color: Colors.white70, fontSize: 12)),
        Text(value, style: TextStyle(color: col, fontSize: 20, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildQuestionCard(Map<String, dynamic> current) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 15)],
      ),
      child: Column(
        children: [
          Text(current['e'], style: const TextStyle(fontSize: 60)),
          const SizedBox(height: 15),
          GestureDetector(
            onTap: () => _speak(current['q'].replaceAll("___", "blank")),
            child: Text(
              current['q'],
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 25),
          ...List.generate(3, (index) => _buildOption(index, current['options'][index], current['correct'])),
        ],
      ),
    );
  }

  Widget _buildOption(int index, String text, int correctIndex) {
    Color cardColor = Colors.grey.shade100;
    if (_isAnswered) {
      if (index == correctIndex) {
        cardColor = Colors.green.shade100;
      // ignore: curly_braces_in_flow_control_structures
      } else if (index == _selectedOptionIndex) cardColor = Colors.red.shade100;
    }

    return GestureDetector(
      onTap: () => _checkAnswer(index),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: _isAnswered && index == correctIndex ? Colors.green : Colors.transparent,
            width: 2,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(text, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),
            if (_isAnswered && index == correctIndex) const Icon(Icons.check_circle, color: Colors.green),
            if (_isAnswered && index == _selectedOptionIndex && index != correctIndex) const Icon(Icons.cancel, color: Colors.red),
          ],
        ),
      ),
    );
  }
}