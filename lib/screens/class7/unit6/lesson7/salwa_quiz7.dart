import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:shared_preferences/shared_preferences.dart'; // مكتبة التخزين
import 'dart:convert'; // للتعامل مع البيانات
import 'package:intl/intl.dart'; // لتنسيق الوقت والتاريخ

class SalwaQuiz7 extends StatefulWidget {
  const SalwaQuiz7({super.key});

  @override
  State<SalwaQuiz7> createState() => _SalwaQuizeState();
}

class _SalwaQuizeState extends State<SalwaQuiz7> {
  final FlutterTts _flutterTts = FlutterTts();
  int _currentIndex = 0;
  int _score = 0;
  int _wrongAnswers = 0;
  int? _selectedOptionIndex;
  bool _isAnswered = false;

  final List<Map<String, dynamic>> _questions = [
    {"q": "What is the symbol for 'Full Stop'?", "options": [".", ",", "?", "!"], "correct": 0},
    {"q": "Which mark is used to show ownership (e.g., Sarah's book)?", "options": ["Hyphen", "Comma", "Apostrophe", "Colons"], "correct": 2},
    {"q": "What is the Arabic name for 'Question Mark'?", "options": ["النقطة", "علامة الاستفهام", "الفاصلة", "القوسان"], "correct": 1},
    {"q": "Choose the correct symbol for 'Comma':", "options": [";", ":", ",", "."], "correct": 2},
    {"q": "Which punctuation mark is used to show strong emotion?", "options": ["Full Stop", "Exclamation Mark", "Semicolon", "Hyphen"], "correct": 1},
    {"q": "Symbol ':' is called:", "options": ["Semicolon", "Colons", "Apostrophe", "Quotation Marks"], "correct": 1},
    {"q": "The mark used for 'Shortened words' (like I'm) is:", "options": ["-", "'", "\"", ","], "correct": 1},
    {"q": "What is the usage of 'Parentheses' ( )?", "options": ["End a thought", "Show emotion", "Add extra info", "Link ideas"], "correct": 2},
    {"q": "The Arabic translation for 'Semicolon' is:", "options": ["الفاصلة", "الفاصلة المنقوطة", "النقطتان", "الوصلة"], "correct": 1},
    {"q": "Which mark connects words like 'Well-known'?", "options": ["Hyphen (-)", "Full Stop (.)", "Comma (,)", "Colons (:)"], "correct": 0},
    {"q": "The symbol '?' is called:", "options": ["Full Stop", "Exclamation Mark", "Question Mark", "Comma"], "correct": 2},
    {"q": "When do we use Quotation Marks ( \" \" )?", "options": ["To ask", "To mark speech", "To end a list", "To show ownership"], "correct": 1},
    {"q": "The name of '.' in American English is:", "options": ["Comma", "Period", "Hyphen", "Apostrophe"], "correct": 1},
    {"q": "Which mark separates ideas within a sentence?", "options": ["!", "?", ",", "."], "correct": 2},
    {"q": "The Arabic name for 'Hyphen' is:", "options": ["الوصلة", "علامة التعجب", "النقطة", "الفاصلة"], "correct": 0},
    {"q": "Symbol '!' is used in which sentence?", "options": ["Hello.", "How are you?", "Stop!", "I like milk,"], "correct": 2},
    {"q": "Which one is 'Semicolon'?", "options": [":", ";", ",", "."], "correct": 1},
    {"q": "What is 'Parentheses' in Arabic?", "options": ["القوسان", "علامات التنصيص", "الفاصلة العليا", "النقطتان"], "correct": 0},
    {"q": "The usage 'Introduces what follows' belongs to:", "options": ["Comma", "Colons", "Hyphen", "Question Mark"], "correct": 1},
    {"q": "Complete: I bought apples __ oranges, and milk.", "options": [".", "!", ",", "?"], "correct": 2},
  ];

  // --- دوال حفظ وعرض التاريخ ---
  Future<void> _saveResult() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> history = prefs.getStringList('SalwaQuiz7_History') ?? [];
    
    Map<String, dynamic> result = {
      'score': _score,
      'total': _questions.length,
      'date': DateFormat('yyyy/MM/dd - hh:mm a').format(DateTime.now()),
    };
    
