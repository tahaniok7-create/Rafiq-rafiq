import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:intl/intl.dart'; // تم تصحيح الاستيراد هنا

class SchoolQuiz6 extends StatefulWidget {
  const SchoolQuiz6({super.key});

  @override
  State<SchoolQuiz6> createState() => _SchoolQuiz6State();
}

class _Question {
  final String question;
  final List<String> options;
  final int correctAnswerIndex;

  _Question({required this.question, required this.options, required this.correctAnswerIndex});
}

class _SchoolQuiz6State extends State<SchoolQuiz6> {
  final FlutterTts _flutterTts = FlutterTts();
  int _currentIndex = 0;
  int _score = 0;
  int _wrongAnswers = 0;
  int? _selectedAnswerIndex;
  bool _isAnswered = false;
  List<String> _history = [];

  final List<_Question> _questions = [
    _Question(question: "Yesterday, I ..... to school.", options: ["go", "went", "going"], correctAnswerIndex: 1),
    _Question(question: "I ..... to my teacher in the morning.", options: ["talked", "talk", "talking"], correctAnswerIndex: 0),
    _Question(question: "Did you ..... football yesterday?", options: ["played", "play", "plays"], correctAnswerIndex: 1),
    _Question(question: "I ..... my homework after lunch.", options: ["do", "done", "did"], correctAnswerIndex: 2),
    _Question(question: "We went to school by ......", options: ["bus", "pen", "book"], correctAnswerIndex: 0),
    _Question(question: "I ..... a nice program on TV.", options: ["watch", "watched", "watching"], correctAnswerIndex: 1),
    _Question(question: "He ..... a new pen yesterday.", options: ["buy", "bought", "buys"], correctAnswerIndex: 1),
    _Question(question: "I ..... fresh orange juice.", options: ["drank", "drink", "drinks"], correctAnswerIndex: 0),
    _Question(question: "The past of 'Eat' is ......", options: ["eated", "ate", "eating"], correctAnswerIndex: 1),
    _Question(question: "I ..... my room today.", options: ["cleaned", "clean", "cleans"], correctAnswerIndex: 0),
    _Question(question: "Where ..... you yesterday?", options: ["was", "were", "are"], correctAnswerIndex: 1),
    _Question(question: "I ..... at the library.", options: ["were", "am", "was"], correctAnswerIndex: 2),
    _Question(question: "She ..... an interesting book.", options: ["read", "reads", "reading"], correctAnswerIndex: 0),
    _Question(question: "I ..... my mother in the kitchen.", options: ["helped", "help", "helps"], correctAnswerIndex: 0),
    _Question(question: "We ..... new English words.", options: ["learn", "learnt", "learning"], correctAnswerIndex: 1),
    _Question(question: "The past of 'See' is ......", options: ["saw", "seen", "seed"], correctAnswerIndex: 0),
    _Question(question: "My father ..... home at 5 PM.", options: ["come", "came", "comes"], correctAnswerIndex: 1),
    _Question(question: "I ..... early last night.", options: ["sleep", "slept", "sleeping"], correctAnswerIndex: 1),
    _Question(question: "They ..... apples in the break.", options: ["eat", "ate", "eating"], correctAnswerIndex: 1),
    _Question(question: "I ..... a big bird in the park.", options: ["see", "saw", "seen"], correctAnswerIndex: 1),
  ];

  @override
  void initState() {
    super.initState();
    _loadHistory();
    _flutterTts.setLanguage("en-US");
  }

