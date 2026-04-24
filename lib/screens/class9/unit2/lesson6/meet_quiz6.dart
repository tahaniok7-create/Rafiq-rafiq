import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MeetQuiz6 extends StatefulWidget {
  const MeetQuiz6({super.key});

  @override
  State<MeetQuiz6> createState() => _MeetQuiz6State();
}

class _MeetQuiz6State extends State<MeetQuiz6> {
  final FlutterTts flutterTts = FlutterTts();
  int _currentQuestionIndex = 0;
  int _correctAnswers = 0;
  int _wrongAnswers = 0;
  bool _isAnswered = false;
  int? _selectedAnswerIndex;
  List<String> _scoreHistory = [];

  final List<Map<String, dynamic>> _questions = [
    {"q": "What is the meaning of 'Bus station'?", "options": ["محطة قطار", "محطة حافلات", "مطار", "مكتبة"], "correct": 1},
    {"q": "How do we say 'التاسعة والنصف' in English?", "options": ["Quarter past nine", "Nine o'clock", "Half past nine", "Ten past nine"], "correct": 2},
    {"q": "Translate: 'Quarter to ten'", "options": ["العاشرة والربع", "العاشرة تماماً", "العاشرة إلا ربع", "التاسعة إلا ربع"], "correct": 2},
    {"q": "A 'Football match' means...", "options": ["مباراة كرة قدم", "نادي رياضي", "كرة سلة", "ملعب"], "correct": 0},
    {"q": "When you go to the 'Farm', you see...", "options": ["Cars", "Animals & Trees", "Ships", "Computers"], "correct": 1},
    {"q": "Translate: 'Take photographs'", "options": ["يرسم صور", "يلتقط صوراً", "يشتري كاميرا", "يشاهد فيديو"], "correct": 1},
    {"q": "If it is 'Ten to twelve', what time is it?", "options": ["12:10", "11:50", "10:12", "12:50"], "correct": 1},
    {"q": "A 'Picnic' is a...", "options": ["امتحان", "نزهة", "درس", "عمل"], "correct": 1},
    {"q": "Translate: 'Driving lesson'", "options": ["درس طبخ", "درس قيادة", "درس قراءة", "درس سباحة"], "correct": 1},
    {"q": "'Go shopping' means buying things from...", "options": ["School", "Hospital", "Shops", "Farm"], "correct": 2},
    {"q": "What is the Arabic for 'Meet'?", "options": ["يأكل", "يلتقي", "ينام", "يذهب"], "correct": 1},
    {"q": "'Half past ten' is...", "options": ["10:15", "10:30", "11:30", "9:30"], "correct": 1},
    {"q": "If you have an 'Exam', you must...", "options": ["Play", "Sleep", "Study", "Run"], "correct": 2},
    {"q": "'Ten minutes past ten' is written as...", "options": ["10:10", "10:20", "9:50", "10:50"], "correct": 0},
    {"q": "Where do you play in the 'Garden'?", "options": ["In the house", "Outside in the grass", "In the street", "In the car"], "correct": 1},
    {"q": "Translate: 'Leave'", "options": ["يصل", "يغادر", "يبقى", "ينتظر"], "correct": 1},
    {"q": "Translate: 'Nothing'", "options": ["كل شيء", "لا شيء", "بعض الأشياء", "مهم"], "correct": 1},
    {"q": "Learning English 'Takes time' means...", "options": ["سريع", "يستغرق وقتاً", "سهل جداً", "ممل"], "correct": 1},
    {"q": "Quarter past nine is...", "options": ["9:15", "9:30", "9:45", "10:15"], "correct": 0},
    {"q": "The opposite of 'Leave' is...", "options": ["Go", "Arrive", "Run", "Walk"], "correct": 1},
  ];

  @override
  void initState() {
    super.initState();
    _loadScores();
    flutterTts.setLanguage("en-US");
  }

