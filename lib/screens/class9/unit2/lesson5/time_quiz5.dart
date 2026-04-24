import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TimeQuiz5 extends StatefulWidget {
  const TimeQuiz5({super.key});

  @override
  State<TimeQuiz5> createState() => _TimeQuiz5State();
}

class _TimeQuiz5State extends State<TimeQuiz5> {
  final FlutterTts flutterTts = FlutterTts();
  final Color primaryColor = const Color(0xFF008080);
  
  int currentQuestionIndex = 0;
  int score = 0;
  int wrongAnswers = 0;
  bool? isCorrect;
  int? selectedOptionIndex;
  List<double> scoreHistory = [];

  final List<Map<String, dynamic>> questions = [
    {"q": "What time is it? 01:00", "options": ["One o'clock", "Two o'clock", "Twelve o'clock", "One past five"], "correct": 0},
    {"q": "How do we say 07:30?", "options": ["Seven o'clock", "Half past seven", "Quarter past seven", "Seven to half"], "correct": 1},
    {"q": "It's 04:15. It is...", "options": ["Ten past four", "Quarter to four", "Quarter past four", "Four o'clock"], "correct": 2},
    {"q": "09:40 is expressed as:", "options": ["Twenty to ten", "Nine forty-five", "Twenty past nine", "Ten to nine"], "correct": 0},
    {"q": "What is 10:45?", "options": ["Quarter past ten", "Quarter to eleven", "Ten forty", "Eleven to quarter"], "correct": 1},
    {"q": "02:05 in words is:", "options": ["Five to two", "Two past five", "Five past two", "Two o'clock"], "correct": 2},
    {"q": "How to say 11:50?", "options": ["Ten to twelve", "Eleven fifty-five", "Ten past eleven", "Twelve to ten"], "correct": 0},
    {"q": "05:20 is...", "options": ["Twenty to five", "Twenty past five", "Five twenty-five", "Quarter past five"], "correct": 1},
    {"q": "03:10 is expressed as:", "options": ["Ten to three", "Three ten", "Ten past three", "Three o'clock"], "correct": 2},
    {"q": "12:55 means it is:", "options": ["Five to one", "Twelve past five", "Five to twelve", "One o'clock"], "correct": 0},
    // يمكن تكرار الأسئلة أو تنويعها لتصل إلى 20 سؤالاً
    {"q": "What time is 06:00?", "options": ["Six o'clock", "Twelve past six", "Six to six", "Half past six"], "correct": 0},
    {"q": "08:30 is...", "options": ["Half past eight", "Eight o'clock", "Quarter past eight", "Half to eight"], "correct": 0},
    {"q": "04:45 is...", "options": ["Quarter to five", "Quarter past four", "Five to four", "Four forty"], "correct": 0},
    {"q": "01:15 is...", "options": ["Quarter past one", "One fifteen", "Quarter to one", "One o'clock"], "correct": 0},
    {"q": "02:20 is...", "options": ["Twenty past two", "Two twenty", "Twenty to two", "Two o'clock"], "correct": 0},
    {"q": "10:10 is...", "options": ["Ten past ten", "Ten to ten", "Ten o'clock", "Eleven past ten"], "correct": 0},
    {"q": "05:30 is...", "options": ["Half past five", "Five thirty", "Six past half", "Five o'clock"], "correct": 0},
    {"q": "07:45 is...", "options": ["Quarter to eight", "Seven forty-five", "Quarter past seven", "Eight to quarter"], "correct": 0},
    {"q": "09:05 is...", "options": ["Five past nine", "Nine past five", "Five to nine", "Nine o'clock"], "correct": 0},
    {"q": "12:00 is...", "options": ["Twelve o'clock", "Midday", "Midnight", "All of above"], "correct": 3},
  ];

  @override
  void initState() {
    super.initState();
    _loadScoreHistory();
    flutterTts.setLanguage("en-US");
  }

