import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:shared_preferences/shared_preferences.dart';
//import 'dart:convert';

class ParkQuiz5 extends StatefulWidget {
  const ParkQuiz5({super.key});

  @override
  State<ParkQuiz5> createState() => _ParkQuiz5State();
}

class _ParkQuiz5State extends State<ParkQuiz5> {
  final FlutterTts _flutterTts = FlutterTts();
  int _currentIndex = 0;
  int _correctAnswers = 0;
  int _wrongAnswers = 0;
  bool _isAnswered = false;
  int? _selectedOptionIndex;
  List<String> _scoreHistory = [];

  final List<Map<String, dynamic>> _questions = [
    {"q": "Let's go to the beach. No, we ..... to the beach last Friday.", "options": ["go", "went", "going", "goes"], "correct": 1},
    {"q": "Where did they go yesterday morning?", "options": ["To the zoo", "To school", "To work", "To sleep"], "correct": 0},
    {"q": "We ..... at the restaurant two days ago.", "options": ["eats", "eating", "eat", "ate"], "correct": 3},
    {"q": "Let's climb the mountains. No, we ..... them last month.", "options": ["climb", "climbing", "climbed", "climbs"], "correct": 2},
    {"q": "What is the past of 'Go'?", "options": ["Gone", "Goes", "Went", "Going"], "correct": 2},
    {"q": "Did you visit the zoo? No, I ..... it yesterday.", "options": ["visit", "visited", "visiting", "visits"], "correct": 1},
    {"q": "Let's swim in the ...... That's a good idea!", "options": ["tree", "pool", "car", "book"], "correct": 1},
    {"q": "We went to the theme park last ......", "options": ["tomorrow", "now", "weekend", "next week"], "correct": 2},
    {"q": "Let's cook some ..... at home.", "options": ["pasta", "sand", "water", "shoes"], "correct": 0},
    {"q": "The river is very ......", "options": ["loud", "beautiful", "hungry", "angry"], "correct": 1},
    {"q": "A: Let's play a video game. B: .....! I love them.", "options": ["Bad", "No", "Great", "Sad"], "correct": 2},
    {"q": "We ..... the mountains last month.", "options": ["jumped", "ate", "climbed", "drank"], "correct": 2},
    {"q": "Past of 'Eat' is ......", "options": ["Eated", "Eating", "Ate", "Eats"], "correct": 2},
    {"q": "I ..... to the beach last Friday.", "options": ["went", "go", "goes", "gone"], "correct": 0},
    {"q": "Let's walk by the ......", "options": ["fire", "river", "sun", "moon"], "correct": 1},
    {"q": "We ate pizza at the ......", "options": ["hospital", "restaurant", "airport", "bank"], "correct": 1},
    {"q": "Did you see the lions at the .....?", "options": ["zoo", "beach", "pool", "home"], "correct": 0},
    {"q": "Let's go to the ..... to see the sea.", "options": ["zoo", "mountain", "beach", "farm"], "correct": 2},
    {"q": "We ..... the farm yesterday.", "options": ["liked", "ate", "went", "swam"], "correct": 0},
    {"q": "That's a good .....!", "options": ["idea", "eye", "ear", "nose"], "correct": 0},
  ];

