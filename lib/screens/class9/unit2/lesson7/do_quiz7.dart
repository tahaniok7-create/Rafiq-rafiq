import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:shared_preferences/shared_preferences.dart';


class DoQuiz7 extends StatefulWidget {
  const DoQuiz7({super.key});

  @override
  State<DoQuiz7> createState() => _DoQuiz7State();
}

class _DoQuiz7State extends State<DoQuiz7> {
  final FlutterTts _flutterTts = FlutterTts();
  int _currentIndex = 0;
  int _score = 0;
  int _wrongAnswers = 0;
  bool _isAnswered = false;
  int? _selectedAnswerIndex;
  List<String> _history = [];

  final List<Map<String, dynamic>> _questions = [
    // القواعد (Can you / Have got to)
    {"q": "Can you .... the dishes, please?", "o": ["wash", "washing", "washed"], "a": 0},
    {"q": "I'm sorry, I ..... wash the dishes.", "o": ["has got to", "have got to", "got to"], "a": 1},
    {"q": "..... you water the plants, please?", "o": ["Do", "Are", "Can"], "a": 2},
    {"q": "Tom ..... tidy his room soon.", "o": ["have got to", "has got to", "is got to"], "a": 1},
    {"q": "Can you help me? - Yes, ......", "o": ["of course", "no", "can't"], "a": 0},
    // المفردات
    {"q": "To make a chair fixed again is to ..... it.", "o": ["water", "mend", "take down"], "a": 1},
    {"q": "We ..... the plants when they are dry.", "o": ["water", "wash", "put"], "a": 0},
    {"q": "Please ..... your clothes away in the cupboard.", "o": ["take", "put", "mend"], "a": 1},
    {"q": "He is taking the posters ..... the wall.", "o": ["up", "down", "in"], "a": 1},
    {"q": "The room is very ...... We must tidy it.", "o": ["clean", "untidy", "nice"], "a": 1},
    // مكملة لـ 20 سؤال
    {"q": "Could you ..... the door, please?", "o": ["open", "opening", "opens"], "a": 0},
    {"q": "I ..... tidy my room now.", "o": ["'ve got to", "'s got to", "am got to"], "a": 0},
    {"q": "..... you mind helping me?", "o": ["Can", "Could", "Would"], "a": 2},
    {"q": "Can you put ..... pictures up?", "o": ["some", "any", "a"], "a": 0},
    {"q": "I'm ..... I can't help you now.", "o": ["sorry", "afraid", "happy"], "a": 1},
    {"q": "What ..... Tom got to do?", "o": ["have", "is", "has"], "a": 2},
    {"q": "Can you ..... a chair?", "o": ["mending", "mend", "mended"], "a": 1},
    {"q": "I've got to ..... the room.", "o": ["tidy", "tidied", "tidying"], "a": 0},
    {"q": "Sure, I ..... help you.", "o": ["can", "am", "got"], "a": 0},
    {"q": "Why ..... you play football? - Because I'm busy.", "o": ["can't", "don't", "aren't"], "a": 0},
  ];

  @override
  void initState() {
    super.initState();
    _loadHistory();
  }

