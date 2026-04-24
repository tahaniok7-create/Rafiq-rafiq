import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'dart:math';
import 'package:shared_preferences/shared_preferences.dart'; // ✅ مكتبة التخزين

class Quiz5Swim extends StatefulWidget {
  const Quiz5Swim({super.key});

  @override
  State<Quiz5Swim> createState() => _Quiz5SwimState();
}

class _Quiz5SwimState extends State<Quiz5Swim> {
  final FlutterTts _tts = FlutterTts();
  int _currentQuestionIndex = 0;
  int _score = 0;
  int _wrongAnswers = 0;
  bool _isAnswered = false;
  int? _selectedAnswerIndex;
  String _feedbackMessage = "";
  List<String> _scoreHistory = []; // ✅ قائمة السجل

  final List<String> _encouragements = ["Excellent! 🌟", "Well Done! ✅", "You're a Hero! 🦸‍♂️", "Great Job! 🔥", "Amazing! 🚀"];
  final List<String> _tryAgainMessages = ["Try again! 💪", "You can do it! ✨", "Almost there! 🎯", "Don't give up! 🌈"];

  @override
  void initState() {
    super.initState();
    _tts.setLanguage("en-US");
    _tts.setSpeechRate(0.4);
    _loadScoreHistory(); // ✅ تحميل السجل عند البدء
  }