  @override
  void initState() {
    super.initState();
    _loadScores();
    _initTts();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.4);
  }

  Future<void> _loadScores() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _scoreHistory = prefs.getStringList('quiz_scores') ?? [];
    });
  }

  Future<void> _saveScore() async {
    final prefs = await SharedPreferences.getInstance();
    String date = DateTime.now().toString().substring(0, 16);
    _scoreHistory.add("Date: $date | Score: $_correctAnswers/20");
    await prefs.setStringList('quiz_scores', _scoreHistory);
  }

  void _handleAnswer(int index) {
    if (_isAnswered) return;
    setState(() {
      _isAnswered = true;
      _selectedOptionIndex = index;
      if (index == _questions[_currentIndex]['correct']) {
        _correctAnswers++;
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
        _selectedOptionIndex = null;
      });
    } else {
      _saveScore();
      _showResultDialog();
    }
  }

  void _showResultDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text("Quiz Finished!", textAlign: TextAlign.center),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text("✅ Correct: $_correctAnswers", style: const TextStyle(color: Colors.green, fontSize: 18)),
            Text("❌ Wrong: $_wrongAnswers", style: const TextStyle(color: Colors.red, fontSize: 18)),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Show History")),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                _currentIndex = 0;
                _correctAnswers = 0;
                _wrongAnswers = 0;
                _isAnswered = false;
              });
            },
            child: const Text("Restart"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    var q = _questions[_currentIndex];

    return Scaffold(
      backgroundColor: const Color(0xFFF1F5F9),
      appBar: AppBar(
        title: const Text("Park Quiz Challenge", style: TextStyle(color: Color.fromARGB(255, 225, 227, 228))),
        backgroundColor: const Color(0xFF0F172A),
        actions: [
          IconButton(
            icon: const Icon(Icons.history, color: Colors.white),
            onPressed: _showScoreHistory,
          )
        ],
      ),
      body: Column(
        children: [
          // لوحة النتائج العلوية
          Container(
            padding: const EdgeInsets.all(20),
            color: Colors.white,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _scoreInfo("Questions", "${_currentIndex + 1}/20", Colors.blue),
                _scoreInfo("Correct", "$_correctAnswers", Colors.green),
                _scoreInfo("Wrong", "$_wrongAnswers", Colors.red),
              ],
            ),
          ),
          const SizedBox(height: 20),
          // السؤال
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  GestureDetector(
                    onTap: () => _flutterTts.speak(q['q']),
                    child: Container(
                      padding: const EdgeInsets.all(25),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
                      ),
                      child: Column(
                        children: [
                          const Icon(Icons.volume_up, color: Colors.indigo),
                          const SizedBox(height: 10),
                          Text(q['q'], textAlign: TextAlign.center, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
                  // الخيارات
                  ...List.generate(4, (index) {
                    return _buildOption(index, q['options'][index], q['correct']);
                  }),
                ],
              ),
            ),
          ),
          // زر التالي
          Padding(
            padding: const EdgeInsets.all(20),
            child: SizedBox(
              width: double.infinity,
              height: 60,
              child: ElevatedButton(
                onPressed: _isAnswered ? _nextQuestion : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0F172A),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                ),
                child: Text(_currentIndex == 19 ? "Finish Quiz" : "Next Question", style: const TextStyle(fontSize: 18, color: Colors.white)),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOption(int index, String text, int correctIndex) {
    Color color = Colors.white;
    if (_isAnswered) {
      if (index == correctIndex) color = Colors.green.shade100;
      if (_selectedOptionIndex == index && index != correctIndex) color = Colors.red.shade100;
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: color,
        borderRadius: BorderRadius.circular(15),
        child: InkWell(
          onTap: () => _handleAnswer(index),
          borderRadius: BorderRadius.circular(15),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 20),
            decoration: BoxDecoration(
              border: Border.all(color: _isAnswered && index == correctIndex ? Colors.green : Colors.grey.shade300),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Row(
              children: [
                CircleAvatar(backgroundColor: Colors.indigo.withOpacity(0.1), child: Text("${index + 1}", style: const TextStyle(color: Colors.indigo))),
                const SizedBox(width: 15),
                Expanded(child: Text(text, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500))),
                if (_isAnswered && index == correctIndex) const Icon(Icons.check_circle, color: Colors.green),
                if (_isAnswered && _selectedOptionIndex == index && index != correctIndex) const Icon(Icons.cancel, color: Colors.red),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _scoreInfo(String label, String value, Color color) {
    return Column(
      children: [
        Text(label, style: TextStyle(color: Colors.grey.shade600, fontSize: 12)),
        Text(value, style: TextStyle(color: color, fontSize: 20, fontWeight: FontWeight.bold)),
      ],
    );
  }

  void _showScoreHistory() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(25))),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const Text("Your Progress History", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const Divider(),
              Expanded(
                child: _scoreHistory.isEmpty
                    ? const Center(child: Text("No scores yet. Complete a quiz!"))
                    : ListView.builder(
                        itemCount: _scoreHistory.length,
                        itemBuilder: (context, index) {
                          return Card(
                            child: ListTile(
                              leading: const Icon(Icons.star, color: Colors.amber),
                              title: Text(_scoreHistory[index]),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        );
      },
    );
  }
}