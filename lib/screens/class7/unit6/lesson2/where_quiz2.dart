import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:shared_preferences/shared_preferences.dart'; // مكتبة التخزين
import 'dart:convert'; // للتعامل مع البيانات JSON
import 'package:intl/intl.dart'; // لتنسيق الوقت والتاريخ

class WhereQuiz2 extends StatefulWidget {
  const WhereQuiz2({super.key});

  @override
  State<WhereQuiz2> createState() => _WhereQuiz2State();
}

class _WhereQuiz2State extends State<WhereQuiz2> {
  final FlutterTts _flutterTts = FlutterTts();
  int _currentQuestionIndex = 0;
  int _correctAnswers = 0;
  int _wrongAnswers = 0;
  bool _isAnswered = false;
  int? _selectedOptionIndex;

  final List<Map<String, dynamic>> _questions = [
    {"q": "Where is Ali? He is ..... home.", "options": ["at", "in the"], "correct": 0},
    {"q": "The mom is ..... kitchen.", "options": ["at", "in the"], "correct": 1},
    {"q": "I am waiting ..... bus stop.", "options": ["at the", "in the"], "correct": 0},
    {"q": "They are playing ..... garden.", "options": ["at", "in the"], "correct": 1},
    {"q": "She is studying ..... university.", "options": ["at", "in the"], "correct": 0},
    {"q": "The car is ..... garage.", "options": ["at", "in the"], "correct": 1},
    {"q": "We are ..... party.", "options": ["at a", "in the"], "correct": 0},
    {"q": "Look! He is ..... top of the tree.", "options": ["at the", "in the"], "correct": 0},
    {"q": "The kids are ..... playground.", "options": ["at", "in the"], "correct": 1},
    {"q": "He is sleeping ..... bedroom.", "options": ["at", "in the"], "correct": 1},
    {"q": "I met him ..... entrance.", "options": ["at the", "in the"], "correct": 0},
    {"q": "The book is ..... library.", "options": ["at", "in the"], "correct": 1},
    {"q": "Wait for me ..... station.", "options": ["at the", "in the"], "correct": 0},
    {"q": "The bird is ..... cage.", "options": ["at", "in the"], "correct": 1},
    {"q": "My father is ..... work.", "options": ["at", "in the"], "correct": 0},
    {"q": "We are swimming ..... pool.", "options": ["at", "in the"], "correct": 1},
    {"q": "He is sitting ..... corner.", "options": ["at the", "in the"], "correct": 0},
    {"q": "The patient is ..... hospital.", "options": ["at", "in the"], "correct": 1},
    {"q": "I am ..... airport now.", "options": ["at the", "in the"], "correct": 0},
    {"q": "The teacher is ..... classroom.", "options": ["at", "in the"], "correct": 1},
  ];

  // --- دوال التخزين والسجل ---
  Future<void> _saveResult() async {
    final prefs = await SharedPreferences.getInstance();
    // مفتاح فريد لـ WhereQuiz2 لضمان استقلالية النتائج
    List<String> history = prefs.getStringList('WhereQuiz2_History') ?? [];
    
    Map<String, dynamic> result = {
      'score': _correctAnswers,
      'total': _questions.length,
      'date': DateFormat('yyyy/MM/dd - hh:mm a').format(DateTime.now()),
    };
    
    history.add(jsonEncode(result));
    await prefs.setStringList('WhereQuiz2_History', history);
  }

  void _showHistorySheet() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> historyJson = prefs.getStringList('WhereQuiz2_History') ?? [];
    List<Map<String, dynamic>> history = historyJson
        .map((e) => jsonDecode(e) as Map<String, dynamic>)
        .toList();

