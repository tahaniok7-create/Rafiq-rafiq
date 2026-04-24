import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:shared_preferences/shared_preferences.dart';

class OppositesQuiz2 extends StatefulWidget {
  const OppositesQuiz2({super.key}); // إضافة Key للمشيد

  @override
  State<OppositesQuiz2> createState() => _OppositesQuiz2State(); // إصلاح مشكلة النوع الخاص
}

class _OppositesQuiz2State extends State<OppositesQuiz2> {
  final FlutterTts flutterTts = FlutterTts();
  int currentQuestionIndex = 0;
  int correctAnswers = 0;
  int wrongAnswers = 0;
  int? selectedOptionIndex;
  bool isAnswered = false;

  final List<Map<String, dynamic>> questions = [
    {"q": "What is the opposite of 'Tall'?", "options": ["Short", "Fat", "Small", "Long"], "correct": 0},
    {"q": "What is the opposite of 'Fat'?", "options": ["Big", "Thin", "Short", "Weak"], "correct": 1},
    {"q": "The opposite of 'Hard-working' is...", "options": ["Smart", "Active", "Lazy", "Kind"], "correct": 2},
    {"q": "What is the opposite of 'Expensive'?", "options": ["New", "Cheap", "Poor", "Easy"], "correct": 1},
    {"q": "The opposite of 'Fast' is...", "options": ["Quick", "Slow", "Heavy", "Early"], "correct": 1},
    {"q": "What is the opposite of 'Happy'?", "options": ["Sad", "Angry", "Ugly", "Bad"], "correct": 0},
    {"q": "The opposite of 'Rich' is...", "options": ["Strong", "Poor", "Old", "Dirty"], "correct": 1},
    {"q": "What is the opposite of 'Safe'?", "options": ["Safe", "Dangerous", "Dark", "Wide"], "correct": 1},
    {"q": "The opposite of 'Beautiful' is...", "options": ["Ugly", "Small", "Kind", "Thin"], "correct": 0},
    {"q": "What is the opposite of 'Early'?", "options": ["First", "Late", "Slow", "New"], "correct": 1},
    {"q": "The opposite of 'Strong' is...", "options": ["Hard", "Weak", "Small", "Poor"], "correct": 1},
    {"q": "What is the opposite of 'Clean'?", "options": ["Dirty", "Old", "Empty", "Hard"], "correct": 0},
    {"q": "The opposite of 'New' is...", "options": ["Young", "Old", "Bad", "Soft"], "correct": 1},
    {"q": "What is the opposite of 'Easy'?", "options": ["Simple", "Hard", "Difficult", "Slow"], "correct": 2},
    {"q": "The opposite of 'Full' is...", "options": ["Empty", "Low", "Narrow", "Short"], "correct": 0},
    {"q": "What is the opposite of 'Smart'?", "options": ["Kind", "Stupid", "Lazy", "Weak"], "correct": 1},
    {"q": "The opposite of 'Love' is...", "options": ["Like", "Hate", "Angry", "Bad"], "correct": 1},
    {"q": "What is the opposite of 'Always'?", "options": ["Sometimes", "Never", "Often", "Usually"], "correct": 1},
    {"q": "The opposite of 'Win' is...", "options": ["Lose", "Play", "Stop", "Fail"], "correct": 0},
    {"q": "What is the opposite of 'Deep'?", "options": ["High", "Shallow", "Wide", "Long"], "correct": 1},
  ];

  @override
  void initState() {
    super.initState();
    flutterTts.setLanguage("en-US");
  }

  Future<void> _speak(String text) async {
    await flutterTts.speak(text);
  }

  void _handleAnswer(int index) {
    if (isAnswered) return;
    setState(() {
      selectedOptionIndex = index;
      isAnswered = true;
      if (index == questions[currentQuestionIndex]['correct']) {
        correctAnswers++;
      } else {
        wrongAnswers++;
      }
    });
  }

