import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FirstQuiz2 extends StatefulWidget {
  const FirstQuiz2({super.key});

  @override
  State<FirstQuiz2> createState() => _FirstQuiz2State();
}

class _FirstQuiz2State extends State<FirstQuiz2> {
  final FlutterTts _flutterTts = FlutterTts();
  int _currentIndex = 0;
  int _score = 0;
  int _wrongAnswers = 0;
  bool _isAnswered = false;
  int? _selectedOptionIndex;
  List<String> _history = [];

  final List<Map<String, dynamic>> _questions = [
    {"q": "What is the ordinal number for 1?", "options": ["1st", "1rd", "1th"], "correct": 0},
    {"q": "How do we write 'Second' in numbers?", "options": ["2st", "2nd", "2th"], "correct": 1},
    {"q": "Which one is 'Third'?", "options": ["3nd", "3th", "3rd"], "correct": 2},
    {"q": "What comes after 4th?", "options": ["5st", "5th", "5rd"], "correct": 1},
    {"q": "Spell the ordinal number 5th:", "options": ["Fiveth", "Fifth", "Fivest"], "correct": 1},
    {"q": "Amna lives on the ..... floor (2nd).", "options": ["Second", "Two", "Secondary"], "correct": 0},
    {"q": "Which is correct?", "options": ["8th", "8st", "8rd"], "correct": 0},
    {"q": "The number after 11th is:", "options": ["12th", "12st", "12nd"], "correct": 0},
    {"q": "How to spell 9th?", "options": ["Nineth", "Ninth", "Ninethth"], "correct": 1},
    {"q": "12th is spelled as:", "options": ["Twelveth", "Twelfth", "Twelfst"], "correct": 1},
    {"q": "What is the 20th?", "options": ["Twentyth", "Twentieth", "Twentyst"], "correct": 1},
    {"q": "The 1st day of the week is Sunday.", "options": ["True", "False"], "correct": 0},
    {"q": "Ali is in the 4th grade.", "options": ["4th", "4nd", "4rd"], "correct": 0},
    {"q": "Which ordinal uses 'rd'?", "options": ["23", "21", "22"], "correct": 0},
    {"q": "I am ..... in the line (1).", "options": ["one", "first", "1th"], "correct": 1},
    {"q": "Spell 8th:", "options": ["Eightth", "Eighth", "Eightest"], "correct": 1},
    {"q": "Which is the last?", "options": ["19th", "20th", "18th"], "correct": 1},
    {"q": "Ordinal for 11 is:", "options": ["11st", "11th", "11rd"], "correct": 1},
    {"q": "Ordinal for 2 is:", "options": ["2nd", "Second", "Both are correct"], "correct": 2},
    {"q": "The short form of Seventh is:", "options": ["7th", "7st", "7rd"], "correct": 0},
  ];

  @override
  void initState() {
    super.initState();
    _loadHistory();
    _speak(_questions[_currentIndex]['q']);
  }