  Future<void> _loadHistory() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _history = prefs.getStringList('quiz_history') ?? [];
    });
  }

  Future<void> _saveScore() async {
    final prefs = await SharedPreferences.getInstance();
    String date = DateFormat('yyyy-MM-dd HH:mm').format(DateTime.now());
    _history.insert(0, "Date: $date | Score: $_score/20");
    await prefs.setStringList('quiz_history', _history);
  }

  void _answerQuestion(int index) {
    if (_isAnswered) return;
    setState(() {
      _selectedAnswerIndex = index;
      _isAnswered = true;
      if (index == _questions[_currentIndex].correctAnswerIndex) {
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
        _selectedAnswerIndex = null;
        _isAnswered = false;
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
        title: const Text("Quiz Finished! 🎉", textAlign: TextAlign.center),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text("Your Score: $_score / 20", style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.indigo)),
            const SizedBox(height: 10),
            Text("Correct: $_score | Wrong: $_wrongAnswers"),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("View History")),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() { _currentIndex = 0; _score = 0; _wrongAnswers = 0; _isAnswered = false; });
            },
            child: const Text("Restart"),
          ),
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Exit")),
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
        title: const Text("Unit 8 Quiz"),
        backgroundColor: Colors.indigo.shade900,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: () => _showHistoryBottomSheet(),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _buildStatBox(),
            const SizedBox(height: 30),
            GestureDetector(
              onTap: () => _flutterTts.speak(q.question),
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
                child: Column(
                  children: [
                    const Icon(Icons.volume_up, color: Colors.indigo, size: 30),
                    const SizedBox(height: 10),
                    Text(q.question, textAlign: TextAlign.center, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 25),
            ...List.generate(3, (index) => _buildOption(index, q.options[index], q.correctAnswerIndex)),
            const Spacer(),
            if (_isAnswered)
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.indigo, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))),
                  onPressed: _nextQuestion,
                  child: Text(_currentIndex == _questions.length - 1 ? "Show Results" : "Next Question", style: const TextStyle(color: Colors.white, fontSize: 18)),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatBox() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _statItem("Question", "${_currentIndex + 1}/20", Colors.blue),
        _statItem("Correct", "$_score", Colors.green),
        _statItem("Wrong", "$_wrongAnswers", Colors.red),
      ],
    );
  }

  Widget _statItem(String label, String value, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(12), border: Border.all(color: color)),
      child: Column(
        children: [
          Text(label, style: TextStyle(fontSize: 12, color: color, fontWeight: FontWeight.bold)),
          Text(value, style: TextStyle(fontSize: 16, color: color, fontWeight: FontWeight.w900)), // تم تصحيح FontWeight هنا
        ],
      ),
    );
  }

  Widget _buildOption(int index, String text, int correctIndex) {
    Color cardColor = Colors.white;
    if (_isAnswered) {
      if (index == correctIndex) {
        cardColor = Colors.green.shade100;
      // ignore: curly_braces_in_flow_control_structures
      } else if (index == _selectedAnswerIndex) cardColor = Colors.red.shade100;
    }

    return GestureDetector(
      onTap: () => _answerQuestion(index),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: _isAnswered && index == correctIndex ? Colors.green : (_isAnswered && index == _selectedAnswerIndex ? Colors.red : Colors.transparent),
            width: 2,
          ),
        ),
        child: Row(
          children: [
            CircleAvatar(backgroundColor: Colors.indigo.shade50, child: Text("${index + 1}")),
            const SizedBox(width: 15),
            Text(text, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),
            const Spacer(),
            if (_isAnswered && index == correctIndex) const Icon(Icons.check_circle, color: Colors.green),
            if (_isAnswered && index == _selectedAnswerIndex && index != correctIndex) const Icon(Icons.cancel, color: Colors.red),
          ],
        ),
      ),
    );
  }

  void _showHistoryBottomSheet() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(25))),
      builder: (context) { // تم إضافة الأقواس هنا لتصحيح Lint
        return Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const Text("My Progress History", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const Divider(),
              Expanded(
                child: _history.isEmpty 
                  ? const Center(child: Text("No scores recorded yet!")) 
                  : ListView.builder(
                      itemCount: _history.length,
                      itemBuilder: (context, index) { // تم إضافة الأقواس هنا لتصحيح Lint
                        return ListTile(
                          leading: const Icon(Icons.stars, color: Colors.amber),
                          title: Text(_history[index]),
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