  // ✅ وظائف التخزين المحلي لدرجات الطالب
  Future<void> _loadScoreHistory() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _scoreHistory = prefs.getStringList('quiz5_swim_history') ?? [];
    });
  }

  Future<void> _saveCurrentScore() async {
    final prefs = await SharedPreferences.getInstance();
    String timeNow = "${DateTime.now().day}/${DateTime.now().month} ${DateTime.now().hour}:${DateTime.now().minute}";
    _scoreHistory.insert(0, "Score: $_score/${_questions.length} | $timeNow");
    if (_scoreHistory.length > 10) _scoreHistory = _scoreHistory.sublist(0, 10);
    await prefs.setStringList('quiz5_swim_history', _scoreHistory);
    setState(() {});
  }

  Future<void> _clearHistory() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('quiz5_swim_history');
    setState(() => _scoreHistory = []);
  }

  final List<Map<String, dynamic>> _questions = [
    {"question": "What is this sport? 🏊‍♂️", "options": ["Run", "Swim", "Jump", "Climb"], "correctIndex": 1, "speech": "What is this sport?"},
    {"question": "What is this action? 🚴‍♂️", "options": ["Fly", "Walk", "Ride a bike", "Dance"], "correctIndex": 2, "speech": "What is this action?"},
    {"question": "Identify the sport: ⚽", "options": ["Tennis", "Football", "Basketball", "Golf"], "correctIndex": 1, "speech": "Identify the sport."},
    {"question": "What does this mean? 🧗‍♂️", "options": ["Climb", "Swim", "Skip", "Sit"], "correctIndex": 0, "speech": "What does this mean?"},
    {"question": "What is he doing? 🏃‍♂️", "options": ["Walking", "Running fast", "Sleeping", "Eating"], "correctIndex": 1, "speech": "What is he doing?"},
    {"question": "Look at the emoji: 🏀", "options": ["Volleyball", "Football", "Basketball", "Tennis"], "correctIndex": 2, "speech": "Look at the emoji."},
    {"question": "Which one is 'Skip rope'? 🪢", "options": ["Hop", "Dance", "Skip rope", "Kick"], "correctIndex": 2, "speech": "Which one is skip rope?"},
    {"question": "Listen and choose the correct word", "options": ["Hop", "Jump", "Walk", "Run"], "correctIndex": 0, "speech": "Hop"},
    {"question": "Listen and choose the correct word", "options": ["Tennis", "Swim", "Dance", "Skate"], "correctIndex": 2, "speech": "Dance"},
    {"question": "Listen and choose the correct word", "options": ["Catch", "Throw", "Kick", "Touch"], "correctIndex": 1, "speech": "Throw"},
    {"question": "Listen and choose the correct word", "options": ["Hand", "Toe", "Finger", "Foot"], "correctIndex": 1, "speech": "Touch your toes"},
    {"question": "Listen and choose the correct word", "options": ["Small", "Fast", "High", "Big"], "correctIndex": 1, "speech": "Run fast"},
    {"question": "Listen and choose the correct word", "options": ["Kite", "Ball", "Bike", "Car"], "correctIndex": 0, "speech": "Fly a kite"},
    {"question": "Listen and choose the correct word", "options": ["Exercise", "Play", "Sleep", "Walk"], "correctIndex": 0, "speech": "Exercise"},
    {"question": "I can ______ a ball. 🧤", "options": ["Catch", "Eat", "Fly", "Swim"], "correctIndex": 0, "speech": "I can... a ball."},
    {"question": "Can you ride a ______? 🚲", "options": ["Horse", "Bike", "Plane", "Ball"], "correctIndex": 1, "speech": "Can you ride a...?"},
    {"question": "Fish can ______, but they can't walk.", "options": ["Run", "Climb", "Swim", "Jump"], "correctIndex": 2, "speech": "Fish can... but they can't walk."},
    {"question": "I use my feet to ______ the ball. 🦶", "options": ["Catch", "Throw", "Kick", "Touch"], "correctIndex": 2, "speech": "I use my feet to... the ball."},
    {"question": "Birds can ______, but I can't.", "options": ["Fly", "Swim", "Run", "Walk"], "correctIndex": 0, "speech": "Birds can... but I can't."},
    {"question": "Can you ______ on one leg? 🦘", "options": ["Swim", "Hop", "Climb", "Fly"], "correctIndex": 1, "speech": "Can you... on one leg?"},
  ];

  void _speak(String text) async {
    await _tts.speak(text);
  }

  void _checkAnswer(int index) {
    if (_isAnswered) return;
    setState(() {
      _isAnswered = true;
      _selectedAnswerIndex = index;
      
      if (index == _questions[_currentQuestionIndex]['correctIndex']) {
        _score++;
        _feedbackMessage = _encouragements[Random().nextInt(_encouragements.length)];
        _speak(_feedbackMessage);
      } else {
        _wrongAnswers++;
        _feedbackMessage = _tryAgainMessages[Random().nextInt(_tryAgainMessages.length)];
      }
    });
  }

  void _nextQuestion() {
    setState(() {
      if (_currentQuestionIndex < _questions.length - 1) {
        _currentQuestionIndex++;
        _isAnswered = false;
        _selectedAnswerIndex = null;
        _feedbackMessage = "";
      } else {
        _saveCurrentScore(); // ✅ حفظ الدرجة عند إنهاء الاختبار
        _showResultDialog();
      }
    });
  }

  void _showResultDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text("Quiz Results 🏆", textAlign: TextAlign.center),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.workspace_premium, color: Colors.orange, size: 80),
            const SizedBox(height: 20),
            _resultRow("Correct Answers", "$_score", Colors.green),
            _resultRow("Wrong Answers", "$_wrongAnswers", Colors.red),
            const Divider(),
            Text("Total Score: ${(_score / _questions.length * 100).toInt()}%",
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () { Navigator.pop(context); Navigator.pop(context); },
            child: const Text("Exit", style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                _currentQuestionIndex = 0; _score = 0; _wrongAnswers = 0;
                _isAnswered = false; _selectedAnswerIndex = null; _feedbackMessage = "";
              });
            },
            child: const Text("Restart Game"),
          ),
        ],
      ),
    );
  }

  Widget _resultRow(String label, String value, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontSize: 16)),
          Text(value, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: color)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    var current = _questions[_currentQuestionIndex];

    return Scaffold(
      backgroundColor: const Color(0xFFF0F4F8),
      appBar: AppBar(
        title: const Text("Level 5: Sports Challenge"),
        backgroundColor: Colors.teal,
        elevation: 0,
        actions: [
          // ✅ زر القائمة المنسدلة لعرض السجل
          PopupMenuButton<String>(
            icon: const Icon(Icons.history_edu),
            tooltip: "Score History",
            onSelected: (val) { if (val == 'clear') _clearHistory(); },
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            itemBuilder: (context) {
              if (_scoreHistory.isEmpty) {
                return [const PopupMenuItem(enabled: false, child: Text("No records yet 📭"))];
              }
              return [
                const PopupMenuItem(enabled: false, child: Text("Your History 🏅", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.teal))),
                const PopupMenuDivider(),
                ..._scoreHistory.map((h) => PopupMenuItem(enabled: false, child: Text(h, style: const TextStyle(fontSize: 13)))),
                const PopupMenuDivider(),
                const PopupMenuItem(value: 'clear', child: Text("Clear History 🗑️", style: TextStyle(color: Colors.red, fontSize: 12))),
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
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      Card(
                        elevation: 4,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                        child: Padding(
                          padding: const EdgeInsets.all(25),
                          child: Column(
                            children: [
                              Text(current['question'], textAlign: TextAlign.center,
                                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                              const SizedBox(height: 15),
                              IconButton(
                                icon: const Icon(Icons.volume_up, color: Colors.orange, size: 40),
                                onPressed: () => _speak(current['speech']),
                              ),
                            ],
                          ),
                        ),
                      ),
                      if (_isAnswered)
                        Positioned(
                          top: 0,
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
                            decoration: BoxDecoration(
                              color: _selectedAnswerIndex == current['correctIndex'] ? Colors.green : Colors.red,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(_feedbackMessage, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 25),
                  ...List.generate(4, (index) => _buildAnswerButton(index, current)),
                  const SizedBox(height: 25),
                  if (_isAnswered) _buildNextButton(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildScoreBoard() {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: const BoxDecoration(
        color: Colors.teal,
        borderRadius: BorderRadius.only(bottomLeft: Radius.circular(30), bottomRight: Radius.circular(30)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _statBox("Q", "${_currentQuestionIndex + 1}", Colors.white),
          _statBox("Correct", "$_score", Colors.greenAccent),
          _statBox("Wrong", "$_wrongAnswers", Colors.redAccent),
        ],
      ),
    );
  }

  Widget _statBox(String label, String value, Color color) {
    return Column(
      children: [
        Text(label, style: const TextStyle(color: Colors.white70, fontSize: 12)),
        Text(value, style: TextStyle(color: color, fontSize: 22, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildAnswerButton(int index, Map current) {
    Color btnColor = Colors.white;
    if (_isAnswered) {
      if (index == current['correctIndex']) btnColor = Colors.green.shade100;
      if (_selectedAnswerIndex == index && index != current['correctIndex']) btnColor = Colors.red.shade100;
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: SizedBox(
        width: double.infinity,
        height: 55,
        child: ElevatedButton(
          onPressed: () => _checkAnswer(index),
          style: ElevatedButton.styleFrom(
            backgroundColor: btnColor,
            elevation: _isAnswered ? 0 : 2,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            side: BorderSide(
              color: _isAnswered && index == current['correctIndex'] ? Colors.green : Colors.transparent,
              width: 2,
            ),
          ),
          child: Text(current['options'][index], style: const TextStyle(fontSize: 18, color: Colors.black87)),
        ),
      ),
    );
  }

  Widget _buildNextButton() {
    return ElevatedButton.icon(
      onPressed: _nextQuestion,
      icon: const Icon(Icons.arrow_forward),
      label: Text(_currentQuestionIndex == _questions.length - 1 ? "Finish" : "Next Question"),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
      ),
    );
  }

  @override
  void dispose() {
    _tts.stop();
    super.dispose();
  }
}