    history.add(jsonEncode(result));
    await prefs.setStringList('SalwaQuiz7_History', history);
  }

  void _showHistory() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> historyJson = prefs.getStringList('SalwaQuiz7_History') ?? [];
    List<Map<String, dynamic>> history = historyJson
        .map((e) => jsonDecode(e) as Map<String, dynamic>)
        .toList();

    showModalBottomSheet(
      // ignore: use_build_context_synchronously
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(25))),
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        height: 400,
        child: Column(
          children: [
            const Text("Quiz 7 History", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF6C5CE7))),
            const Divider(),
            Expanded(
              child: history.isEmpty 
                ? const Center(child: Text("No scores recorded yet."))
                : ListView.builder(
                    itemCount: history.length,
                    itemBuilder: (context, index) {
                      final item = history.reversed.toList()[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(vertical: 5),
                        child: ListTile(
                          leading: const Icon(Icons.stars, color: Colors.amber),
                          title: Text("Score: ${item['score']} / ${item['total']}"),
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
  // --------------------------

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.5);
    _flutterTts.setPitch(1.0);
  }

  void _speakFeedback(bool isCorrect) {
    if (isCorrect) {
      _flutterTts.speak("Excellent! That is correct.");
    } else {
      _flutterTts.speak("Not quite. Keep trying!");
    }
  }

  void _answerQuestion(int index) {
    if (_isAnswered) return;
    setState(() {
      _selectedOptionIndex = index;
      _isAnswered = true;
      bool isCorrect = (index == _questions[_currentIndex]['correct']);
      
      if (isCorrect) {
        _score++;
      } else {
        _wrongAnswers++;
      }
      _speakFeedback(isCorrect);
    });
  }

  void _nextQuestion() {
    if (_currentIndex < _questions.length - 1) {
      setState(() {
        _currentIndex++;
        _selectedOptionIndex = null;
        _isAnswered = false;
      });
    } else {
      _saveResult(); // حفظ النتيجة عند الانتهاء
      _showResultDialog();
    }
  }

  void _speakFinalResult() {
    double percentage = (_score / _questions.length) * 100;
    String feedback = "";
    if (percentage == 100) {
      feedback = "Amazing! You are a punctuation master!";
    } else if (percentage >= 70) {
      feedback = "Well done! Great score.";
    } else {
      feedback = "Good effort! Practice makes perfect.";
    }
    
    _flutterTts.speak("Quiz finished. Your score is $_score out of ${_questions.length}. $feedback");
  }

  void _showResultDialog() {
    _speakFinalResult();
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text("Quiz Completed! 🎉", textAlign: TextAlign.center),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.stars, color: Colors.amber, size: 50),
            const SizedBox(height: 15),
            Text("Score: $_score / ${_questions.length}", 
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            Text("Wrong Answers: $_wrongAnswers", style: const TextStyle(color: Colors.red)),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                _currentIndex = 0;
                _score = 0;
                _wrongAnswers = 0;
                _isAnswered = false;
                _selectedOptionIndex = null;
              });
            },
            child: const Text("Restart Quiz"),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Close"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    var currentQ = _questions[_currentIndex];

    return Scaffold(
      backgroundColor: const Color(0xFFF0F4F8),
      appBar: AppBar(
        title: const Text("Punctuation Quiz", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF6C5CE7),
        foregroundColor: Colors.white,
        centerTitle: true,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.history_toggle_off),
            onPressed: _showHistory, // زر عرض السجل
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        child: Column(
          children: [
            _buildScoreBoard(),
            const SizedBox(height: 20),
            
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(25),
                  boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Question ${_currentIndex + 1}/20", 
                          style: const TextStyle(color: Color(0xFF6C5CE7), fontWeight: FontWeight.bold)),
                        IconButton(
                          icon: const Icon(Icons.volume_up, color: Color(0xFF6C5CE7)),
                          onPressed: () => _flutterTts.speak(currentQ['q']),
                        )
                      ],
                    ),
                    const Divider(),
                    const SizedBox(height: 10),
                    Text(currentQ['q'], 
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Color(0xFF2D3436))),
                    const SizedBox(height: 15),
                    
                    Expanded(
                      child: ListView(
                        padding: EdgeInsets.zero,
                        children: List.generate(currentQ['options'].length, (index) {
                          return _buildOption(index, currentQ);
                        }),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 20),
            
            SizedBox(
              height: 60,
              width: double.infinity,
              child: _isAnswered 
                ? ElevatedButton(
                    onPressed: _nextQuestion,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF6C5CE7),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                      elevation: 4,
                    ),
                    child: Text(
                      _currentIndex == _questions.length - 1 ? "SHOW RESULT" : "NEXT QUESTION →", 
                      style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w900),
                    ),
                  )
                : const SizedBox.shrink(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildScoreBoard() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFF6C5CE7).withOpacity(0.2)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _statItem("Correct", _score, Colors.green),
          _statItem("Wrong", _wrongAnswers, Colors.red),
          _statItem("Left", _questions.length - (_currentIndex + 1), Colors.blueGrey),
        ],
      ),
    );
  }

  Widget _statItem(String label, int value, Color color) {
    return Column(
      children: [
        Text(value.toString(), style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: color)),
        Text(label, style: const TextStyle(fontSize: 11, color: Colors.grey, fontWeight: FontWeight.w600)),
      ],
    );
  }

  Widget _buildOption(int index, Map<String, dynamic> currentQ) {
    Color cardColor = Colors.white;
    Color textColor = const Color(0xFF2D3436);
    IconData? icon;

    if (_isAnswered) {
      if (index == currentQ['correct']) {
        cardColor = Colors.green.shade50;
        textColor = Colors.green.shade700;
        icon = Icons.check_circle;
      } else if (index == _selectedOptionIndex) {
        cardColor = Colors.red.shade50;
        textColor = Colors.red.shade700;
        icon = Icons.cancel;
      }
    }

    return GestureDetector(
      onTap: () => _answerQuestion(index),
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: _isAnswered && index == currentQ['correct'] 
                ? Colors.green 
                : (_isAnswered && index == _selectedOptionIndex ? Colors.red : Colors.grey.shade200),
            width: 2,
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(currentQ['options'][index], 
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: textColor)),
            ),
            if (icon != null) Icon(icon, color: textColor, size: 22),
          ],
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