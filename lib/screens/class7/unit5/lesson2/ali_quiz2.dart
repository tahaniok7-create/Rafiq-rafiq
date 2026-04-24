import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:shared_preferences/shared_preferences.dart'; // مكتبة التخزين
import 'dart:convert'; // للتعامل مع البيانات المخزنة
import 'package:intl/intl.dart'; // لتنسيق التاريخ

class AliQuiz2 extends StatefulWidget {
  const AliQuiz2({super.key});

  @override
  State<AliQuiz2> createState() => _AliQuiz2State();
}

class _AliQuiz2State extends State<AliQuiz2> {
  final FlutterTts flutterTts = FlutterTts();
  int correctAnswers = 0;
  int wrongAnswers = 0;
  int currentQuestionIndex = 0;
  bool? isCorrect;
  int? selectedIndex;

  final List<Map<String, dynamic>> questions = [
    {"q": "Ali ..... up at 7:00.", "a": ["get", "gets", "getting"], "correct": 1},
    {"q": "I ..... to school by bus.", "a": ["go", "goes", "going"], "correct": 0},
    {"q": "He ..... home at 2:00.", "a": ["come", "comes", "coming"], "correct": 1},
    {"q": "We ..... breakfast in the morning.", "a": ["has", "have", "having"], "correct": 1},
    {"q": "What time ..... she get up?", "a": ["do", "does", "is"], "correct": 1},
    {"q": "Tom ..... his teeth before sleep.", "a": ["brush", "brushes", "brushing"], "correct": 1},
    {"q": "They ..... football in the park.", "a": ["play", "plays", "playing"], "correct": 0},
    {"q": "She ..... her mother in the kitchen.", "a": ["help", "helps", "helping"], "correct": 1},
    {"q": "I ..... my bed every morning.", "a": ["make", "makes", "making"], "correct": 0},
    {"q": "He ..... to school at 8:00.", "a": ["go", "goes", "gone"], "correct": 1},
    {"q": "Sara ..... a storybook at night.", "a": ["read", "reads", "reading"], "correct": 1},
    {"q": "It is 6:30. It is ..... .", "a": ["six o'clock", "half past six", "six thirty-five"], "correct": 1},
    {"q": "Ahmed ..... up early.", "a": ["wake", "wakes", "waking"], "correct": 1},
    {"q": "Do you ..... your homework?", "a": ["do", "does", "doing"], "correct": 0},
    {"q": "Mona ..... milk in the morning.", "a": ["drink", "drinks", "drinking"], "correct": 1},
  ];

  // --- دوال نظام تخزين الدرجات ---
  Future<void> _saveScore() async {
    final prefs = await SharedPreferences.getInstance();
    // مفتاح فريد لهذا الاختبار (AliQuiz2) لضمان الاستقلالية
    List<String> scores = prefs.getStringList('AliQuiz2_Scores') ?? [];
    
    Map<String, dynamic> scoreEntry = {
      'correct': correctAnswers,
      'wrong': wrongAnswers,
      'date': DateFormat('yyyy-MM-dd | kk:mm').format(DateTime.now()),
    };
    
    scores.add(jsonEncode(scoreEntry));
    await prefs.setStringList('AliQuiz2_Scores', scores);
  }

  void _showHistory() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> scores = prefs.getStringList('AliQuiz2_Scores') ?? [];
    List<Map<String, dynamic>> history = scores.map((s) => jsonDecode(s) as Map<String, dynamic>).toList();

    showModalBottomSheet(
      // ignore: use_build_context_synchronously
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(20),
          height: 400,
          child: Column(
            children: [
              const Text("Quiz History - سجل الدرجات", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const Divider(),
              Expanded(
                child: history.isEmpty 
                    ? const Center(child: Text("No records yet!"))
                    : ListView.builder(
                        itemCount: history.length,
                        itemBuilder: (context, index) {
                          final item = history.reversed.toList()[index];
                          return Card(
                            child: ListTile(
                              leading: const Icon(Icons.stars, color: Colors.amber),
                              title: Text("Correct: ${item['correct']} | Wrong: ${item['wrong']}"),
                              subtitle: Text(item['date']),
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
  // -----------------------------

  void _checkAnswer(int index) {
    if (selectedIndex != null) return;

    setState(() {
      selectedIndex = index;
      if (index == questions[currentQuestionIndex]['correct']) {
        correctAnswers++;
        isCorrect = true;
      } else {
        wrongAnswers++;
        isCorrect = false;
      }
    });

    Future.delayed(const Duration(seconds: 1), () {
      if (currentQuestionIndex < questions.length - 1) {
        setState(() {
          currentQuestionIndex++;
          selectedIndex = null;
          isCorrect = null;
        });
      } else {
        _saveScore(); // حفظ الدرجة عند انتهاء الاختبار
        _showResultDialog();
      }
    });
  }

  void _showResultDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text("Quiz Finished! 🎉"),
        content: Text("Correct: $correctAnswers\nWrong: $wrongAnswers\nYour score has been saved!"),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                currentQuestionIndex = 0;
                correctAnswers = 0;
                wrongAnswers = 0;
                selectedIndex = null;
              });
            },
            child: const Text("Restart"),
          )
        ],
      ),
    );
  }

  Future<void> _speak(String text) async {
    await flutterTts.setLanguage("en-US");
    await flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F5F9),
      appBar: AppBar(
        title: const Text("Unit 5 Quiz"), 
        backgroundColor: Colors.indigo, 
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.history_rounded),
            onPressed: _showHistory, // زر عرض السجل
            tooltip: "Show History",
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
                _buildStatBox("Questions", "${currentQuestionIndex + 1}/${questions.length}", Colors.blue),
                _buildStatBox("Correct", "$correctAnswers", Colors.green),
                _buildStatBox("Wrong", "$wrongAnswers", Colors.red),
              ],
            ),
            const SizedBox(height: 30),
            GestureDetector(
              onTap: () => _speak(questions[currentQuestionIndex]['q'].replaceAll(".....", "blank")),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(25),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
                child: Text(
                  questions[currentQuestionIndex]['q'],
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
            const SizedBox(height: 25),
            ...List.generate(3, (index) {
              String optionText = questions[currentQuestionIndex]['a'][index];
              return _buildOption(index, optionText);
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildStatBox(String label, String value, Color color) {
    return Container(
      width: 100,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(15), border: Border.all(color: color)),
      child: Column(
        children: [
          Text(label, style: TextStyle(color: color, fontWeight: FontWeight.bold)),
          Text(value, style: TextStyle(color: color, fontSize: 18, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildOption(int index, String text) {
    Color bgColor = Colors.white;
    if (selectedIndex != null) {
      if (index == questions[currentQuestionIndex]['correct']) {
        bgColor = Colors.green[100]!;
      } else if (index == selectedIndex) {
        bgColor = Colors.red[100]!;
      }
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: () {
          _speak(text);
          _checkAnswer(index);
        },
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: selectedIndex == index ? Colors.indigo : Colors.grey[300]!),
          ),
          child: Text(text, style: const TextStyle(fontSize: 18)),
        ),
      ),
    );
  }
}