import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'package:intl/intl.dart';

class ThinksQuiz4 extends StatefulWidget {
  const ThinksQuiz4({super.key});

  @override
  State<ThinksQuiz4> createState() => _ThinksQuiz4State();
}

class _ThinksQuiz4State extends State<ThinksQuiz4> {
  final FlutterTts _flutterTts = FlutterTts();
  int _currentQuestionIndex = 0;
  int _correctAnswers = 0;
  int _wrongAnswers = 0;
  bool _isAnswered = false;
  int? _selectedAnswerIndex;
  List<Map<String, dynamic>> _questions = [];

  @override
  void initState() {
    super.initState();
    _setupQuiz();
    _initTts();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setPitch(1.0);
    _flutterTts.setSpeechRate(0.5);
  }

  void _setupQuiz() {
    // قائمة البيانات الخام (مستخلصة من درس المفردات السابق)
    final List<Map<String, String>> allVocab = [
      {"en": "Water", "ar": "ماء", "emoji": "💧"},
      {"en": "Milk", "ar": "حليب", "emoji": "🥛"},
      {"en": "Coffee", "ar": "قهوة", "emoji": "☕"},
      {"en": "Tea", "ar": "شاي", "emoji": "🍵"},
      {"en": "Juice", "ar": "عصير", "emoji": "🧃"},
      {"en": "Chicken", "ar": "دجاج", "emoji": "🍗"},
      {"en": "Beef", "ar": "لحم بقر", "emoji": "🥩"},
      {"en": "Fish", "ar": "سمك", "emoji": "🐟"},
      {"en": "Lamb", "ar": "لحم ضأن", "emoji": "🐑"},
      {"en": "Shrimp", "ar": "جمبري", "emoji": "🍤"},
      {"en": "Bread", "ar": "خبز", "emoji": "🍞"},
      {"en": "Cheese", "ar": "جبن", "emoji": "🧀"},
      {"en": "Rice", "ar": "أرز", "emoji": "🍚"},
      {"en": "Eggs", "ar": "بيض", "emoji": "🥚"},
      {"en": "Apples", "ar": "تفاح", "emoji": "🍎"},
      {"en": "Dates", "ar": "بلح", "emoji": "🌴"},
      {"en": "Bananas", "ar": "موز", "emoji": "🍌"},
      {"en": "Honey", "ar": "عسل", "emoji": "🍯"},
      {"en": "Butter", "ar": "زبدة", "emoji": "🧈"},
      {"en": "Steak", "ar": "شريحة لحم", "emoji": "🍖"},
    ];

    allVocab.shuffle();
    _questions = allVocab.take(20).map((item) {
      List<String> options = [item['ar']!];
      List<String> otherOptions = allVocab
          .where((e) => e['ar'] != item['ar'])
          .map((e) => e['ar']!)
          .toList();
      otherOptions.shuffle();
      options.addAll(otherOptions.take(3));
      options.shuffle();

      return {
        "question": item['en'],
        "emoji": item['emoji'],
        "correctAnswer": item['ar'],
        "options": options,
      };
    }).toList();
    
    // نطق أول سؤال عند البدء
    Future.delayed(const Duration(milliseconds: 500), () => _speak(_questions[0]['question']));
  }

  Future<void> _speak(String text) async {
    await _flutterTts.speak(text);
  }

  void _checkAnswer(int index) {
    if (_isAnswered) return;
    setState(() {
      _isAnswered = true;
      _selectedAnswerIndex = index;
      if (_questions[_currentQuestionIndex]['options'][index] ==
          _questions[_currentQuestionIndex]['correctAnswer']) {
        _correctAnswers++;
      } else {
        _wrongAnswers++;
      }
    });
  }

  void _nextQuestion() {
    if (_currentQuestionIndex < _questions.length - 1) {
      setState(() {
        _currentQuestionIndex++;
        _isAnswered = false;
        _selectedAnswerIndex = null;
      });
      _speak(_questions[_currentQuestionIndex]['question']);
    } else {
      _saveScore();
      _showResultDialog();
    }
  }

  // --- نظام تخزين الدرجات ---
  Future<void> _saveScore() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> history = prefs.getStringList('quiz_history_u4') ?? [];
    
    Map<String, dynamic> scoreData = {
      "date": DateFormat('yyyy-MM-dd kk:mm').format(DateTime.now()),
      "score": _correctAnswers,
      "total": _questions.length,
      "percent": (_correctAnswers / _questions.length * 100).toInt(),
    };
    