  // تحميل الدرجات المخزنة
  Future<void> _loadScores() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _scoreHistory = prefs.getStringList('quiz_scores') ?? [];
    });
  }

  // حفظ الدرجة الجديدة
  Future<void> _saveScore() async {
    final prefs = await SharedPreferences.getInstance();
    String scoreEntry = "Date: ${DateTime.now().day}/${DateTime.now().month} - Score: $_correctAnswers/20";
    _scoreHistory.insert(0, scoreEntry);
    await prefs.setStringList('quiz_scores', _scoreHistory);
  }

  void _answerQuestion(int index) {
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
        title: const Text("Quiz Finished! 🏁", textAlign: TextAlign.center),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text("Correct: $_correctAnswers", style: const TextStyle(color: Colors.green, fontSize: 18)),
            Text("Wrong: $_wrongAnswers", style: const TextStyle(color: Colors.red, fontSize: 18)),
          ],
        ),
        actions: [
          TextButton(onPressed: () { Navigator.pop(context); _resetQuiz(); }, child: const Text("Restart")),
          ElevatedButton(onPressed: () { Navigator.pop(context); Navigator.pop(context); }, child: const Text("Exit")),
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
      _selectedAnswerIndex = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    var currentQ = _questions[_currentQuestionIndex];

    return Scaffold(
      backgroundColor: const Color(0xFFF0F4F8),
      appBar: AppBar(
        title: const Text("Lesson 6 Quiz", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: const Color(0xFFFF5722),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.history, color: Colors.white),
            onPressed: _showScoreHistory,
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            // عداد النقاط
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _statusBox("Correct", _correctAnswers, Colors.green),
                _statusBox("Question", "${_currentQuestionIndex + 1}/20", Colors.orange),
                _statusBox("Wrong", _wrongAnswers, Colors.red),
              ],
            ),
            const SizedBox(height: 30),
            // السؤال
            GestureDetector(
              onTap: () => flutterTts.speak(currentQ['q']),
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 10)]),
                child: Column(
                  children: [
                    const Icon(Icons.volume_up, color: Colors.orange),
                    const SizedBox(height: 10),
                    Text(currentQ['q'], textAlign: TextAlign.center, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 30),
            // الخيارات
            Expanded(
              child: ListView.builder(
                itemCount: 4,
                itemBuilder: (context, index) {
                  return _buildOption(index, currentQ);
                },
              ),
            ),
            // زر التالي
            if (_isAnswered)
              ElevatedButton.icon(
                onPressed: _nextQuestion,
                icon: const Icon(Icons.arrow_forward),
                label: Text(_currentQuestionIndex == 19 ? "Show Results" : "Next Question"),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.orange, foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15)),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildOption(int index, Map<String, dynamic> currentQ) {
    Color color = Colors.white;
    if (_isAnswered) {
      if (index == currentQ['correct']) {
        color = Colors.green.shade100;
      // ignore: curly_braces_in_flow_control_structures
      } else if (index == _selectedAnswerIndex) color = Colors.red.shade100;
    }

    return GestureDetector(
      onTap: () => _answerQuestion(index),
      child: Container(
        margin: const EdgeInsets.only(bottom: 15),
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: _isAnswered && index == currentQ['correct'] ? Colors.green : (_isAnswered && index == _selectedAnswerIndex ? Colors.red : Colors.grey.shade300),
            width: 2,
          ),
        ),
        child: Row(
          children: [
            Text("${index + 1}. ", style: const TextStyle(fontWeight: FontWeight.bold)),
            Expanded(child: Text(currentQ['options'][index], style: const TextStyle(fontSize: 16))),
            if (_isAnswered && index == currentQ['correct']) const Icon(Icons.check_circle, color: Colors.green),
            if (_isAnswered && index == _selectedAnswerIndex && index != currentQ['correct']) const Icon(Icons.cancel, color: Colors.red),
          ],
        ),
      ),
    );
  }

  Widget _statusBox(String label, dynamic value, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(10), border: Border.all(color: color)),
      child: Column(
        children: [
          Text(label, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 12)),
          Text(value.toString(), style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 16)),
        ],
      ),
    );
  }

  void _showScoreHistory() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(25))),
      builder: (context) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text("Your Progress History 📈", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const Divider(),
            Expanded(
              child: _scoreHistory.isEmpty 
                ? const Center(child: Text("No scores yet. Complete a quiz!"))
                : ListView.builder(
                    itemCount: _scoreHistory.length,
                    itemBuilder: (context, index) => ListTile(
                      leading: const Icon(Icons.stars, color: Colors.orange),
                      title: Text(_scoreHistory[index]),
                    ),
                  ),
            ),
          ],
        ),
      ),
    );
  }
}