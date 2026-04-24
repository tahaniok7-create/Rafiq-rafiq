import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class LookLikeQuiz1 extends StatefulWidget {
  const LookLikeQuiz1({super.key});

  @override
  State<LookLikeQuiz1> createState() => _LookLikeQuiz1State();
}

class _LookLikeQuiz1State extends State<LookLikeQuiz1> {
  final FlutterTts _flutterTts = FlutterTts();
  int _currentIndex = 0;
  int _score = 0;
  int _wrongAnswers = 0;
  bool? _isCorrect;
  int? _selectedOptionIndex;
  List<int> _scoreHistory = [];

  final List<Map<String, dynamic>> _questions = [
    {"q": "He is tall and ......", "options": ["slim", "fat", "short", "heavy"], "correct": 0},
    {"q": "How ..... is he? He is 1 metre 87.", "options": ["weight", "long", "tall", "old"], "correct": 2},
    {"q": "He ..... 79 kilos.", "options": ["is", "has", "weighs", "looks"], "correct": 2},
    {"q": "He ..... short dark hair.", "options": ["is", "has", "weighs", "are"], "correct": 1},
    {"q": "His eyes ..... brown.", "options": ["is", "has", "are", "does"], "correct": 2},
    {"q": "He is wearing a blue ......", "options": ["shoes", "trousers", "shirt", "hair"], "correct": 2},
    {"q": "Character 1 is 1 metre 49. She is ......", "options": ["tall", "short", "fat", "long"], "correct": 1},
    {"q": "Character 2 is 90 kilos. He is a bit ......", "options": ["slim", "thin", "fat", "short"], "correct": 2},
    {"q": "Character 3 has ..... hair.", "options": ["short", "dark", "fair", "black"], "correct": 2},
    {"q": "What ..... they look like?", "options": ["does", "is", "are", "do"], "correct": 3},
    {"q": "How ..... is Bill? He is 13.", "options": ["tall", "much", "old", "weight"], "correct": 2},
    {"q": "How ..... does he weigh?", "options": ["old", "tall", "much", "many"], "correct": 2},
    {"q": "Tom is 187 ..... tall.", "options": ["kilos", "years", "centimetres", "metres"], "correct": 2},
    {"q": "Bill has got short ..... hair.", "options": ["dark", "curly", "fair", "long"], "correct": 1},
    {"q": "..... name is Fouad.", "options": ["He", "His", "Him", "He's"], "correct": 1},
    {"q": "What ..... are his eyes?", "options": ["look", "colour", "tall", "fair"], "correct": 1},
    {"q": "I ..... got short curly hair.", "options": ["has", "am", "is", "have"], "correct": 3},
    {"q": "Does he ..... short hair?", "options": ["has", "have", "is", "weigh"], "correct": 1},
    {"q": "He is wearing white ......", "options": ["shirt", "trousers", "shoes", "hair"], "correct": 2},
    {"q": "My weight is 60 ......", "options": ["cm", "kg", "years", "metres"], "correct": 1},
  ];

  @override
  void initState() {
    super.initState();
    _loadScoreHistory();
    _setupTts();
  }

  void _setupTts() async {
    await _flutterTts.setLanguage("en-US");
    await _flutterTts.setSpeechRate(0.5);
  }