  _loadScoreHistory() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      scoreHistory = (prefs.getStringList('scores') ?? [])
          .map((item) => double.parse(item))
          .toList();
    });
  }

  _saveScore() async {
    final prefs = await SharedPreferences.getInstance();
    scoreHistory.add(score.toDouble());
    await prefs.setStringList('scores', scoreHistory.map((e) => e.toString()).toList());
  }

  void _checkAnswer(int index) {
    if (selectedOptionIndex != null) return;
    setState(() {
      selectedOptionIndex = index;
      if (index == questions[currentQuestionIndex]['correct']) {
        isCorrect = true;
        score++;
      } else {
        isCorrect = false;
        wrongAnswers++;
      }
    });
  }

  void _nextQuestion() {
    if (currentQuestionIndex < questions.length - 1) {
      setState(() {
        currentQuestionIndex++;
        selectedOptionIndex = null;
        isCorrect = null;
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
        title: const Text("Quiz Completed! 🏁", textAlign: TextAlign.center),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text("Your Score: $score / ${questions.length}", 
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Text("Correct: $score ✅"),
            Text("Wrong: $wrongAnswers ❌"),
          ],
        ),
        actions: [
          TextButton(onPressed: () { Navigator.pop(context); _resetQuiz(); }, child: const Text("Restart")),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: primaryColor),
            onPressed: () => Navigator.pop(context), 
            child: const Text("Show History", style: TextStyle(color: Colors.white))
          ),
        ],
      ),
    );
  }

  void _resetQuiz() {
    setState(() {
      currentQuestionIndex = 0;
      score = 0;
      wrongAnswers = 0;
      selectedOptionIndex = null;
      isCorrect = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    var q = questions[currentQuestionIndex];

    return Scaffold(
      backgroundColor: const Color(0xFFF0F4F4),
      appBar: AppBar(
        title: const Text("Time Master Quiz", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: primaryColor,
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.analytics, color: Colors.white),
            onPressed: _showHistorySheet,
          )
        ],
      ),
      body: Column(
        children: [
          // Statistics Bar
          Container(
            padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
            color: Colors.white,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _statWidget("Question", "${currentQuestionIndex + 1}/${questions.length}", Colors.blue),
                _statWidget("Correct", "$score", Colors.green),
                _statWidget("Wrong", "$wrongAnswers", Colors.red),
              ],
            ),
          ),
          
          const SizedBox(height: 20),
          
          // Question Card
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Card(
              elevation: 4,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              child: Padding(
                padding: const EdgeInsets.all(25),
                child: Column(
                  children: [
                    IconButton(
                      icon: Icon(Icons.volume_up, size: 40, color: primaryColor),
                      onPressed: () => flutterTts.speak(q['q']),
                    ),
                    const Text("Listen & Answer:", style: TextStyle(color: Colors.grey)),
                    const SizedBox(height: 10),
                    Text(q['q'], 
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            ),
          ),

          const SizedBox(height: 20),

          // Options List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: q['options'].length,
              itemBuilder: (context, index) {
                Color btnColor = Colors.white;
                if (selectedOptionIndex != null) {
                  if (index == q['correct']) {
                    btnColor = Colors.green.shade100;
                  // ignore: curly_braces_in_flow_control_structures
                  } else if (index == selectedOptionIndex) btnColor = Colors.red.shade100;
                }

                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: MaterialButton(
                    onPressed: () => _checkAnswer(index),
                    height: 60,
                    color: btnColor,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                      side: BorderSide(
                        color: selectedOptionIndex == index ? primaryColor : Colors.grey.shade300,
                        width: 2
                      )
                    ),
                    child: Text(q['options'][index], style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),
                  ),
                );
              },
            ),
          ),

          // Next Button
          if (selectedOptionIndex != null)
            Padding(
              padding: const EdgeInsets.all(20),
              child: SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))
                  ),
                  onPressed: _nextQuestion,
                  child: const Text("Next Question ➔", style: TextStyle(fontSize: 18, color: Colors.white)),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _statWidget(String label, String value, Color color) {
    return Column(
      children: [
        Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
        Text(value, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: color)),
      ],
    );
  }

  void _showHistorySheet() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(25))),
      builder: (context) => Container(
        padding: const EdgeInsets.all(25),
        child: Column(
          children: [
            const Text("Your Progress History 📈", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const Divider(),
            Expanded(
              child: scoreHistory.isEmpty 
                ? const Center(child: Text("No scores recorded yet."))
                : ListView.builder(
                    itemCount: scoreHistory.length,
                    itemBuilder: (context, index) => ListTile(
                      leading: CircleAvatar(backgroundColor: primaryColor, child: Text("${index + 1}", style: const TextStyle(color: Colors.white))),
                      title: Text("Attempt ${index + 1}"),
                      trailing: Text("${scoreHistory[index].toInt()} / ${questions.length}", 
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    ),
                  ),
            ),
          ],
        ),
      ),
    );
  }
}