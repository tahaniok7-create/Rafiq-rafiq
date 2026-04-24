import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:shared_preferences/shared_preferences.dart';
// import 'dart:convert';

class PeopleQuiz3 extends StatefulWidget {
  const PeopleQuiz3({super.key});

  @override
  State<PeopleQuiz3> createState() => _PeopleQuiz3State();
}

class _PeopleQuiz3State extends State<PeopleQuiz3> {
  final FlutterTts _flutterTts = FlutterTts();
  int _currentQuestionIndex = 0;
  int _score = 0;
  int? _selectedAnswerIndex;
  bool _isAnswered = false;
  List<String> _scoreHistory = [];

  final List<Map<String, dynamic>> _questions = [
    // الكلمة وعكسها
    {"q": "What is the opposite of 'Tall'?", "o": ["Short", "Fat", "Slim", "Long"], "a": 0},
    {"q": "What is the opposite of 'Hard-working'?", "o": ["Clever", "Lazy", "Friendly", "Polite"], "a": 1},
    {"q": "What is the opposite of 'Generous'?", "o": ["Kind", "Rich", "Stingy", "Happy"], "a": 2},
    {"q": "What is the opposite of 'Polite'?", "o": ["Rude", "Quiet", "Smart", "Patient"], "a": 0},
    {"q": "What is the opposite of 'Cheerful'?", "o": ["Happy", "Miserable", "Friendly", "Noisy"], "a": 1},
    {"q": "What is the opposite of 'Clever'?", "o": ["Stupid", "Smart", "Brave", "Tidy"], "a": 0},
    {"q": "What is the opposite of 'Quiet'?", "o": ["Patient", "Slim", "Noisy", "Tall"], "a": 2},
    // الكلمة ومعناها
    {"q": "Which word means 'Smart'?", "o": ["Lazy", "Intelligent", "Rich", "Short"], "a": 1},
    {"q": "Which word means 'Thin'?", "o": ["Fat", "Strong", "Slim", "Brave"], "a": 2},
    {"q": "Which word means 'Tidy'?", "o": ["Organized", "Messy", "Rude", "Helpful"], "a": 0},
    // التعريفات
    {"q": "Someone you can trust is...", "o": ["Lazy", "Reliable", "Stingy", "Noisy"], "a": 1},
    {"q": "A person who gives more than expected is...", "o": ["Generous", "Polite", "Clever", "Brave"], "a": 0},
    {"q": "Someone who behaves in a respectful way is...", "o": ["Rude", "Lazy", "Polite", "Fat"], "a": 2},
    {"q": "A person who shows no fear is...", "o": ["Brave", "Scared", "Patient", "Smart"], "a": 0},
    {"q": "Someone who likes to help others is...", "o": ["Helpful", "Stingy", "Unfriendly", "Quiet"], "a": 0},
    // الأوصاف
    {"q": "Fatma has long black hair and brown eyes. She is very...", "o": ["Rude", "Hard-working", "Stingy", "Lazy"], "a": 1},
    {"q": "Ali is quite short and a bit fat. He has...", "o": ["Long hair", "Straight hair", "Curly hair", "No hair"], "a": 2},
    {"q": "Hassan is tall and slim. He is a...", "o": ["Friendly person", "Rude person", "Lazy teacher", "Brave pilot"], "a": 0},
    {"q": "Sara is medium height and very...", "o": ["Messy", "Tidy", "Noisy", "Unkind"], "a": 1},
    {"q": "Ahmed is a brave firefighter. He is...", "o": ["Weak", "Small", "Strong", "Lazy"], "a": 2},
  ];