  void _nextQuestion() {
    if (currentQuestionIndex < questions.length - 1) {
      setState(() {
        currentQuestionIndex++;
        selectedOptionIndex = null;
        isAnswered = false;
      });
    } else {
      _saveResult();
      _showFinalResult();
    }
  }

  Future<void> _saveResult() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> results = prefs.getStringList('quiz_results') ?? [];
    String score = "${DateTime.now().toString().substring(0, 16)} | Score: $correctAnswers/20";
    results.add(score);
    await prefs.setStringList('quiz_results', results);
  }

  void _showFinalResult() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text("Quiz Finished!", textAlign: TextAlign.center),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text("Correct: $correctAnswers", style: const TextStyle(color: Colors.green, fontSize: 18)),
            Text("Wrong: $wrongAnswers", style: const TextStyle(color: Colors.red, fontSize: 18)),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Close")),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                currentQuestionIndex = 0;
                correctAnswers = 0;
                wrongAnswers = 0;
                selectedOptionIndex = null;
                isAnswered = false;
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
    var q = questions[currentQuestionIndex];
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text("Opposites Quiz"),
        backgroundColor: Colors.indigo,
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: _showScoresHistory,
            tooltip: "عرض الدرجات السابقة",
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildStatCard("Correct", correctAnswers, Colors.green),
                _buildStatCard("Question", "${currentQuestionIndex + 1}/20", Colors.indigo),
                _buildStatCard("Wrong", wrongAnswers, Colors.red),
              ],
            ),
            const SizedBox(height: 30),
            GestureDetector(
              onTap: () => _speak(q['q']),
              child: Card(
                elevation: 4,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                child: Container(
                  padding: const EdgeInsets.all(20),
                  width: double.infinity,
                  child: Column(
                    children: [
                      const Icon(Icons.volume_up, color: Colors.indigo, size: 30),
                      const SizedBox(height: 10),
                      Text(
                        q['q'],
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 30),
            ...List.generate(4, (index) {
              return _buildOptionButton(index, q['options'][index], q['correct']);
            }),
            const Spacer(),
            if (isAnswered)
              ElevatedButton(
                onPressed: _nextQuestion,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo,
                  padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                ),
                child: Text(
                  currentQuestionIndex == 19 ? "Finish Quiz" : "Next Question",
                  style: const TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(String label, dynamic value, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: color),
      ),
      child: Column(
        children: [
          Text(label, style: TextStyle(color: color, fontWeight: FontWeight.bold)),
          Text("$value", style: TextStyle(color: color, fontSize: 18, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildOptionButton(int index, String text, int correctIndex) {
    Color btnColor = Colors.white;
    Color textColor = Colors.black87;

    if (isAnswered) {
      if (index == correctIndex) {
        btnColor = Colors.green;
        textColor = Colors.white;
      } else if (index == selectedOptionIndex) {
        btnColor = Colors.red;
        textColor = Colors.white;
      }
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: SizedBox(
        width: double.infinity,
        height: 60,
        child: ElevatedButton(
          onPressed: () => _handleAnswer(index),
          style: ElevatedButton.styleFrom(
            backgroundColor: btnColor,
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
              side: BorderSide(
                color: isAnswered && index == correctIndex ? Colors.green : Colors.grey.shade300,
              ),
            ),
          ),
          child: Text(
            text,
            style: TextStyle(fontSize: 18, color: textColor, fontWeight: FontWeight.w600),
          ),
        ),
      ),
    );
  }

  void _showScoresHistory() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> results = prefs.getStringList('quiz_results') ?? [];

    if (!mounted) return; // إضافة التحقق من Mounted لحل مشكلة async gaps

    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(25))),
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text(
              "سجل الدرجات",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.indigo),
            ),
            const Divider(),
            Expanded(
              child: results.isEmpty
                  ? const Center(child: Text("لا توجد نتائج مسجلة بعد"))
                  : ListView.builder(
                      itemCount: results.length,
                      itemBuilder: (context, index) => ListTile(
                        leading: const Icon(Icons.star, color: Colors.amber),
                        title: Text(results[index]),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}