import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'package:intl/intl.dart';

class SnakeQuiz10 extends StatefulWidget {
  const SnakeQuiz10({super.key});

  @override
  State<SnakeQuiz10> createState() => _SnakeQuiz10State();
}

class _SnakeQuiz10State extends State<SnakeQuiz10> {
  final FlutterTts _flutterTts = FlutterTts();
  int _currentIndex = 0;
  int _correctAnswers = 0;
  int _wrongAnswers = 0;
  int? _selectedAnswerIndex;
  bool _isAnswered = false;

  final List<Map<String, dynamic>> _questions = [
    // Meanings
    {'q': 'What is the meaning of "Shook"?', 'o': ['Moved up and down', 'Slept', 'Ran', 'Ate'], 'a': 0},
    {'q': 'What is "Black stork"?', 'o': ['A hawk', 'A large black bird', 'A rabbit', 'A mountain'], 'a': 1},
    {'q': 'Meaning of "Suddenly"?', 'o': ['Slowly', 'Always', 'Quickly and unexpectedly', 'Often'], 'a': 2},
    {'q': 'What does "Whispered" mean?', 'o': ['Shouted', 'Laughed', 'Spoke very quietly', 'Spoke loudly'], 'a': 2},
    {'q': 'Meaning of "Hare"?', 'o': ['Lion', 'Tiger', 'Cat', 'A wild rabbit'], 'a': 3},
    
    // Opposites
    {'q': 'Opposite of "Fair" is:', 'o': ['Infair', 'Unfair', 'Disfair', 'Misfair'], 'a': 1},
    {'q': 'Opposite of "Polite" is:', 'o': ['Unpolite', 'Inpolite', 'Impolite', 'Nonpolite'], 'a': 2},
    {'q': 'Opposite of "Artificial" is:', 'o': ['Old', 'Natural', 'New', 'Clean'], 'a': 1},
    {'q': 'Opposite of "Lazy" is:', 'o': ['Easy', 'Hard-working', 'Quiet', 'Slow'], 'a': 1},
    {'q': 'Opposite of "Safe" is:', 'o': ['Clean', 'Dangerous', 'Small', 'Rich'], 'a': 1},
    
    // Definitions
    {'q': '"Try to find" means:', 'o': ['Look at', 'Look for', 'Look after', 'Look up'], 'a': 1},
    {'q': '"Very big stone" is a:', 'o': ['Tree', 'Sand', 'Rock', 'Cloud'], 'a': 2},
    {'q': '"Talked quietly" is the definition of:', 'o': ['Replied', 'Whispered', 'Shouted', 'Caught'], 'a': 1},
    {'q': '"Six months" is:', 'o': ['Full year', 'Quarter year', 'Half the year', 'Month'], 'a': 2},
    {'q': '"10:30" can be said as:', 'o': ['Quarter past ten', 'Half past ten', 'Ten o\'clock', 'Half past nine'], 'a': 1},
    
    // Lesson Context
    {'q': 'What was he carrying?', 'o': ['A bag', 'A plastic bag', 'A book', 'A stone'], 'a': 1},
    {'q': 'Where did he go?', 'o': ['To the mountains', 'To the sea', 'To school', 'To the forest'], 'a': 0},
    {'q': 'What did he see in the sky?', 'o': ['Aeroplane', 'Birds', 'Black stork', 'Clouds'], 'a': 2},
    {'q': 'The opposite of "Remember":', 'o': ['Forget', 'Remind', 'Keep', 'Learn'], 'a': 0},
    {'q': 'Meaning of "Replied":', 'o': ['Asked', 'Answered', 'Questioned', 'Shook'], 'a': 1},
  ];

