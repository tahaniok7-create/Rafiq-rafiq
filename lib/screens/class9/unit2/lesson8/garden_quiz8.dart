import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GardenQuiz8 extends StatefulWidget {
  const GardenQuiz8({super.key});

  @override
  State<GardenQuiz8> createState() => _GardenQuiz8State();
}

class _GardenQuiz8State extends State<GardenQuiz8> {
  final FlutterTts _flutterTts = FlutterTts();
  
  // بيانات الاختبار (20 سؤال متنوع)
  final List<Map<String, dynamic>> _questions = [
    {'q': 'What tool is used for digging soil with a flat blade?', 'o': ['Spade', 'Hose', 'Fork'], 'a': 0},
    {'q': 'Natural fertilizer from farm animals is called...', 'o': ['Chemicals', 'Manure', 'Seeds'], 'a': 1},
    {'q': 'What is the opposite of "Artificial"?', 'o': ['Hard', 'Natural', 'Young'], 'a': 1},
    {'q': 'Wild plants that grow where they are not wanted are...', 'o': ['Flowers', 'Weeds', 'Vegetables'], 'a': 1},
    {'q': 'A long plastic tube used to carry water is a...', 'o': ['Hose', 'Hoe', 'Spade'], 'a': 0},
    {'q': 'What is the opposite of "First"?', 'o': ['Last', 'Top', 'Bottom'], 'a': 0},
    {'q': 'To break up and move soil using a tool is to...', 'o': ['Plant', 'Dig', 'Appear'], 'a': 1},
    {'q': 'Small parts from which new plants grow are...', 'o': ['Manure', 'Seeds', 'Soil'], 'a': 1},
    {'q': 'When should you water the plants?', 'o': ['At noon', 'In the evening', 'In the morning'], 'a': 1},
    {'q': 'What is the opposite of "Give"?', 'o': ['Save', 'Take', 'Kill'], 'a': 1},
    {'q': 'Material added to soil to help plants grow is...', 'o': ['Water', 'Fertilizer', 'Dust'], 'a': 1},
    {'q': 'The top layer of the earth is called...', 'o': ['Soil', 'Manure', 'Spade'], 'a': 0},
    {'q': 'A container used for watering plants is a...', 'o': ['Watering can', 'Bucket', 'Hose'], 'a': 0},
    {'q': 'What is the opposite of "Hard"?', 'o': ['Cold', 'Easy', 'Old'], 'a': 1},
    {'q': 'What tool has long metal points for breaking soil?', 'o': ['Hoe', 'Fork', 'Spade'], 'a': 1},
    {'q': 'What is the opposite of "Kill"?', 'o': ['Save', 'Take', 'Give'], 'a': 0},
    {'q': 'A long-handled tool used to remove weeds is a...', 'o': ['Hoe', 'Hose', 'Fork'], 'a': 0},
    {'q': 'What is the opposite of "Top"?', 'o': ['Bottom', 'Last', 'Cold'], 'a': 0},
    {'q': 'What is the opposite of "Young"?', 'o': ['Old', 'New', 'Small'], 'a': 0},
    {'q': 'When plants start to come out of soil, they...', 'o': ['Die', 'Appear', 'Dig'], 'a': 1},
  ];

  int _currentIndex = 0;
  int _score = 0;
  int _wrong = 0;
  int? _selectedAnswer;
  bool _isAnswered = false;
  List<String> _history = [];