  // تخزين الدرجات
  Future<void> _loadHistory() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _history = prefs.getStringList('quiz_history') ?? [];
    });
  }

  Future<void> _saveScore() async {
    final prefs = await SharedPreferences.getInstance();
    String date = DateTime.now().toString().substring(0, 16);
    _history.add("Date: $date | Score: $_score/20");
    await prefs.setStringList('quiz_history', _history);
  }

  Future<void> _speak(String text) async {
    await _flutterTts.speak(text);
  }

  void _checkAnswer(int index) {
    if (_isAnswered) return;
    setState(() {
      _isAnswered = true;
      _selectedAnswerIndex = index;
      if (index == _questions[_currentIndex]['a']) {
        _score++;
      } else {
        _wrongAnswers++;
      }
    });
  }

  void _nextQuestion() {
    if (_currentIndex < _questions.length - 1) {
      setState(() {
        _currentIndex++;
        _isAnswered = false;
        _selectedAnswerIndex = null;
      });
    } else {
      _saveScore();
      _showResultDialog();
    }
  }

  @override
  Widget build(BuildContext context) {
    double progress = (_currentIndex + 1) / _questions.length;

    return Scaffold(
      backgroundColor: const Color(0xFFF0F2F5),
      appBar: AppBar(
        title: const Text("Unit 2 Quiz", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFFFF5722),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: _showHistoryDialog,
          )
        ],
      ),
      body: Column(
        children: [
          LinearProgressIndicator(value: progress, backgroundColor: Colors.orange.shade100, color: Colors.orange),
          _buildScoreBoard(),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  _buildQuestionCard(),
                  const SizedBox(height: 20),
                  ...List.generate(3, (index) => _buildOptionButton(index)),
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
      padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 25),
      color: Colors.white,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _scoreItem("Correct", _score, Colors.green),
          _scoreItem("Wrong", _wrongAnswers, Colors.red),
          _scoreItem("Question", "${_currentIndex + 1}/20", Colors.blue),
        ],
      ),
    );
  }

  Widget _scoreItem(String label, dynamic value, Color color) {
    return Column(
      children: [
        Text(label, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 12)),
        Text("$value", style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildQuestionCard() {
    return GestureDetector(
      onTap: () => _speak(_questions[_currentIndex]['q']),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(25),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
        ),
        child: Column(
          children: [
            const Icon(Icons.volume_up, color: Colors.orange, size: 30),
            const SizedBox(height: 15),
            Text(
              _questions[_currentIndex]['q'],
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600, height: 1.4),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOptionButton(int index) {
    Color btnColor = Colors.white;
    if (_isAnswered) {
      if (index == _questions[_currentIndex]['a']) {
        btnColor = Colors.green.shade100;
      } else if (index == _selectedAnswerIndex) {
        btnColor = Colors.red.shade100;
      }
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: () => _checkAnswer(index),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: btnColor,
            borderRadius: BorderRadius.circular(15),
            border: Border.all(
              color: _isAnswered && index == _questions[_currentIndex]['a'] 
                  ? Colors.green 
                  : (_isAnswered && index == _selectedAnswerIndex ? Colors.red : Colors.grey.shade300),
              width: 2,
            ),
          ),
          child: Text(
            _questions[_currentIndex]['o'][index],
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          ),
        ),
      ),
    );
  }

  Widget _buildFooter() {
    return Container(
      padding: const EdgeInsets.all(20),
      child: ElevatedButton(
        onPressed: _isAnswered ? _nextQuestion : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFFF5722),
          minimumSize: const Size(double.infinity, 55),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        ),
        child: Text(_currentIndex == 19 ? "Show Results" : "Next Question", 
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
      ),
    );
  }

  void _showResultDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text("Quiz Completed! 🎉", textAlign: TextAlign.center),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text("Your Score: $_score / 20", style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Text(_score >= 10 ? "Great Job! 💪" : "Keep Practicing! 📚"),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, 'exit'), child: const Text("Exit")),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                _currentIndex = 0;
                _score = 0;
                _wrongAnswers = 0;
                _isAnswered = false;
              });
            },
            child: const Text("Restart"),
          ),
        ],
      ),
    ).then((value) { if (value == 'exit') Navigator.pop(context); });
  }

  void _showHistoryDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Row(
          children: [Icon(Icons.insights, color: Colors.orange), SizedBox(width: 10), Text("Level Tracking")],
        ),
        content: SizedBox(
          width: double.maxFinite,
          child: _history.isEmpty 
            ? const Text("No scores recorded yet.")
            : ListView.builder(
                shrinkWrap: true,
                itemCount: _history.length,
                itemBuilder: (context, index) => ListTile(
                  leading: const Icon(Icons.stars, color: Colors.amber),
                  title: Text(_history[index]),
                ),
              ),
        ),
        actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text("Close"))],
      ),
    );
  }
}