  @override
  void initState() {
    super.initState();
    _questions.shuffle();
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.4);
  }

  void _checkAnswer(int index) {
    if (_isAnswered) return;
    setState(() {
      _selectedAnswerIndex = index;
      _isAnswered = true;
      if (index == _questions[_currentIndex]['a']) {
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
        _selectedAnswerIndex = null;
        _isAnswered = false;
      });
    } else {
      _saveScore();
      _showResultDialog();
    }
  }

  Future<void> _saveScore() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> scores = prefs.getStringList('snake_scores') ?? [];
    Map<String, dynamic> scoreData = {
      'date': DateFormat('yyyy-MM-dd HH:mm').format(DateTime.now()),
      'score': _correctAnswers,
      'total': _questions.length
    };
    scores.add(jsonEncode(scoreData));
    await prefs.setStringList('snake_scores', scores);
  }

  void _showResultDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text("🎉 Quiz Completed!", textAlign: TextAlign.center),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text("Your Score: $_correctAnswers / ${_questions.length}", 
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Text("✅ Correct Answers: $_correctAnswers"),
            Text("❌ Wrong Answers: $_wrongAnswers"),
          ],
        ),
        actions: [
          TextButton(onPressed: () {
            Navigator.pop(context);
            setState(() {
              _currentIndex = 0;
              _correctAnswers = 0;
              _wrongAnswers = 0;
              _selectedAnswerIndex = null;
              _isAnswered = false;
              _questions.shuffle();
            });
          }, child: const Text("Retake Test")),
          ElevatedButton(onPressed: () => Navigator.pop(context), child: const Text("Exit")),
        ],
      ),
    );
  }

  void _showHistory() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> scores = prefs.getStringList('snake_scores') ?? [];
    
    showModalBottomSheet(
      // ignore: use_build_context_synchronously
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(25))),
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text("📊 Score History", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const Divider(),
            Expanded(
              child: scores.isEmpty 
                ? const Center(child: Text("No records found yet"))
                : ListView.builder(
                    itemCount: scores.reversed.length,
                    itemBuilder: (context, index) {
                      var data = jsonDecode(scores.reversed.toList()[index]);
                      return ListTile(
                        leading: CircleAvatar(backgroundColor: Colors.blue[100], child: Text("${data['score']}")),
                        title: Text("Score: ${data['score']} / ${data['total']}"),
                        subtitle: Text(data['date']),
                        trailing: Icon(Icons.trending_up, color: Colors.green[400]),
                      );
                    },
                  ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    var currentQ = _questions[_currentIndex];

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text("Quiz: The Snake", style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(onPressed: _showHistory, icon: const Icon(Icons.history, color: Colors.blue)),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Statistics Card
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _statItem("Question", "${_currentIndex + 1}/${_questions.length}", Colors.blue),
                  _statItem("Correct", "$_correctAnswers", Colors.green),
                  _statItem("Wrong", "$_wrongAnswers", Colors.red),
                ],
              ),
            ),
            const SizedBox(height: 30),
            
            // Question Card
            GestureDetector(
              onTap: () => _flutterTts.speak(currentQ['q']),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(25),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(colors: [Color(0xFF6C5CE7), Color(0xFFa29bfe)]),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    const Icon(Icons.volume_up, color: Colors.white, size: 30),
                    const SizedBox(height: 10),
                    Text(currentQ['q'], 
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 20, color: Colors.white, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            
            // Answers List
            Expanded(
              child: ListView.builder(
                itemCount: 4,
                itemBuilder: (context, index) {
                  bool isCorrect = index == currentQ['a'];
                  bool isSelected = index == _selectedAnswerIndex;
                  
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: () => _checkAnswer(index),
                        borderRadius: BorderRadius.circular(15),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: _isAnswered 
                                ? (isCorrect ? Colors.green[50] : (isSelected ? Colors.red[50] : Colors.white))
                                : Colors.white,
                            borderRadius: BorderRadius.circular(15),
                            border: Border.all(
                              color: _isAnswered
                                  ? (isCorrect ? Colors.green : (isSelected ? Colors.red : Colors.grey[200]!))
                                  : Colors.grey[200]!,
                              width: 2,
                            ),
                          ),
                          child: Row(
                            children: [
                              Text("${index + 1}.", style: const TextStyle(fontWeight: FontWeight.bold)),
                              const SizedBox(width: 15),
                              Text(currentQ['o'][index], style: const TextStyle(fontSize: 16)),
                              const Spacer(),
                              if (_isAnswered && isCorrect) const Icon(Icons.check_circle, color: Colors.green),
                              if (_isAnswered && isSelected && !isCorrect) const Icon(Icons.cancel, color: Colors.red),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            
            // Next Button
            if (_isAnswered)
              ElevatedButton(
                onPressed: _nextQuestion,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF6C5CE7),
                  minimumSize: const Size(double.infinity, 55),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                ),
                child: Text(_currentIndex == _questions.length - 1 ? "View Results" : "Next Question ➔", 
                  style: const TextStyle(fontSize: 18, color: Colors.white)),
              ),
          ],
        ),
      ),
    );
  }

  Widget _statItem(String label, String value, Color color) {
    return Column(
      children: [
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
        Text(value, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 18)),
      ],
    );
  }

  @override
  void dispose() {
    _flutterTts.stop();
    super.dispose();
  }
}