  // تحميل السجل من الذاكرة الدائمة
  Future<void> _loadHistory() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() => _history = prefs.getStringList('quiz_history_2') ?? []);
  }

  // حفظ النتيجة الجديدة
  Future<void> _saveScore() async {
    final prefs = await SharedPreferences.getInstance();
    String entry = "Score: $_score/20 | ${DateTime.now().day}/${DateTime.now().month} ${DateTime.now().hour}:${DateTime.now().minute}";
    _history.insert(0, entry); // إضافة النتيجة في بداية القائمة
    await prefs.setStringList('quiz_history_2', _history);
  }

  void _speak(String text) async {
    await _flutterTts.stop(); // إيقاف أي نطق سابق
    await _flutterTts.setLanguage("en-US");
    await _flutterTts.setSpeechRate(0.4);
    await _flutterTts.speak(text);
  }

  void _handleAnswer(int index) {
    if (_isAnswered) return;
    setState(() {
      _isAnswered = true;
      _selectedOptionIndex = index;
      if (index == _questions[_currentIndex]['correct']) {
        _score++;
      } else {
        _wrongAnswers++;
      }
    });
  }

  void _nextQuestion() {
    _flutterTts.stop(); // إيقاف النطق عند الانتقال
    if (_currentIndex < _questions.length - 1) {
      setState(() {
        _currentIndex++;
        _isAnswered = false;
        _selectedOptionIndex = null;
      });
      _speak(_questions[_currentIndex]['q']);
    } else {
      _saveScore();
      _showResultDialog();
    }
  }

  @override
  Widget build(BuildContext context) {
    var currentQ = _questions[_currentIndex];

    return Scaffold(
      backgroundColor: const Color(0xFFF0F2F5),
      appBar: AppBar(
        title: const Text("Unit 7: Grand Quiz"),
        backgroundColor: const Color(0xFFE91E63),
        actions: [
          IconButton(
            icon: const Icon(Icons.history_rounded, color: Colors.white),
            onPressed: _showHistoryDialog,
            tooltip: "Show History",
          )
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
                  _buildQuestionCard(currentQ),
                  const SizedBox(height: 30),
                  ...List.generate(currentQ['options'].length, (i) => _buildOption(i, currentQ)),
                ],
              ),
            ),
          ),
          _buildFooter(),
        ],
      ),
    );
  }

  Widget _buildScoreBoard() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
      color: Colors.white,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _scoreTile("Correct", _score, Colors.green),
          _scoreTile("Wrong", _wrongAnswers, Colors.red),
          _scoreTile("Progress", "${_currentIndex + 1}/20", Colors.blue),
        ],
      ),
    );
  }

  Widget _scoreTile(String label, dynamic value, Color color) {
    return Column(
      children: [
        Text(label, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 12)),
        Text("$value", style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildQuestionCard(Map currentQ) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
      ),
      child: Column(
        children: [
          const Text("Listen to the question:", style: TextStyle(color: Colors.grey, fontSize: 12)),
          const SizedBox(height: 10),
          Text(currentQ['q'], textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 15),
          IconButton(
            onPressed: () => _speak(currentQ['q']),
            icon: const Icon(Icons.volume_up, color: Colors.pink, size: 40),
          ),
        ],
      ),
    );
  }

  Widget _buildOption(int index, Map currentQ) {
    bool isCorrect = index == currentQ['correct'];
    bool isSelected = _selectedOptionIndex == index;

    Color bgColor = Colors.white;
    if (_isAnswered) {
      if (isCorrect) bgColor = Colors.green.shade50;
      if (isSelected && !isCorrect) bgColor = Colors.red.shade50;
    }

    return GestureDetector(
      onTap: () => _handleAnswer(index),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: _isAnswered && isCorrect ? Colors.green : (_isAnswered && isSelected ? Colors.red : Colors.grey.shade300),
            width: 2,
          ),
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 15,
              backgroundColor: _isAnswered && isCorrect ? Colors.green : Colors.grey.shade200,
              child: Text(String.fromCharCode(65 + index), style: const TextStyle(fontSize: 12, color: Colors.black)),
            ),
            const SizedBox(width: 15),
            Expanded(child: Text(currentQ['options'][index], style: const TextStyle(fontSize: 18))),
            if (_isAnswered && isCorrect) const Icon(Icons.check_circle, color: Colors.green),
            if (_isAnswered && isSelected && !isCorrect) const Icon(Icons.cancel, color: Colors.red),
          ],
        ),
      ),
    );
  }

  Widget _buildFooter() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFE91E63),
          minimumSize: const Size(double.infinity, 55),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        ),
        onPressed: _isAnswered ? _nextQuestion : null,
        child: Text(_currentIndex < _questions.length - 1 ? "Next Question" : "See Results",
            style: const TextStyle(fontSize: 18, color: Colors.white)),
      ),
    );
  }

  void _showResultDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text("Quiz Finished! 🏁", textAlign: TextAlign.center),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text("$_score / 20", style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold, color: Colors.pink)),
            const SizedBox(height: 10),
            Text(_score >= 15 ? "Excellent! 🌟" : "Good job! Keep practicing! 💪", textAlign: TextAlign.center),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Close")),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                _currentIndex = 0;
                _score = 0;
                _wrongAnswers = 0;
                _isAnswered = false;
                _selectedOptionIndex = null;
              });
              _speak(_questions[0]['q']);
            },
            child: const Text("Try Again"),
          ),
        ],
      ),
    );
  }

  void _showHistoryDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Row(
          children: [
            Icon(Icons.history, color: Colors.pink),
            SizedBox(width: 10),
            Text("Quiz History"),
          ],
        ),
        content: SizedBox(
          width: double.maxFinite,
          child: _history.isEmpty
              ? const Padding(
                  padding: EdgeInsets.all(20),
                  child: Text("No scores recorded yet.", textAlign: TextAlign.center),
                )
              : ListView.separated(
                  shrinkWrap: true,
                  itemCount: _history.length,
                  separatorBuilder: (_, __) => const Divider(),
                  itemBuilder: (context, i) => ListTile(
                    leading: const Icon(Icons.emoji_events, color: Colors.amber),
                    title: Text(_history[i], style: const TextStyle(fontWeight: FontWeight.bold)),
                  ),
                ),
        ),
        actions: [
          TextButton(
            onPressed: () async {
              final prefs = await SharedPreferences.getInstance();
              await prefs.remove('quiz_history_2');
              setState(() => _history = []);
              // ignore: use_build_context_synchronously
              Navigator.pop(context);
            },
            child: const Text("Clear All", style: TextStyle(color: Colors.red)),
          ),
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Close")),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _flutterTts.stop(); // 🛑 إيقاف النطق تماماً عند الخروج من الصفحة
    super.dispose();
  }
}