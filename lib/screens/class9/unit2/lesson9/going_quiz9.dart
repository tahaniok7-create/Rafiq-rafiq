import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class GoingQuiz9 extends StatefulWidget {
  const GoingQuiz9({super.key});

  @override
  State<GoingQuiz9> createState() => _GoingQuiz9State();
}

class _GoingQuiz9State extends State<GoingQuiz9> {
  final FlutterTts _flutterTts = FlutterTts();
  
  int _currentQuestionIndex = 0;
  int _correctAnswers = 0;
  int _wrongAnswers = 0;
  bool _isAnswered = false;
  int? _selectedAnswerIndex;
  List<int> _scoreHistory = [];

  // قائمة 20 سؤالاً من درس حسان وليلى والتعريفات
  final List<Map<String, dynamic>> _questions = [
    {"q": "What is Hassan interested in?", "options": ["History", "Yemen's past", "Cooking", "Sports"], "correct": 1},
    {"q": "A person who studies animals is called a...", "options": ["Doctor", "Teacher", "Zoologist", "Farmer"], "correct": 2},
    {"q": "What is Laila going to be?", "options": ["A nurse", "A zoologist", "A pilot", "A teacher"], "correct": 0},
    {"q": "Hassan wants to find out about the...", "options": ["Ancient Ibex", "New cars", "Modern music", "Future"], "correct": 0},
    {"q": "What does 'Pastimes' mean?", "options": ["Working hours", "Hobbies", "Sleeping", "Eating"], "correct": 1},
    {"q": "Laila likes helping...", "options": ["Animals", "Sick people", "Plants", "Old cars"], "correct": 1},
    {"q": "Physics and Chemistry are...", "options": ["Hobbies", "Foods", "School subjects", "Sports"], "correct": 2},
    {"q": "The ground you grow things in is...", "options": ["Tools", "Water", "Soil", "Seeds"], "correct": 2},
    {"q": "Natural fertilizer is called...", "options": ["Pesticide", "Compost", "Tools", "Soil"], "correct": 1},
    {"q": "Things that kill pests are...", "options": ["Fertilizers", "Seeds", "Pesticides", "Compost"], "correct": 2},
    {"q": "Tools are things you need to...", "options": ["Sleep", "Do a job", "Eat lunch", "Play games"], "correct": 1},
    {"q": "Food for plants is called...", "options": ["Fertilizer", "Water", "Soil", "Pastimes"], "correct": 0},
    {"q": "What is the opposite of 'Natural'?", "options": ["Good", "Artificial", "Old", "Beautiful"], "correct": 1},
    {"q": "A person in a hospital is a...", "options": ["Student", "Patient", "Teacher", "Zoologist"], "correct": 1},
    {"q": "Seeds are things that plants...", "options": ["Eat", "Grow from", "Play with", "Kill"], "correct": 1},
    {"q": "Hassan is interested in...", "options": ["Archaeology", "Math", "Singing", "Space"], "correct": 0},
    {"q": "Laila is good at...", "options": ["Singing", "Science", "Cooking", "Driving"], "correct": 1},
    {"q": "The Ibex is a type of...", "options": ["Bird", "Mountain goat", "Fish", "Plant"], "correct": 1},
    {"q": "Does Laila want to work in a hospital?", "options": ["No", "Yes", "Maybe", "She doesn't know"], "correct": 1},
    {"q": "Hassan and Laila are talking about their...", "options": ["Past", "Food", "Future jobs", "House"], "correct": 2},
  ];

