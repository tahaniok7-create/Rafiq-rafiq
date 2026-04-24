import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:shared_preferences/shared_preferences.dart'; // مكتبة التخزين
import 'dart:convert'; // للتعامل مع البيانات
import 'package:intl/intl.dart'; // لتنسيق الوقت والتاريخ

class AfterQuiz5 extends StatefulWidget {
  const AfterQuiz5({super.key});

  @override
  State<AfterQuiz5> createState() => _AfterQuiz5State();
}

class _AfterQuiz5State extends State<AfterQuiz5> {
  final FlutterTts _flutterTts = FlutterTts();
  int _currentIndex = 0;
  int _correctAnswers = 0;
  int _wrongAnswers = 0;
  bool _isAnswered = false;
  int? _selectedOptionIndex;

  final List<Map<String, dynamic>> _questions = [
    {
      "question": "What do you do at 6 AM?",
      "options": ["I wake up", "I go to sleep", "I watch TV", "I play football"],
      "correct": 0,
    },
    {
      "question": "After school, Anne ..... books.",
      "options": ["read", "reads", "reading", "red"],
      "correct": 1,
    },
    {
      "question": "Tom and Bill ..... football after school.",
      "options": ["plays", "playing", "play", "played"],
      "correct": 2,
    },
    {
      "question": "I wash my face with ..... water.",
      "options": ["hot", "cold", "dirty", "black"],
      "correct": 1,
    },
    {
      "question": "Choose the correct spelling:",
      "options": ["Chise", "Chese", "Cheese", "Cheeze"],
      "correct": 2,
    },
    {
      "question": "I ..... my teeth twice a day.",
      "options": ["wash", "brush", "clean", "paint"],
      "correct": 1,
    },
    {
      "question": "What does Tom do on Friday?",
      "options": ["He listens to cassettes", "He reads books", "He swims", "He shops"],
      "correct": 0,
    },
    {
      "question": "I help my ..... in the kitchen.",
      "options": ["father", "mother", "cat", "friend"],
      "correct": 1,
    },
    {
      "question": "I ..... to school by bus.",
      "options": ["go", "goes", "going", "went"],
      "correct": 0,
    },
    {
      "question": "We use 'ea' in which word?",
      "options": ["Coffee", "Green", "Teeth", "Clean"],
      "correct": 3,
    },
    {
      "question": "I make my ..... every morning.",
      "options": ["food", "bed", "homework", "car"],
      "correct": 1,
    },
    {
      "question": "I ..... TV for an hour.",
      "options": ["see", "look", "watch", "listen"],
      "correct": 2,
    },
    {
      "question": "After school, I ..... my homework.",
      "options": ["make", "do", "write", "study"],
      "correct": 1,
    },
    {
      "question": "I ..... my friends on weekends.",
      "options": ["visit", "visits", "visiting", "go"],
      "correct": 0,
    },
    {
      "question": "I drink a glass of ..... in the morning.",
      "options": ["bread", "water", "pizza", "sand"],
      "correct": 1,
    },
    {
      "question": "I ..... the plants in the garden.",
      "options": ["eat", "water", "play", "sleep"],
      "correct": 1,
    },
    {
      "question": "I go ..... in the pool.",
      "options": ["shopping", "swimming", "running", "walking"],
      "correct": 1,
    },
    {
      "question": "I ..... to music to relax.",
      "options": ["hear", "listen", "watch", "sound"],
      "correct": 1,
    },
    {
      "question": "I charge my ..... at night.",
      "options": ["book", "phone", "bed", "clothes"],
      "correct": 1,
    },
    {
      "question": "I set the ..... for tomorrow.",
      "options": ["table", "alarm", "door", "light"],
      "correct": 1,
    },
  ];

  // --- دوال التخزين والسجل ---
  Future<void> _saveScoreToHistory() async {
    final prefs = await SharedPreferences.getInstance();
    // مفتاح فريد لهذا الاختبار لضمان استقلاليته
    List<String> history = prefs.getStringList('AfterQuiz5_History') ?? [];
    
    Map<String, dynamic> result = {
      'score': _correctAnswers,
      'total': _questions.length,
      'date': DateFormat('yyyy/MM/dd - hh:mm a').format(DateTime.now()),
    };
    
    history.add(jsonEncode(result));
    await prefs.setStringList('AfterQuiz5_History', history);
  }

  void _showHistory() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> historyJson = prefs.getStringList('AfterQuiz5_History') ?? [];
    List<Map<String, dynamic>> history = historyJson.map((e) => jsonDecode(e) as Map<String, dynamic>).toList();