    history.insert(0, jsonEncode(scoreData));
    await prefs.setStringList('quiz_history_u4', history);
  }

  void _showHistory() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> history = prefs.getStringList('quiz_history_u4') ?? [];
    
    showModalBottomSheet(
      // ignore: use_build_context_synchronously
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(25))),
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text("Score History سجل الدرجات", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const Divider(),
            Expanded(
              child: history.isEmpty 
                ? const Center(child: Text("No records yet"))
                : ListView.builder(
                    itemCount: history.length,
                    itemBuilder: (context, index) {
                      Map<String, dynamic> data = jsonDecode(history[index]);
                      return ListTile(
                        leading: CircleAvatar(backgroundColor: Colors.blue, child: Text("${data['percent']}%", style: const TextStyle(fontSize: 10, color: Colors.white))),
                        title: Text("Score: ${data['score']}/${data['total']}"),
                        subtitle: Text(data['date']),
                        trailing: Icon(Icons.trending_up, color: data['percent'] > 50 ? Colors.green : Colors.red),
                      );
                    },
                  ),
            ),
          ],
        ),
      ),
    );
  }

  void _showResultDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Center(child: Text("Quiz Completed! 🎉")),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text("Correct: $_correctAnswers", style: const TextStyle(color: Colors.green, fontSize: 18)),
            Text("Wrong: $_wrongAnswers", style: const TextStyle(color: Colors.red, fontSize: 18)),
            const SizedBox(height: 20),
            Text("Your Level: ${(_correctAnswers / 20 * 100).toInt()}%", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 22)),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Show History")),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                _currentQuestionIndex = 0;
                _correctAnswers = 0;
                _wrongAnswers = 0;
                _isAnswered = false;
                _setupQuiz();
              });
            },
            child: const Text("Retry"),
          ),
          ElevatedButton(onPressed: () => Navigator.pop(context), child: const Text("Exit")),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    var currentQ = _questions[_currentQuestionIndex];

    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FC),
      appBar: AppBar(
        title: const Text("Knowledge Quiz 4"),
        backgroundColor: Colors.redAccent,
        actions: [
          IconButton(onPressed: _showHistory, icon: const Icon(Icons.history_edu_rounded))
        ],
      ),
      body: Column(
        children: [
          // لوحة المعلومات
          _buildScoreBoard(),
          
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  // بطاقة السؤال
                  GestureDetector(
                    onTap: () => _speak(currentQ['question']),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(30),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(30),
                        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 15)],
                      ),
                      child: Column(
                        children: [
                          Text(currentQ['emoji'], style: const TextStyle(fontSize: 60)),
                          const SizedBox(height: 10),
                          Text(
                            currentQ['question'],
                            style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, letterSpacing: 1.2),
                          ),
                          const Text("Click to listen 🔊", style: TextStyle(color: Colors.grey, fontSize: 12)),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
                  
                  // الخيارات
                  ...List.generate(4, (index) => _buildOptionBtn(index, currentQ)),
                ],
              ),
            ),
          ),
          
          // زر التالي
          if (_isAnswered)
            Padding(
              padding: const EdgeInsets.all(20),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                  minimumSize: const Size(double.infinity, 60),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                ),
                onPressed: _nextQuestion,
                child: Text(
                  _currentQuestionIndex == 19 ? "Show Results" : "Next Question ➔",
                  style: const TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildScoreBoard() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 25),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _scoreItem("Correct", _correctAnswers, Colors.green),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: Colors.grey.shade100, shape: BoxShape.circle),
            child: Text("${_currentQuestionIndex + 1}/20", style: const TextStyle(fontWeight: FontWeight.bold)),
          ),
          _scoreItem("Wrong", _wrongAnswers, Colors.red),
        ],
      ),
    );
  }

  Widget _scoreItem(String label, int value, Color color) {
    return Column(
      children: [
        Text(label, style: TextStyle(color: color, fontWeight: FontWeight.bold)),
        Text("$value", style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900)),
      ],
    );
  }

  Widget _buildOptionBtn(int index, Map<String, dynamic> currentQ) {
    String optionText = currentQ['options'][index];
    bool isCorrect = optionText == currentQ['correctAnswer'];
    
    Color btnColor = Colors.white;
    if (_isAnswered) {
      if (isCorrect) btnColor = Colors.green.shade100;
      if (_selectedAnswerIndex == index && !isCorrect) btnColor = Colors.red.shade100;
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: InkWell(
        onTap: () => _checkAnswer(index),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 400),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
          decoration: BoxDecoration(
            color: btnColor,
            borderRadius: BorderRadius.circular(15),
            border: Border.all(
              color: _isAnswered 
                ? (isCorrect ? Colors.green : (_selectedAnswerIndex == index ? Colors.red : Colors.grey.shade300))
                : Colors.grey.shade300,
              width: 2,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(optionText, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
              if (_isAnswered && isCorrect) const Icon(Icons.check_circle, color: Colors.green),
              if (_isAnswered && _selectedAnswerIndex == index && !isCorrect) const Icon(Icons.cancel, color: Colors.red),
            ],
          ),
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