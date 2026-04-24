import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:shared_preferences/shared_preferences.dart';

class WhatDidQuiz2 extends StatefulWidget {
  const WhatDidQuiz2({super.key});

  @override
  State<WhatDidQuiz2> createState() => _WhatDidQuiz2State();
}

class _WhatDidQuiz2State extends State<WhatDidQuiz2> {
  final FlutterTts _flutterTts = FlutterTts();
  int _currentQuestionIndex = 0;
  int _correctAnswers = 0;
  int _wrongAnswers = 0;
  bool _isAnswered = false;
  int? _selectedAnswerIndex;
  List<String> _historyScores = [];

  final List<Map<String, dynamic>> _questions = [
    {"q": "What did the chef do yesterday?", "ops": ["Cooked a meal", "Played guitar", "Slept"], "ans": 0},
    {"q": "She ..... to the city in her car.", "ops": ["walked", "drove", "swam"], "ans": 1},
    {"q": "They ..... the house on Friday.", "ops": ["cleaned", "fixed", "bought"], "ans": 0},
    {"q": "He planted a small ......", "ops": ["flower", "tree", "car"], "ans": 1},
    {"q": "Did she paint a picture?", "ops": ["Yes, she did", "No, she didn't", "She is painting"], "ans": 0},
    {"q": "He ..... in the pool yesterday.", "ops": ["ran", "swam", "ate"], "ans": 1},
    {"q": "She rode her ..... yesterday.", "ops": ["bike", "horse", "bus"], "ans": 0},
    {"q": "What did they buy?", "ops": ["Books", "Groceries", "Toys"], "ans": 1},
    {"q": "He ..... a big fish.", "ops": ["caught", "catched", "catch"], "ans": 0},
    {"q": "She wrote a long ......", "ops": ["book", "letter", "song"], "ans": 1},
    {"q": "He ..... for ten hours.", "ops": ["sleep", "slept", "sleeped"], "ans": 1},
    {"q": "She ..... in the race.", "ops": ["ran", "run", "running"], "ans": 0},
    {"q": "He ate a piece of ......", "ops": ["bread", "cake", "fish"], "ans": 1},
    {"q": "She drank some cold ......", "ops": ["water", "milk", "juice"], "ans": 1},
    {"q": "He ..... many photos.", "ops": ["took", "taked", "take"], "ans": 0},
    {"q": "She ..... the guitar.", "ops": ["played", "plays", "playing"], "ans": 0},
    {"q": "He read an interesting ......", "ops": ["movie", "book", "game"], "ans": 1},
    {"q": "They ..... an action movie.", "ops": ["watched", "saw", "look"], "ans": 0},
    {"q": "She ..... to school early.", "ops": ["go", "went", "goes"], "ans": 1},
    {"q": "He fixed the broken ......", "ops": ["door", "chair", "window"], "ans": 1},
  ];

