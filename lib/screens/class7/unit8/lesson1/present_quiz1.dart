import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:async';
import 'dart:convert'; // لتحويل قائمة الدرجات إلى JSON

class PresentQuiz1 extends StatefulWidget {
  const PresentQuiz1({super.key});

  @override
  State<PresentQuiz1> createState() => _PresentQuiz1State();
}

class _PresentQuiz1State extends State<PresentQuiz1> {
  final FlutterTts _flutterTts = FlutterTts();
  int _currentQuestionIndex = 0;
  int _correctAnswers = 0;
  int _wrongAnswers = 0;
  int? _selectedOptionIndex;
  bool _isAnswered = false;

  final List<Map<String, dynamic>> _questions = [
    {"q": "What is the past form (V2) of 'Play'?", "ops": ["Played", "Plays", "Playing", "Plaied"], "ans": 0},
    {"q": "Choose the correct V3 of 'Go':", "ops": ["Went", "Goes", "Gone", "Going"], "ans": 2},
    {"q": "Translate 'يشاهد' to English:", "ops": ["Listen", "Watch", "Wash", "Walk"], "ans": 1},
    {"q": "What is the V2 of the irregular verb 'See'?", "ops": ["Seed", "Seen", "Saw", "Saws"], "ans": 2},
    {"q": "The verb 'Visit' is a ..... verb.", "ops": ["Irregular", "Regular", "Auxiliary", "Modal"], "ans": 1},
    {"q": "V3 of 'Drink' is:", "ops": ["Drank", "Drunk", "Drinks", "Drinking"], "ans": 1},
    {"q": "Past form of 'Write' is:", "ops": ["Writed", "Writing", "Written", "Wrote"], "ans": 3},
    {"q": "Translate 'يأكل' to English:", "ops": ["Eat", "Drink", "Sleep", "Run"], "ans": 0},
    {"q": "V2 and V3 of 'Read' are spelled the same as V1?", "ops": ["True", "False"], "ans": 0},
    {"q": "Which one is an irregular verb?", "ops": ["Walk", "Help", "Buy", "Clean"], "ans": 2},
    {"q": "V3 of 'Speak' is:", "ops": ["Spoke", "Speaks", "Spoken", "Speaking"], "ans": 2},
    {"q": "What is the Arabic meaning of 'Travel'?", "ops": ["يغادر", "يسافر", "يعود", "يصل"], "ans": 1},
    {"q": "Past form of 'Have/Has' is:", "ops": ["Haved", "Has", "Had", "Having"], "ans": 2},
    {"q": "V3 of 'Do/Does' is:", "ops": ["Did", "Doing", "Done", "Does"], "ans": 2},
    {"q": "Which verb is regular?", "ops": ["Go", "Run", "Stop", "See"], "ans": 2},
    {"q": "V2 of 'Drive' is:", "ops": ["Drived", "Drove", "Driven", "Driving"], "ans": 1},
    {"q": "Translate 'ينظف' to English:", "ops": ["Clean", "Close", "Climb", "Cook"], "ans": 0},
    {"q": "What is the V3 of 'Eat'?", "ops": ["Ate", "Eaten", "Eating", "Eats"], "ans": 1},
    {"q": "V2 of 'Buy' is:", "ops": ["Bought", "Buyed", "Buying", "Brought"], "ans": 0},
    {"q": "The verb 'Walk' becomes 'Walked' in past?", "ops": ["Yes", "No"], "ans": 0},
  ];

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.5);
  }

  // إيقاف النطق عند الخروج من الصفحة
  @override
  void dispose() {
    _flutterTts.stop();
    super.dispose();
  }

  void _speak(String text) async {
    await _flutterTts.stop();
    await _flutterTts.speak(text);
  }

  // حفظ النتيجة في السجل التاريخي
  Future<void> _saveScoreToHistory() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> history = prefs.getStringList('quiz_history') ?? [];
    
    Map<String, dynamic> newResult = {
      "score": ((_correctAnswers / _questions.length) * 100).toStringAsFixed(0),
      "correct": _correctAnswers,
      "total": _questions.length,
      "date": DateTime.now().toString().substring(0, 16),
    };

    history.add(jsonEncode(newResult));
    await prefs.setStringList('quiz_history', history);
    
    // ignore: use_build_context_synchronously
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Score saved to history!"), backgroundColor: Colors.green),
    );
  }

  void _answerQuestion(int index) {
    if (_isAnswered) return;
    setState(() {
      _isAnswered = true;
      _selectedOptionIndex = index;
      if (index == _questions[_currentQuestionIndex]['ans']) {
        _correctAnswers++;
      } else {
        _wrongAnswers++;
      }
    });

    Timer(const Duration(milliseconds: 1500), () {
      if (_currentQuestionIndex < _questions.length - 1) {
        setState(() {
          _currentQuestionIndex++;
          _isAnswered = false;
          _selectedOptionIndex = null;
        });
      } else {
        _showResultDialog();
      }
    });
  }

  // عرض سجل الدرجات
  void _showHistory() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> historyRaw = prefs.getStringList('quiz_history') ?? [];
    List<Map<String, dynamic>> history = historyRaw.map((e) => jsonDecode(e) as Map<String, dynamic>).toList().reversed.toList();

    showModalBottomSheet(
      // ignore: use_build_context_synchronously
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(25))),
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text("Your Quiz History", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const Divider(),
            Expanded(
              child: history.isEmpty 
                ? const Center(child: Text("No records found yet."))
                : ListView.builder(
                    itemCount: history.length,
                    itemBuilder: (context, index) => ListTile(
                      leading: CircleAvatar(child: Text("${history[index]['score']}%")),
                      title: Text("Correct: ${history[index]['correct']}/${history[index]['total']}"),
                      subtitle: Text(history[index]['date']),
                    ),
                  ),
            ),
          ],
        ),
      ),
    );
  }

  void _showResultDialog() {
    bool isPerfect = _correctAnswers == _questions.length;
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Center(child: Text(isPerfect ? "🏆 Excellent!" : "Quiz Finished")),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (isPerfect) const Icon(Icons.emoji_events, color: Colors.amber, size: 80),
            Text("Correct: $_correctAnswers", style: const TextStyle(color: Colors.green, fontSize: 18)),
            Text("Wrong: $_wrongAnswers", style: const TextStyle(color: Colors.red, fontSize: 18)),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              icon: const Icon(Icons.save),
              label: const Text("Save Score Permanently"),
              onPressed: () {
                _saveScoreToHistory();
                Navigator.of(context).pop();
              },
            )
          ],
        ),
        actions: [
          TextButton(onPressed: () { Navigator.pop(context); _resetQuiz(); }, child: const Text("Retry")),
          TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text("Exit")),
        ],
      ),
    );
  }

  void _resetQuiz() {
    setState(() {
      _currentQuestionIndex = 0;
      _correctAnswers = 0;
      _wrongAnswers = 0;
      _isAnswered = false;
      _selectedOptionIndex = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    var currentQ = _questions[_currentQuestionIndex];

    return Scaffold(
      backgroundColor: const Color(0xFFF1F5F9),
      appBar: AppBar(
        title: const Text("Verb Quiz"),
        actions: [
          IconButton(icon: const Icon(Icons.history), onPressed: _showHistory),
        ],
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            // شريط الإحصائيات
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15)),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _statItem("Q", "${_currentQuestionIndex + 1}/${_questions.length}", Colors.blue),
                  _statItem("Correct", "$_correctAnswers", Colors.green),
                  _statItem("Wrong", "$_wrongAnswers", Colors.red),
                ],
              ),
            ),
            const SizedBox(height: 30),
            // السؤال مع ميزة النطق عند النقر
            GestureDetector(
              onTap: () => _speak(currentQ['q']),
              child: Container(
                padding: const EdgeInsets.all(25),
                width: double.infinity,
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15)),
                child: Text(currentQ['q'], textAlign: TextAlign.center, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              ),
            ),
            const SizedBox(height: 25),
            // الخيارات
            Expanded(
              child: ListView.builder(
                itemCount: currentQ['ops'].length,
                itemBuilder: (context, index) {
                  Color btnColor = Colors.white;
                  if (_isAnswered) {
                    if (index == currentQ['ans']) btnColor = Colors.green.shade200;
                    if (_selectedOptionIndex == index && index != currentQ['ans']) btnColor = Colors.red.shade200;
                  }
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 15),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(backgroundColor: btnColor, padding: const EdgeInsets.all(18)),
                      onPressed: () {
                        _speak(currentQ['ops'][index]);
                        _answerQuestion(index);
                      },
                      child: Text(currentQ['ops'][index], style: const TextStyle(fontSize: 17, color: Colors.black)),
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

  Widget _statItem(String label, String value, Color color) {
    return Column(children: [Text(label), Text(value, style: TextStyle(fontWeight: FontWeight.bold, color: color))]);
  }
}