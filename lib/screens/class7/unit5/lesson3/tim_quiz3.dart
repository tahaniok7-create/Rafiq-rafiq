import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:shared_preferences/shared_preferences.dart'; // مكتبة التخزين
import 'dart:convert'; // للتعامل مع البيانات
import 'package:intl/intl.dart'; // لتنسيق الوقت والتاريخ

class TimeQuiz3 extends StatefulWidget {
  const TimeQuiz3({super.key});

  @override
  State<TimeQuiz3> createState() => _TimeQuiz3State();
}

class _TimeQuiz3State extends State<TimeQuiz3> {
  final FlutterTts _flutterTts = FlutterTts();
  int _currentQuestionIndex = 0;
  int _correctAnswers = 0;
  int _wrongAnswers = 0;
  bool _isAnswered = false;
  int? _selectedOptionIndex;

  // قائمة الأسئلة
  final List<Map<String, dynamic>> _questions = [
    {"q": "I go to school ..... 7 o'clock.", "options": ["in", "on", "at", "by"], "correct": 2},
    {"q": "My birthday is ..... June.", "options": ["at", "in", "on", "under"], "correct": 1},
    {"q": "We have English ..... Monday.", "options": ["on", "in", "at", "with"], "correct": 0},
    {"q": "I sleep ..... night.", "options": ["in", "on", "at", "to"], "correct": 2},
    {"q": "The lesson starts ..... 8:30.", "options": ["in", "on", "at", "for"], "correct": 2},
    {"q": "It's 7:15. It is ..... past seven.", "options": ["half", "quarter", "ten", "five"], "correct": 1},
    {"q": "It's 7:30. It is ..... past seven.", "options": ["half", "quarter", "clock", "to"], "correct": 0},
    {"q": "It's 7:45. It is quarter ..... eight.", "options": ["past", "on", "to", "at"], "correct": 2},
    {"q": "What's the time? (09:00)", "options": ["Nine past", "Nine o'clock", "Half nine", "Quarter nine"], "correct": 1},
    {"q": "Plural of 'car' is ......", "options": ["cares", "cars", "car", "carss"], "correct": 1},
    {"q": "Plural of 'bus' is ......", "options": ["watches", "watchs", "watchies", "watch"], "correct": 0},
    {"q": "Plural of 'man' is ......", "options": ["mans", "men", "mens", "manes"], "correct": 1},
    {"q": "Plural of 'woman' is ......", "options": ["womans", "womens", "women", "womanes"], "correct": 2},
    {"q": "Plural of 'fish' is ......", "options": ["fishes", "fishs", "fish", "fishies"], "correct": 2},
    {"q": "We visit our grandma ..... the weekend.", "options": ["in", "at", "to", "under"], "correct": 1},
    {"q": "It's 12:00. It's twelve ......", "options": ["half", "quarter", "o'clock", "past"], "correct": 2},
    {"q": "..... is after Sunday.", "options": ["Monday", "Tuesday", "Friday", "Saturday"], "correct": 0},
    {"q": "..... is before Thursday.", "options": ["Friday", "Wednesday", "Sunday", "Monday"], "correct": 1},
  ];

  // --- دالة حفظ الدرجة ---
  Future<void> _saveScoreToHistory() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> history = prefs.getStringList('TimeQuiz3_History') ?? [];
    
    Map<String, dynamic> result = {
      'score': _correctAnswers,
      'total': _questions.length,
      'date': DateFormat('yyyy/MM/dd - hh:mm a').format(DateTime.now()),
    };
    