    showModalBottomSheet(
      // ignore: use_build_context_synchronously
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text("Score History - سجل الدرجات", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.deepPurple)),
            const Divider(),
            Expanded(
              child: history.isEmpty 
                ? const Center(child: Text("No records yet"))
                : ListView.builder(
                    itemCount: history.length,
                    itemBuilder: (context, index) {
                      final item = history.reversed.toList()[index];
                      return ListTile(
                        leading: const Icon(Icons.stars, color: Colors.amber),
                        title: Text("Score: ${item['score']} / ${item['total']}"),
                        subtitle: Text(item['date']),
                      );
                    },
                  ),
            ),
          ],
        ),
      ),
    );
  }
  // -------------------------

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.5);
  }

  void _speak(String text) async {
    await _flutterTts.stop();
    await _flutterTts.speak(text);
  }

  void _handleAnswer(int selectedIndex) {
    if (_isAnswered) return;

    setState(() {
      _isAnswered = true;
      _selectedOptionIndex = selectedIndex;
      if (selectedIndex == _questions[_currentIndex]['correct']) {
        _correctAnswers++;
        _speak("Excellent! Correct answer");
      } else {
        _wrongAnswers++;
        _speak("Not quite. Try to remember for next time");
      }
    });

    Future.delayed(const Duration(seconds: 2), () {
      if (_currentIndex < _questions.length - 1) {
        setState(() {
          _currentIndex++;
          _isAnswered = false;
          _selectedOptionIndex = null;
        });
      } else {
        _saveScoreToHistory(); // حفظ النتيجة عند الانتهاء
        _showResultDialog();
      }
    });
  }

  void _showResultDialog() {
    _speak("Quiz finished! Your score is $_correctAnswers out of ${_questions.length}");
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text("Quiz Results 🏆", textAlign: TextAlign.center),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text("Correct: $_correctAnswers", style: const TextStyle(color: Colors.green, fontSize: 18)),
            Text("Wrong: $_wrongAnswers", style: const TextStyle(color: Colors.red, fontSize: 18)),
            const SizedBox(height: 20),
            Text("Total Score: ${(_correctAnswers / _questions.length * 100).toInt()}%"),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                _currentIndex = 0;
                _correctAnswers = 0;
                _wrongAnswers = 0;
                _isAnswered = false;
              });
            },
            child: const Text("Restart Quiz"),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Close"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    var currentQuestion = _questions[_currentIndex];

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("Unit 5 Final Quiz"),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: _showHistory, // زر السجل
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(15),
              decoration: const BoxDecoration(
                color: Colors.deepPurple,
                borderRadius: BorderRadius.only(bottomLeft: Radius.circular(30), bottomRight: Radius.circular(30)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildStatCard("Question", "${_currentIndex + 1}/${_questions.length}", Colors.white),
                  _buildStatCard("Correct", "$_correctAnswers", Colors.greenAccent),
                  _buildStatCard("Wrong", "$_wrongAnswers", Colors.redAccent),
                ],
              ),
            ),
            const SizedBox(height: 30),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: InkWell(
                onTap: () => _speak(currentQuestion['question']),
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white, 
                    borderRadius: BorderRadius.circular(20), 
                    boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)]
                  ),
                  child: Column(
                    children: [
                      const Icon(Icons.help_outline, color: Colors.deepPurple, size: 40),
                      const SizedBox(height: 10),
                      Text(
                        currentQuestion['question'],
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 30),
            ...List.generate(currentQuestion['options'].length, (index) {
              String optionText = currentQuestion['options'][index];
              bool isCorrect = index == currentQuestion['correct'];
              bool isSelected = _selectedOptionIndex == index;

              Color bgColor = Colors.white;
              if (_isAnswered) {
                if (isCorrect) bgColor = Colors.green.shade100;
                if (isSelected && !isCorrect) bgColor = Colors.red.shade100;
              }

              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                child: InkWell(
                  onTap: () {
                    _speak(optionText);
                    _handleAnswer(index);
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 15),
                    decoration: BoxDecoration(
                      color: bgColor,
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(
                        color: _isAnswered && isCorrect 
                            ? Colors.green 
                            : (_isAnswered && isSelected ? Colors.red : Colors.grey.shade300),
                        width: 2,
                      ),
                    ),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Align(
                          alignment: Alignment.centerLeft,
                          child: CircleAvatar(
                            radius: 14,
                            backgroundColor: Colors.deepPurple.shade50,
                            child: Text("${index + 1}", style: const TextStyle(fontSize: 12, color: Colors.deepPurple, fontWeight: FontWeight.bold)),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 35),
                          child: Text(
                            optionText,
                            textAlign: TextAlign.center,
                            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.black87),
                          ),
                        ),
                        if (_isAnswered)
                          Align(
                            alignment: Alignment.centerRight,
                            child: isCorrect 
                                ? const Icon(Icons.check_circle, color: Colors.green, size: 22)
                                : (isSelected ? const Icon(Icons.cancel, color: Colors.red, size: 22) : null),
                          ),
                      ],
                    ),
                  ),
                ),
              );
            }),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(String label, String value, Color textColor) {
    return Column(
      children: [
        Text(label, style: const TextStyle(color: Colors.white70, fontSize: 12)),
        const SizedBox(height: 4),
        Text(value, style: TextStyle(color: textColor, fontSize: 18, fontWeight: FontWeight.bold)),
      ],
    );
  }

  @override
  void dispose() {
    _flutterTts.stop();
    super.dispose();
  }
}