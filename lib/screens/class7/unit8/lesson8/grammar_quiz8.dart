import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GrammarQuiz8 extends StatefulWidget {
  const GrammarQuiz8({super.key});

  @override
  State<GrammarQuiz8> createState() => _GrammarQuiz8State();
}

class _GrammarQuiz8State extends State<GrammarQuiz8> {
  final FlutterTts _flutterTts = FlutterTts();
  int _currentIndex = 0;
  int _score = 0;
  int _wrongAnswers = 0;
  bool _isAnswered = false;
  int? _selectedAnswerIndex;
  List<String> _history = [];

  final List<Map<String, dynamic>> _questions = [
    // Past Simple
    {"q": "Yesterday, Ali ..... his face and had breakfast.", "options": ["wash", "washed", "washes", "washing"], "correct": 1},
    {"q": "They ...... the museum last week.", "options": ["visit", "visited", "visiting", "visits"], "correct": 1},
    {"q": "Where ...... you go last Saturday?", "options": ["do", "does", "did", "were"], "correct": 2},
    {"q": "I ..... not watch the movie last night.", "options": ["do", "did", "was", "am"], "correct": 1},
    {"q": "The bus ...... at seven o'clock yesterday.", "options": ["arrive", "arrived", "arrives", "arriving"], "correct": 1},
    {"q": "He ...... tired but happy after the trip.", "options": ["is", "was", "were", "be"], "correct": 1},
    
    // Prepositions & Places
    {"q": "The library is ...... to the large park.", "options": ["next", "between", "under", "in"], "correct": 0},
    {"q": "There is a pharmacy ...... the corner.", "options": ["on", "under", "between", "next"], "correct": 0},
    {"q": "The bakery is ...... my house.", "options": ["behind", "on", "in", "to"], "correct": 0},
    {"q": "Children play ...... the green park.", "options": ["on", "at", "in", "under"], "correct": 2},
    {"q": "The post office is ..... the pharmacy and the hospital.", "options": ["next", "between", "behind", "on"], "correct": 1},
    {"q": "I put my books ...... the table.", "options": ["in", "on", "under", "between"], "correct": 1},
    
    // Past Continuous
    {"q": "At 7 PM, I ...... studying for my exam.", "options": ["was", "were", "am", "did"], "correct": 0},
    {"q": "My brothers ...... playing football in the garden.", "options": ["was", "were", "are", "did"], "correct": 1},
    {"q": "The water ...... boiling on the stove.", "options": ["is", "were", "was", "did"], "correct": 2},
    {"q": "What ...... you doing when the phone rang?", "options": ["was", "were", "did", "are"], "correct": 1},
    {"q": "She ...... not cooking dinner at that time.", "options": ["was", "were", "is", "did"], "correct": 0},
    {"q": "The birds ...... flying in the sky.", "options": ["was", "were", "is", "am"], "correct": 1},
    {"q": "While I ...... reading, I heard a noise.", "options": ["am", "was", "were", "did"], "correct": 1},
    {"q": "The sun ...... going down in the evening.", "options": ["is", "were", "was", "did"], "correct": 2},
  ];

  @override
  void initState() {
    super.initState();
    _loadHistory();
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.5);
  }

  // تحميل وحفظ الدرجات
  Future<void> _loadHistory() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _history = prefs.getStringList('quiz_history') ?? [];
    });
  }

  Future<void> _saveResult() async {
    final prefs = await SharedPreferences.getInstance();
    String result = "Score: $_score/20 | Date: ${DateTime.now().day}/${DateTime.now().month}";
    _history.add(result);
    await prefs.setStringList('quiz_history', _history);
  }

  void _speak(String text) async {
    await _flutterTts.stop();
    await _flutterTts.speak(text);
  }

  void _checkAnswer(int index) {
    if (_isAnswered) return;
    setState(() {
      _isAnswered = true;
      _selectedAnswerIndex = index;
      if (index == _questions[_currentIndex]['correct']) {
        _score++;
        _speak("Correct answer");
      } else {
        _wrongAnswers++;
        _speak("Wrong answer");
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
      _saveResult();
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
            Text("Your Score: $_score / 20", style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Text("Correct: $_score ✅", style: const TextStyle(color: Colors.green)),
            Text("Wrong: $_wrongAnswers ❌", style: const TextStyle(color: Colors.red)),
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
              });
            },
            child: const Text("Restart"),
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
            const Text("Performance History", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const Divider(),
            Expanded(
              child: _history.isEmpty 
                ? const Center(child: Text("No history yet")) 
                : ListView.builder(
                    itemCount: _history.length,
                    itemBuilder: (context, index) => Card(
                      child: ListTile(
                        leading: const Icon(Icons.history, color: Colors.indigo),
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

  @override
  Widget build(BuildContext context) {
    final currentQ = _questions[_currentIndex];

    return Scaffold(
      backgroundColor: const Color(0xFFF1F5F9),
      appBar: AppBar(
        title: const Text("Grammar Challenge"),
        backgroundColor: Colors.indigo,
        actions: [
          IconButton(onPressed: _showHistory, icon: const Icon(Icons.leaderboard_rounded)),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Statistics Card
            Row(
              children: [
                _statBox("Question", "${_currentIndex + 1}/20", Colors.blue),
                _statBox("Correct", "$_score", Colors.green),
                _statBox("Wrong", "$_wrongAnswers", Colors.red),
              ],
            ),
            const SizedBox(height: 30),

            // Question Box
            GestureDetector(
              onTap: () => _speak(currentQ['q']),
              child: Container(
                padding: const EdgeInsets.all(25),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
                ),
                child: Column(
                  children: [
                    const Icon(Icons.volume_up, color: Colors.indigo, size: 30),
                    const SizedBox(height: 15),
                    Text(currentQ['q'], textAlign: TextAlign.center, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 30),

            // Options
            ...List.generate(4, (index) {
              return _buildOption(index, currentQ['options'][index], currentQ['correct']);
            }),

            const SizedBox(height: 30),
            
            // Next Button
            if (_isAnswered)
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.indigo, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))),
                  onPressed: _nextQuestion,
                  child: Text(_currentIndex == 19 ? "Finish Quiz" : "Next Question ➡️", style: const TextStyle(fontSize: 18, color: Colors.white)),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _statBox(String label, String value, Color color) {
    return Expanded(
      child: Card(
        color: color.withOpacity(0.1),
        elevation: 0,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Column(
            children: [
              Text(label, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 12)),
              Text(value, style: TextStyle(color: color, fontWeight: FontWeight.w900, fontSize: 18)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOption(int index, String text, int correctIndex) {
    Color cardColor = Colors.white;
    Color textColor = Colors.black87;
    IconData? icon;

    if (_isAnswered) {
      if (index == correctIndex) {
        cardColor = Colors.green.shade100;
        textColor = Colors.green.shade900;
        icon = Icons.check_circle;
      } else if (index == _selectedAnswerIndex) {
        cardColor = Colors.red.shade100;
        textColor = Colors.red.shade900;
        icon = Icons.cancel;
      }
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: () => _checkAnswer(index),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
          decoration: BoxDecoration(
            color: cardColor,
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: _isAnswered && index == correctIndex ? Colors.green : Colors.transparent, width: 2),
            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 5)],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(text, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: textColor)),
              if (icon != null) Icon(icon, color: textColor),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _flutterTts.stop();
    super.dispose();
  }
}