import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Unit2QuizLesson1 extends StatefulWidget {
  const Unit2QuizLesson1({super.key});

  @override
  State<Unit2QuizLesson1> createState() => _Unit2QuizPageState();
}

class _Unit2QuizPageState extends State<Unit2QuizLesson1> {
  final FlutterTts flutterTts = FlutterTts();
  int currentQuestionIndex = 0;
  int correctAnswers = 0;
  int wrongAnswers = 0;
  String? selectedOption;
  bool isAnswered = false;
  List<String> quizHistory = []; // لتخزين سجل الدرجات محلياً

  final List<Map<String, dynamic>> questions = [
    {"question": "How does Saleh come to school?", "options": ["By Plane", "He runs", "By Ship"], "answer": "He runs"},
    {"question": "An aeroplane is a type of ------- transport.", "options": ["Land", "Sea", "Air"], "answer": "Air"},
    {"question": "Yesterday, I ------- to the park.", "options": ["go", "went", "going"], "answer": "went"},
    {"question": "Taha ------- to school.", "options": ["walks", "flies", "swims"], "answer": "walks"},
    {"question": "What is the past tense of 'buy'?", "options": ["buyed", "bought", "buys"], "answer": "bought"},
    {"question": "A ship travels on -------.", "options": ["Rail", "Water", "Road"], "answer": "Water"},
    {"question": "My father ------- a new car last week.", "options": ["buys", "buying", "bought"], "answer": "bought"},
    {"question": "------- is a land transport with two wheels.", "options": ["A bus", "A bicycle", "A van"], "answer": "A bicycle"},
    {"question": "Did you ------- your homework yesterday?", "options": ["do", "did", "done"], "answer": "do"},
    {"question": "We go to India by -------.", "options": ["Bus", "Plane", "Taxi"], "answer": "Plane"},
    {"question": "A train moves on a -------.", "options": ["Road", "Railway", "Water"], "answer": "Railway"},
    {"question": "She ------- lunch an hour ago.", "options": ["eats", "ate", "eating"], "answer": "ate"},
    {"question": "Which one is air transport?", "options": ["Helicopter", "Car", "Boat"], "answer": "Helicopter"},
    {"question": "The past tense of 'see' is -------.", "options": ["seen", "saw", "sees"], "answer": "saw"},
    {"question": "A ------- is very long and carries many people.", "options": ["Bike", "Bus", "Taxi"], "answer": "Bus"},
    {"question": "I ------- to London last year.", "options": ["fly", "flew", "flying"], "answer": "flew"},
    {"question": "A truck is used to carry -------.", "options": ["Heavy loads", "People only", "Water only"], "answer": "Heavy loads"},
    {"question": "The past tense of 'take' is -------.", "options": ["taked", "took", "takes"], "answer": "took"},
    {"question": "They ------- football yesterday.", "options": ["play", "played", "playing"], "answer": "played"},
    {"question": "A boat is a type of ------- transport.", "options": ["Air", "Sea", "Land"], "answer": "Sea"},
  ];

  @override
  void initState() {
    super.initState();
    _loadHistory();
  }

  // تحميل السجل من ذاكرة الهاتف
  Future<void> _loadHistory() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      quizHistory = prefs.getStringList('unit2_quiz_history') ?? [];
    });
  }

  // حفظ النتيجة في ذاكرة الهاتف
  Future<void> _saveResult() async {
    final prefs = await SharedPreferences.getInstance();
    String result = "Score: $correctAnswers/${questions.length} - ${DateTime.now().toString().substring(0, 16)}";
    quizHistory.insert(0, result); // إضافة النتيجة الجديدة في البداية
    await prefs.setStringList('unit2_quiz_history', quizHistory);
  }

  Future<void> _speak(String text) async {
    await flutterTts.stop();
    await flutterTts.setLanguage("en-US");
    await flutterTts.speak(text);
  }

  void checkAnswer(String option) {
    if (isAnswered) return;
    setState(() {
      selectedOption = option;
      isAnswered = true;
      if (option == questions[currentQuestionIndex]['answer']) {
        correctAnswers++;
        _speak("Correct!");
      } else {
        wrongAnswers++;
        _speak("Wrong answer. The correct is ${questions[currentQuestionIndex]['answer']}");
      }
    });
  }

  void nextQuestion() {
    setState(() {
      if (currentQuestionIndex < questions.length - 1) {
        currentQuestionIndex++;
        selectedOption = null;
        isAnswered = false;
      } else {
        _saveResult(); // حفظ النتيجة عند الانتهاء
        _showResultDialog();
      }
    });
  }

  void _showResultDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text("Quiz Completed! 🏆"),
        content: Text("Correct: $correctAnswers\nWrong: $wrongAnswers"),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text("Finish"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    var currentQuestion = questions[currentQuestionIndex];

    return Scaffold(
      backgroundColor: const Color(0xFFF0F2F5),
      appBar: AppBar(
        title: const Text("Unit 2 Master Quiz"),
        backgroundColor: Colors.greenAccent[700],
        actions: [
          // زر القائمة المنسدلة لعرض السجل
          PopupMenuButton<String>(
            icon: const Icon(Icons.history, color: Colors.white),
            tooltip: "Show History",
            onSelected: (value) {},
            itemBuilder: (BuildContext context) {
              if (quizHistory.isEmpty) {
                return [const PopupMenuItem(child: Text("No history yet"))];
              }
              return quizHistory.map((String record) {
                return PopupMenuItem<String>(
                  child: Text(record, style: const TextStyle(fontSize: 12)),
                );
              }).toList();
            },
          ),
        ],
      ),
      body: Column(
        children: [
          _buildScoreBoard(),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              elevation: 5,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Text(
                      "Question ${currentQuestionIndex + 1}/${questions.length}",
                      style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 15),
                    GestureDetector(
                      onTap: () => _speak(currentQuestion['question']),
                      child: Text(
                        currentQuestion['question'],
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              itemCount: currentQuestion['options'].length,
              itemBuilder: (context, index) {
                String option = currentQuestion['options'][index];
                Color btnColor = Colors.white;
                if (isAnswered) {
                  if (option == currentQuestion['answer']) {
                    btnColor = Colors.greenAccent;
                  } else if (option == selectedOption) {
                    btnColor = Colors.redAccent;
                  }
                }
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: btnColor,
                      foregroundColor: Colors.black87,
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                      side: BorderSide(
                          color: isAnswered && option == currentQuestion['answer'] ? Colors.green : Colors.transparent,
                          width: 2),
                    ),
                    onPressed: () {
                      _speak(option);
                      checkAnswer(option);
                    },
                    child: Text(option, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                  ),
                );
              },
            ),
          ),
          if (isAnswered)
            Padding(
              padding: const EdgeInsets.all(20),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueAccent,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                    padding: const EdgeInsets.all(15),
                  ),
                  onPressed: nextQuestion,
                  child: const Text("Next Question ➔", style: TextStyle(color: Colors.white, fontSize: 18)),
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
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _scoreItem("Correct", correctAnswers, Colors.green),
          _scoreItem("Wrong", wrongAnswers, Colors.red),
        ],
      ),
    );
  }

  Widget _scoreItem(String label, int value, Color color) {
    return Column(
      children: [
        Text(label, style: TextStyle(color: color, fontWeight: FontWeight.bold)),
        Text("$value", style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
      ],
    );
  }
}