    showModalBottomSheet(
      // ignore: use_build_context_synchronously
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text(
              "Where Quiz History - سجل الدرجات", 
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.indigo),
            ),
            const Divider(),
            Expanded(
              child: history.isEmpty 
                ? const Center(child: Text("لا توجد نتائج مسجلة بعد"))
                : ListView.builder(
                    itemCount: history.length,
                    itemBuilder: (context, index) {
                      final item = history.reversed.toList()[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(vertical: 5),
                        child: ListTile(
                          leading: const Icon(Icons.stars, color: Colors.amber),
                          title: Text("الدرجة: ${item['score']} / ${item['total']}"),
                          subtitle: Text(item['date']),
                        ),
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
    _flutterTts.setLanguage("en-US");
  }

  void _speak(String text) async {
    await _flutterTts.stop();
    await _flutterTts.speak(text);
  }

  void _checkAnswer(int selectedIndex) {
    if (_isAnswered) return;

    setState(() {
      _isAnswered = true;
      _selectedOptionIndex = selectedIndex;
      if (selectedIndex == _questions[_currentQuestionIndex]['correct']) {
        _correctAnswers++;
        _speak("Correct answer");
      } else {
        _wrongAnswers++;
        _speak("Wrong answer");
      }
    });
  }

  void _nextQuestion() {
    if (_currentQuestionIndex < _questions.length - 1) {
      setState(() {
        _currentQuestionIndex++;
        _isAnswered = false;
        _selectedOptionIndex = null;
      });
    } else {
      _saveResult(); // حفظ النتيجة عند بلوغ النهاية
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
        content: Text("Correct: $_correctAnswers\nWrong: $_wrongAnswers", 
          textAlign: TextAlign.center, style: const TextStyle(fontSize: 18)),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text("Close"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final currentQ = _questions[_currentQuestionIndex];

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text("Where Quiz", style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: _showHistorySheet, // زر القائمة المنسدلة للسجل
          )
        ],
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            color: Colors.indigo,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildScoreItem("Questions", "${_currentQuestionIndex + 1}/${_questions.length}", Colors.white),
                _buildScoreItem("Correct", "$_correctAnswers", Colors.greenAccent),
                _buildScoreItem("Wrong", "$_wrongAnswers", Colors.redAccent),
              ],
            ),
          ),
          
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  InkWell(
                    onTap: () => _speak(currentQ['q']),
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(15),
                        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
                      ),
                      child: Column(
                        children: [
                          const Icon(Icons.volume_up, color: Colors.indigo),
                          const SizedBox(height: 10),
                          Text(
                            currentQ['q'],
                            textAlign: TextAlign.center,
                            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),

                  ...List.generate(currentQ['options'].length, (index) {
                    Color cardColor = Colors.white;
                    if (_isAnswered) {
                      if (index == currentQ['correct']) {
                        cardColor = Colors.green.shade100;
                      } else if (index == _selectedOptionIndex) {
                        cardColor = Colors.red.shade100;
                      }
                    }

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 15),
                      child: InkWell(
                        onTap: () => _checkAnswer(index),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(vertical: 18),
                          decoration: BoxDecoration(
                            color: cardColor,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: _isAnswered && index == currentQ['correct'] 
                                ? Colors.green 
                                : (_isAnswered && index == _selectedOptionIndex ? Colors.red : Colors.grey.shade300),
                              width: 2,
                            ),
                          ),
                          child: Text(
                            currentQ['options'][index],
                            textAlign: TextAlign.center,
                            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                    );
                  }),
                ],
              ),
            ),
          ),

          if (_isAnswered)
            Padding(
              padding: const EdgeInsets.all(20),
              child: ElevatedButton(
                onPressed: _nextQuestion,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 55),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text("Next Question", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildScoreItem(String label, String value, Color color) {
    return Column(
      children: [
        Text(label, style: const TextStyle(color: Colors.white70, fontSize: 12)),
        Text(value, style: TextStyle(color: color, fontSize: 18, fontWeight: FontWeight.bold)),
      ],
    );
  }

  @override
  void dispose() {
    _flutterTts.stop();
    super.dispose();
  }
}