  Future<void> _loadScoreHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final String? historyString = prefs.getString('quiz_history');
    if (historyString != null) {
      setState(() {
        _scoreHistory = List<int>.from(json.decode(historyString));
      });
    }
  }

  Future<void> _saveScore(int finalScore) async {
    final prefs = await SharedPreferences.getInstance();
    _scoreHistory.add(finalScore);
    await prefs.setString('quiz_history', json.encode(_scoreHistory));
  }

  void _speak(String text) async {
    await _flutterTts.speak(text);
  }

  void _checkAnswer(int selectedIndex) {
    if (_selectedOptionIndex != null) return; // منع الإجابة مرتين

    setState(() {
      _selectedOptionIndex = selectedIndex;
      if (selectedIndex == _questions[_currentIndex]['correct']) {
        _isCorrect = true;
        _score++;
      } else {
        _isCorrect = false;
        _wrongAnswers++;
      }
    });
  }

  void _nextQuestion() {
    if (_currentIndex < _questions.length - 1) {
      setState(() {
        _currentIndex++;
        _selectedOptionIndex = null;
        _isCorrect = null;
      });
    } else {
      _saveScore(_score);
      _showResultDialog();
    }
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
            Text("Your Score: $_score / ${_questions.length}", 
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.teal)),
            const SizedBox(height: 10),
            Text("Wrong Answers: $_wrongAnswers", style: const TextStyle(color: Colors.red)),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                _currentIndex = 0;
                _score = 0;
                _wrongAnswers = 0;
                _selectedOptionIndex = null;
                _isCorrect = null;
              });
            },
            child: const Text("Restart"),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Exit"),
          ),
        ],
      ),
    );
  }

  void _showHistory() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(25))),
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text("Score History 📈", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const Divider(),
            Expanded(
              child: _scoreHistory.isEmpty 
                ? const Center(child: Text("No scores saved yet."))
                : ListView.builder(
                    itemCount: _scoreHistory.length,
                    itemBuilder: (context, index) => ListTile(
                      leading: CircleAvatar(child: Text("${index + 1}")),
                      title: Text("Attempt Score: ${_scoreHistory[index]}"),
                      trailing: Icon(Icons.star, color: Colors.amber[700]),
                    ),
                  ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    var currentQuestion = _questions[_currentIndex];

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("Physical Appearance Quiz"),
        backgroundColor: Colors.deepPurple,
        actions: [
          IconButton(onPressed: _showHistory, icon: const Icon(Icons.history)),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // لوحة المعلومات العلوي
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _infoCard("Correct", _score, Colors.green),
                _infoCard("Wrong", _wrongAnswers, Colors.red),
                _infoCard("Question", "${_currentIndex + 1}/${_questions.length}", Colors.blue),
              ],
            ),
            const SizedBox(height: 30),
            
            // صندوق السؤال
            GestureDetector(
              onTap: () => _speak(currentQuestion['q']),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(25),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 10)],
                ),
                child: Column(
                  children: [
                    const Icon(Icons.volume_up, color: Color.fromARGB(255, 169, 154, 196)),
                    const SizedBox(height: 10),
                    Text(
                      currentQuestion['q'],
                      style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 30),

            // خيارات الإجابة
            ...List.generate(4, (index) {
              Color btnColor = Colors.white;
              if (_selectedOptionIndex != null) {
                if (index == currentQuestion['correct']) btnColor = Colors.green[100]!;
                if (_selectedOptionIndex == index && !_isCorrect!) btnColor = Colors.red[100]!;
              }

              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: SizedBox(
                  width: double.infinity,
                  height: 60,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: btnColor,
                      foregroundColor: Colors.black87,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                      side: BorderSide(
                        color: _selectedOptionIndex == index 
                          ? (_isCorrect! ? Colors.green : Colors.red) 
                          : Colors.grey[300]!,
                        width: 2
                      ),
                    ),
                    onPressed: () => _checkAnswer(index),
                    child: Text(currentQuestion['options'][index], style: const TextStyle(fontSize: 18)),
                  ),
                ),
              );
            }),

            const SizedBox(height: 20),
            
            // زر التالي
            if (_selectedOptionIndex != null)
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton.icon(
                  onPressed: _nextQuestion,
                  icon: const Icon(Icons.arrow_forward),
                  label: Text(_currentIndex == _questions.length - 1 ? "Show Results" : "Next Question"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 216, 202, 240),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _infoCard(String title, dynamic value, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.5)),
      ),
      child: Column(
        children: [
          Text(title, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 12)),
          Text("$value", style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}