  @override
  void initState() {
    super.initState();
    _loadHistory();
    _initTts();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.4);
  }

  Future<void> _loadHistory() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _history = prefs.getStringList('quiz_history') ?? [];
    });
  }

  Future<void> _saveScore() async {
    final prefs = await SharedPreferences.getInstance();
    String date = DateFormat('yyyy-MM-dd kk:mm').format(DateTime.now());
    _history.insert(0, "Date: $date | Score: $_score/20");
    await prefs.setStringList('quiz_history', _history);
  }

  void _checkAnswer(int index) {
    if (_isAnswered) return;
    setState(() {
      _selectedAnswer = index;
      _isAnswered = true;
      if (index == _questions[_currentIndex]['a']) {
        _score++;
      } else {
        _wrong++;
      }
    });
  }

  void _nextQuestion() {
    if (_currentIndex < _questions.length - 1) {
      setState(() {
        _currentIndex++;
        _selectedAnswer = null;
        _isAnswered = false;
      });
    } else {
      _saveScore();
      _showResultDialog();
    }
  }

  void _resetQuiz() {
    setState(() {
      _currentIndex = 0;
      _score = 0;
      _wrong = 0;
      _selectedAnswer = null;
      _isAnswered = false;
    });
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    var currentQ = _questions[_currentIndex];

    return Scaffold(
      backgroundColor: const Color(0xFFF0F4F0),
      appBar: AppBar(
        title: const Text('Garden Master Quiz', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.green[800],
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: _showHistorySheet,
            tooltip: "عرض الدرجات السابقة",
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
                  const SizedBox(height: 25),
                  ...List.generate(3, (index) => _buildOptionButton(index, currentQ)),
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
      decoration: BoxDecoration(
        color: Colors.green[800],
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(30)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _scoreItem("Questions", "${_currentIndex + 1}/20", Colors.white),
          _scoreItem("Correct", "$_score", Colors.greenAccent),
          _scoreItem("Wrong", "$_wrong", Colors.redAccent),
        ],
      ),
    );
  }

  Widget _scoreItem(String label, String value, Color color) {
    return Column(
      children: [
        Text(label, style: const TextStyle(color: Colors.white70, fontSize: 12)),
        Text(value, style: TextStyle(color: color, fontSize: 18, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildQuestionCard(Map<String, dynamic> currentQ) {
    return InkWell(
      onTap: () => _flutterTts.speak(currentQ['q']),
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
            const Icon(Icons.volume_up, color: Colors.green, size: 30),
            const SizedBox(height: 15),
            Text(
              currentQ['q'],
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOptionButton(int index, Map<String, dynamic> currentQ) {
    Color btnColor = Colors.white;
    Color textColor = const Color(0xFF2D3748); 
    IconData? icon;

    if (_isAnswered) {
      if (index == currentQ['a']) {
        btnColor = Colors.green.shade50;
        textColor = Colors.green.shade900;
        icon = Icons.check_circle_rounded;
      } else if (_selectedAnswer == index) {
        btnColor = Colors.red.shade50;
        textColor = Colors.red.shade900;
        icon = Icons.cancel_rounded;
      }
    }

    return AnimatedContainer(
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
      margin: const EdgeInsets.only(bottom: 16),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: btnColor,
          foregroundColor: textColor,
          elevation: _isAnswered ? 1 : 3,
          shadowColor: Colors.black26,
          padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 20),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
            side: BorderSide(
              color: _isAnswered 
                  ? (index == currentQ['a'] ? Colors.green : (_selectedAnswer == index ? Colors.red : Colors.transparent))
                  : Colors.transparent,
              width: 2,
            ),
          ),
        ),
        onPressed: () => _checkAnswer(index),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Align(
              alignment: Alignment.center,
              child: Text(
                currentQ['o'][index],
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  color: textColor,
                  letterSpacing: 0.5,
                ),
              ),
            ),
            if (icon != null)
              Positioned(
                right: 0,
                child: Icon(icon, color: icon == Icons.check_circle_rounded ? Colors.green : Colors.red, size: 26),
              ),
            Positioned(
              left: 0,
              child: Text(
                String.fromCharCode(65 + index),
                style: TextStyle(
                  color: textColor.withOpacity(0.3),
                  fontWeight: FontWeight.w900,
                  fontSize: 14,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFooter() {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: SizedBox(
        width: double.infinity,
        height: 55,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: _isAnswered ? Colors.green[700] : Colors.grey,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          ),
          onPressed: _isAnswered ? _nextQuestion : null,
          child: Text(
            _currentIndex == _questions.length - 1 ? "Finish Quiz" : "Next Question",
            style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }

  void _showResultDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text("Quiz Completed!", textAlign: TextAlign.center),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.emoji_events, color: Colors.orange, size: 80),
            const SizedBox(height: 15),
            Text("Your Score: $_score / 20", style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 5),
            Text("Correct: $_score | Wrong: $_wrong", style: const TextStyle(color: Colors.grey)),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Exit")),
          ElevatedButton(onPressed: _resetQuiz, child: const Text("Retry")),
        ],
      ),
    );
  }

  void _showHistorySheet() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(25))),
      builder: (context) => Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const Text("Your Grade History", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const Divider(),
            Expanded(
              child: _history.isEmpty 
                ? const Center(child: Text("No records found yet."))
                : ListView.builder(
                    itemCount: _history.length,
                    itemBuilder: (context, index) => Card(
                      child: ListTile(
                        leading: const Icon(Icons.star, color: Colors.orange),
                        title: Text(_history[index]),
                      ),
                    ),
                  ),
            ),
          ],
        ),
      ),
    );
  }
}