  @override
  void initState() {
    super.initState();
    _loadScores();
    _initTts();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.4);
    // تم إزالة النطق التلقائي من هنا ليكون عند النقر فقط كما طلبت
  }

  Future<void> _speakQuestion() async {
    await _flutterTts.stop();
    await _flutterTts.speak(_questions[_currentQuestionIndex]['q']);
  }

  Future<void> _saveScore(int score) async {
    final prefs = await SharedPreferences.getInstance();
    _scoreHistory.add(score);
    await prefs.setString('quiz_scores', jsonEncode(_scoreHistory));
  }

  Future<void> _loadScores() async {
    final prefs = await SharedPreferences.getInstance();
    String? storedScores = prefs.getString('quiz_scores');
    if (storedScores != null) {
      setState(() {
        _scoreHistory = List<int>.from(jsonDecode(storedScores));
      });
    }
  }

  void _handleAnswer(int index) {
    if (_isAnswered) return;
    setState(() {
      _isAnswered = true;
      _selectedAnswerIndex = index;
      if (index == _questions[_currentQuestionIndex]['correct']) {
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
      // تم إزالة النطق التلقائي عند الانتقال للسؤال التالي ليكون عند النقر فقط
    } else {
      _showResultDialog();
    }
  }

  void _showResultDialog() {
    _saveScore(_correctAnswers);
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text("تم إكمال الاختبار! 🎉", textAlign: TextAlign.center),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text("الإجابات الصحيحة: $_correctAnswers", style: const TextStyle(color: Colors.green, fontSize: 18, fontWeight: FontWeight.bold)),
            Text("الإجابات الخاطئة: $_wrongAnswers", style: const TextStyle(color: Colors.red, fontSize: 18)),
          ],
        ),
        actions: [
          TextButton(onPressed: () { Navigator.pop(context); _resetQuiz(); }, child: const Text("إعادة الاختبار")),
          ElevatedButton(onPressed: () => Navigator.pop(context), child: const Text("إغلاق")),
        ],
      ),
    );
  }

  void _resetQuiz() {
    setState(() {
      _currentQuestionIndex = 0; _correctAnswers = 0; _wrongAnswers = 0;
      _isAnswered = false; _selectedAnswerIndex = null;
    });
  }

  void _showHistory() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(25))),
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text("سجل الدرجات (مستوى التقدم)", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const Divider(),
            Expanded(
              child: _scoreHistory.isEmpty 
                ? const Center(child: Text("لا توجد درجات مسجلة بعد."))
                : ListView.builder(
                    itemCount: _scoreHistory.length,
                    itemBuilder: (context, index) => ListTile(
                      leading: const Icon(Icons.stars, color: Colors.amber),
                      title: Text("المحاولة رقم ${index + 1}"),
                      trailing: Text("${_scoreHistory[index]}/20", style: const TextStyle(fontWeight: FontWeight.bold)),
                    ),
                  ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    var currentQ = _questions[_currentQuestionIndex];

    return Scaffold(
      backgroundColor: const Color(0xFFF4F7F6),
      appBar: AppBar(
        title: const Text("Going Quiz: Unit 2", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.teal[800],
        centerTitle: true,
        actions: [
          IconButton(onPressed: _showHistory, icon: const Icon(Icons.analytics, color: Colors.white)),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // عداد الإجابات
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildStatCard("Correct", _correctAnswers, Colors.green),
                _buildStatCard("Question", "${_currentQuestionIndex + 1}/20", Colors.blue),
                _buildStatCard("Wrong", _wrongAnswers, Colors.red),
              ],
            ),
            const SizedBox(height: 20),
            
            // بطاقة السؤال
            GestureDetector(
              onTap: _speakQuestion, // النطق يتم هنا عند النقر
              child: Card(
                elevation: 4,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                child: Container(
                  padding: const EdgeInsets.all(25),
                  width: double.infinity,
                  child: Column(
                    children: [
                      const Icon(Icons.volume_up, color: Colors.teal, size: 30),
                      const SizedBox(height: 10),
                      Text(currentQ['q'], textAlign: TextAlign.center, 
                        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // قائمة الاختيارات
            Expanded(
              child: ListView.builder(
                itemCount: 4,
                itemBuilder: (context, index) => _buildOption(index, currentQ['options'][index], currentQ['correct']),
              ),
            ),

            // زر الانتقال
            if (_isAnswered)
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: _nextQuestion,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal[700],
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  ),
                  child: const Text("Next Question →", style: TextStyle(fontSize: 18, color: Colors.white)),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(String title, dynamic value, Color color) {
    return Column(
      children: [
        Text(title, style: TextStyle(fontWeight: FontWeight.bold, color: color)),
        const SizedBox(height: 5),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(10), border: Border.all(color: color)),
          child: Text(value.toString(), style: TextStyle(fontWeight: FontWeight.bold, color: color)),
        ),
      ],
    );
  }

  Widget _buildOption(int index, String text, int correctIndex) {
    Color borderColor = Colors.grey[300]!;
    Color bgColor = Colors.white;

    if (_isAnswered) {
      if (index == correctIndex) {
        borderColor = Colors.green;
        bgColor = Colors.green[50]!;
      } else if (index == _selectedAnswerIndex) {
        borderColor = Colors.red;
        bgColor = Colors.red[50]!;
      }
    }

    return GestureDetector(
      onTap: () => _handleAnswer(index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: borderColor, width: 2),
        ),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: _isAnswered && index == correctIndex ? Colors.green : Colors.teal[700],
              child: Text("${index + 1}", style: const TextStyle(color: Colors.white)),
            ),
            const SizedBox(width: 15),
            Expanded(child: Text(text, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500))),
            if (_isAnswered && index == correctIndex) const Icon(Icons.check_circle, color: Colors.green),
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