  @override
  void initState() {
    super.initState();
    _loadScoreHistory();
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.4);
  }

  // حفظ الدرجة في الذاكرة الدائمة
  Future<void> _saveScore(int score) async {
    final prefs = await SharedPreferences.getInstance();
    String timestamp = DateTime.now().toString().substring(0, 16);
    _scoreHistory.add("Score: $score/20 - Date: $timestamp");
    await prefs.setStringList('quiz_scores', _scoreHistory);
  }

  // تحميل تاريخ الدرجات
  Future<void> _loadScoreHistory() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _scoreHistory = prefs.getStringList('quiz_scores') ?? [];
    });
  }

  void _handleAnswer(int index) {
    if (_isAnswered) return;
    setState(() {
      _selectedAnswerIndex = index;
      _isAnswered = true;
      if (index == _questions[_currentQuestionIndex]['a']) {
        _score++;
      }
    });
  }

  void _nextQuestion() {
    if (_currentQuestionIndex < _questions.length - 1) {
      setState(() {
        _currentQuestionIndex++;
        _selectedAnswerIndex = null;
        _isAnswered = false;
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
        title: const Text("Quiz Completed!", textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.bold)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text("Your Score: $_score / 20", style: const TextStyle(fontSize: 22, color: Colors.indigo)),
            const SizedBox(height: 10),
            Text(_score >= 15 ? "Excellent! 🎉" : "Keep practicing! 💪", style: const TextStyle(fontSize: 16)),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Show History")),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                _currentQuestionIndex = 0;
                _score = 0;
                _selectedAnswerIndex = null;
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
            const Text("Score History", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const Divider(),
            Expanded(
              child: _scoreHistory.isEmpty 
              ? const Center(child: Text("No scores yet."))
              : ListView.builder(
                  itemCount: _scoreHistory.length,
                  itemBuilder: (context, index) => Card(
                    child: ListTile(
                      leading: const Icon(Icons.star, color: Colors.orange),
                      title: Text(_scoreHistory[index]),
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
    var currentQ = _questions[_currentQuestionIndex];

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: const Text("People Quiz", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF6366F1),
        actions: [
          IconButton(icon: const Icon(Icons.history), onPressed: _showHistory),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            // شريط التقدم
            LinearProgressIndicator(
              value: (_currentQuestionIndex + 1) / _questions.length,
              backgroundColor: Colors.grey[300],
              color: const Color(0xFF6366F1),
              minHeight: 10,
            ),
            const SizedBox(height: 20),
            
            // عداد الأسئلة
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Question: ${_currentQuestionIndex + 1}/20", style: const TextStyle(fontWeight: FontWeight.bold)),
                Text("Correct: $_score", style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 30),

            // السؤال مع ميزة النطق
            GestureDetector(
              onTap: () => _flutterTts.speak(currentQ['q']),
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
                ),
                child: Row(
                  children: [
                    const Icon(Icons.volume_up, color: Color(0xFF6366F1)),
                    const SizedBox(width: 15),
                    Expanded(child: Text(currentQ['q'], style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600))),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 30),

            // الخيارات
            Expanded(
              child: ListView.builder(
                itemCount: 4,
                itemBuilder: (context, index) {
                  Color btnColor = Colors.white;
                  if (_isAnswered) {
                    if (index == currentQ['a']) btnColor = Colors.green.withOpacity(0.2);
                    if (_selectedAnswerIndex == index && index != currentQ['a']) btnColor = Colors.red.withOpacity(0.2);
                  }

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        backgroundColor: btnColor,
                        padding: const EdgeInsets.all(18),
                        side: BorderSide(
                          color: _isAnswered && index == currentQ['a'] ? Colors.green : Colors.grey[300]!,
                          width: 2,
                        ),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                      ),
                      onPressed: () => _handleAnswer(index),
                      child: Text(currentQ['o'][index], style: const TextStyle(fontSize: 16, color: Colors.black87)),
                    ),
                  );
                },
              ),
            ),

            // زر الانتقال
            if (_isAnswered)
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF6366F1),
                    padding: const EdgeInsets.all(15),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  ),
                  onPressed: _nextQuestion,
                  child: Text(_currentQuestionIndex < 19 ? "Next Question" : "Finish Quiz", style: const TextStyle(fontSize: 18, color: Colors.white)),
                ),
              ),
          ],
        ),
      ),
    );
  }
}