    history.add(jsonEncode(result));
    await prefs.setStringList('TimeQuiz3_History', history);
  }

  // --- دالة عرض السجل في قائمة منسدلة ---
  void _showHistory() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> historyJson = prefs.getStringList('TimeQuiz3_History') ?? [];
    List<Map<String, dynamic>> history = historyJson.map((e) => jsonDecode(e) as Map<String, dynamic>).toList();

    showModalBottomSheet(
      // ignore: use_build_context_synchronously
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text("Score History - سجل الدرجات", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const Divider(),
            Expanded(
              child: history.isEmpty 
                ? const Center(child: Text("No records yet"))
                : ListView.builder(
                    itemCount: history.length,
                    itemBuilder: (context, index) {
                      final item = history.reversed.toList()[index];
                      return ListTile(
                        leading: const Icon(Icons.emoji_events, color: Colors.amber),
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

  Future<void> _speak(String text) async {
    await _flutterTts.setLanguage("en-US");
    await _flutterTts.speak(text);
  }

  void _checkAnswer(int index) {
    if (_isAnswered) return;
    setState(() {
      _isAnswered = true;
      _selectedOptionIndex = index;
      if (index == _questions[_currentQuestionIndex]['correct']) {
        _correctAnswers++;
        // ignore: prefer_interpolation_to_compose_strings
        _speak("Correct! " + _questions[_currentQuestionIndex]['options'][index]);
      } else {
        _wrongAnswers++;
        _speak("Wrong answer");
      }
    });
  }

  void _nextQuestion() {
    setState(() {
      if (_currentQuestionIndex < _questions.length - 1) {
        _currentQuestionIndex++;
        _isAnswered = false;
        _selectedOptionIndex = null;
      } else {
        _saveScoreToHistory(); // حفظ النتيجة عند الاكتمال
        _showResultDialog();
      }
    });
  }

  void _showResultDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text("Quiz Completed! 🏆", textAlign: TextAlign.center),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text("Correct: $_correctAnswers ✅", style: const TextStyle(color: Colors.green, fontSize: 18)),
            Text("Wrong: $_wrongAnswers ❌", style: const TextStyle(color: Colors.red, fontSize: 18)),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                _currentQuestionIndex = 0;
                _correctAnswers = 0;
                _wrongAnswers = 0;
                _isAnswered = false;
              });
            },
            child: const Text("Restart Quiz"),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Finish"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    var currentQ = _questions[_currentQuestionIndex];
    return Scaffold(
      backgroundColor: const Color(0xFFF3F6F9),
      appBar: AppBar(
        title: const Text("Unit 5: Knowledge Quiz"),
        backgroundColor: Colors.redAccent,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: _showHistory, // الزر الجديد لعرض السجل
            tooltip: "History",
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildScoreBox("Correct", _correctAnswers, Colors.green),
                _buildScoreBox("Wrong", _wrongAnswers, Colors.red),
                _buildScoreBox("Question", "${_currentQuestionIndex + 1}/${_questions.length}", Colors.blue),
              ],
            ),
            const SizedBox(height: 30),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
              ),
              child: Column(
                children: [
                  InkWell(
                    onTap: () => _speak(currentQ['q']),
                    child: Text(
                      currentQ['q'],
                      style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(height: 20),
                  ...List.generate(4, (index) => _buildOption(index, currentQ['options'][index], currentQ['correct'])),
                ],
              ),
            ),
            const Spacer(),
            if (_isAnswered)
              ElevatedButton(
                onPressed: _nextQuestion,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.redAccent,
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                ),
                child: Text(_currentQuestionIndex < _questions.length - 1 ? "Next Question" : "Show Results"),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildScoreBox(String label, dynamic value, Color color) {
    return Column(
      children: [
        Text(label, style: TextStyle(color: color, fontWeight: FontWeight.bold)),
        Text("$value", style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildOption(int index, String text, int correctIndex) {
    Color? bgColor = Colors.white;
    Color? textColor = Colors.black87;
    IconData? icon;

    if (_isAnswered) {
      if (index == correctIndex) {
        bgColor = Colors.green[100];
        textColor = Colors.green[900];
        icon = Icons.check_circle;
      } else if (_selectedOptionIndex == index) {
        bgColor = Colors.red[100];
        textColor = Colors.red[900];
        icon = Icons.cancel;
      }
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: InkWell(
        onTap: () => _checkAnswer(index),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: _isAnswered && index == correctIndex ? Colors.green : Colors.grey.shade300),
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
}