  @override
  void initState() {
    super.initState();
    _initTts();
    _loadScores();
    _speakQuestion();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.4);
  }

  Future<void> _speakQuestion() async {
    await _flutterTts.stop();
    await _flutterTts.speak(_questions[_currentQuestionIndex]['q']);
  }

  Future<void> _speakFeedback(bool isCorrect) async {
    await _flutterTts.stop();
    await _flutterTts.speak(isCorrect ? "Correct" : "Wrong");
  }

  void _loadScores() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _historyScores = prefs.getStringList('quiz_scores_unit8_2') ?? [];
    });
  }

  void _saveScore() async {
    final prefs = await SharedPreferences.getInstance();
    String date = "${DateTime.now().day}/${DateTime.now().month} ${DateTime.now().hour}:${DateTime.now().minute}";
    String scoreEntry = "Score: $_correctAnswers/20 | $date";
    
    setState(() {
      _historyScores.add(scoreEntry);
    });
    
    await prefs.setStringList('quiz_scores_unit8_2', _historyScores);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Score saved successfully! ✅"), backgroundColor: Colors.green),
      );
    }
  }

  void _showHistory() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(25))),
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text("Your History - سجل درجاتك", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.indigo)),
            const Divider(height: 30),
            Expanded(
              child: _historyScores.isEmpty 
                ? const Center(child: Text("No scores saved yet."))
                : ListView.builder(
                    itemCount: _historyScores.length,
                    itemBuilder: (context, index) => Card(
                      child: ListTile(
                        leading: const Icon(Icons.emoji_events, color: Colors.amber),
                        title: Text(_historyScores[index], style: const TextStyle(fontWeight: FontWeight.bold)),
                      ),
                    ),
                  ),
            ),
          ],
        ),
      ),
    );
  }

  void _answerQuestion(int index) async {
    if (_isAnswered) return;
    setState(() {
      _isAnswered = true;
      _selectedAnswerIndex = index;
      if (index == _questions[_currentQuestionIndex]['ans']) {
        _correctAnswers++;
        _speakFeedback(true);
      } else {
        _wrongAnswers++;
        _speakFeedback(false);
      }
    });

    await Future.delayed(const Duration(seconds: 1));
    if (_currentQuestionIndex < _questions.length - 1) {
      setState(() {
        _currentQuestionIndex++;
        _isAnswered = false;
        _selectedAnswerIndex = null;
      });
      _speakQuestion();
    } else {
      _showResultDialog();
    }
  }

  void _showResultDialog() {
    bool isFullScore = _correctAnswers == _questions.length;
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Column(
          children: [
            if (isFullScore) const Text("🏆 Perfect!", style: TextStyle(color: Colors.orange, fontSize: 30)),
            const Text("Quiz Finished"),
          ],
        ),
        content: Text("Correct: $_correctAnswers\nWrong: $_wrongAnswers", textAlign: TextAlign.center, style: const TextStyle(fontSize: 18)),
        actions: [
          TextButton(onPressed: () { Navigator.pop(context); _resetQuiz(); }, child: const Text("Restart")),
          ElevatedButton(onPressed: () { Navigator.pop(context); Navigator.pop(context); }, child: const Text("Exit")),
        ],
      ),
    );
  }

  void _resetQuiz() {
    setState(() {
      _currentQuestionIndex = 0;
      _correctAnswers = 0;
      _wrongAnswers = 0;
      _isAnswered = false;
      _selectedAnswerIndex = null;
    });
    _speakQuestion();
  }

  @override
  void dispose() {
    _flutterTts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var currentQ = _questions[_currentQuestionIndex];

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: const Text("Unit 8 Quiz", style: TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xFF1E293B),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15), boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 5)]),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _statItem("Question", "${_currentQuestionIndex + 1}/20", Colors.blue),
                  _statItem("Correct", "$_correctAnswers", Colors.green),
                  _statItem("Wrong", "$_wrongAnswers", Colors.red),
                ],
              ),
            ),
            const SizedBox(height: 25),
            GestureDetector(
              onTap: _speakQuestion,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(25),
                decoration: BoxDecoration(color: Colors.indigo, borderRadius: BorderRadius.circular(20)),
                child: Text(currentQ['q'], textAlign: TextAlign.center, style: const TextStyle(fontSize: 20, color: Colors.white, fontWeight: FontWeight.bold)),
              ),
            ),
            const SizedBox(height: 20),
            ...List.generate(currentQ['ops'].length, (index) {
              bool isCorrect = index == currentQ['ans'];
              bool isSelected = _selectedAnswerIndex == index;
              Color btnColor = _isAnswered ? (isCorrect ? Colors.green.shade100 : (isSelected ? Colors.red.shade100 : Colors.white)) : Colors.white;
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: InkWell(
                  onTap: () => _answerQuestion(index),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: btnColor,
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: _isAnswered && isCorrect ? Colors.green : Colors.grey.shade300, width: 2),
                    ),
                    child: Text(currentQ['ops'][index], style: const TextStyle(fontSize: 18)),
                  ),
                ),
              );
            }),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _saveScore,
                    icon: const Icon(Icons.save),
                    label: const Text("Save Score"),
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.orangeAccent, foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(vertical: 12)),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _showHistory,
                    icon: const Icon(Icons.history),
                    label: const Text("History"),
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.blueGrey, foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(vertical: 12)),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _statItem(String label, String value, Color color) {
    return Column(children: [Text(label, style: const TextStyle(fontSize: 12)), Text(value, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: color))]);
  }
}