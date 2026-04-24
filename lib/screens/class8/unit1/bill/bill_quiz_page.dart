import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:shared_preferences/shared_preferences.dart'; // ✅ مكتبة التخزين

class BillQuizPage extends StatefulWidget {
  final Color themeColor;
  const BillQuizPage({super.key, required this.themeColor});

  @override
  State<BillQuizPage> createState() => _BillQuizPageState();
}

class _BillQuizPageState extends State<BillQuizPage> with SingleTickerProviderStateMixin {
  final FlutterTts _flutterTts = FlutterTts();
  late AnimationController _controller;
  late Animation<double> _shakeAnimation;

  int _currentQuestionIndex = 0;
  int _correctAnswers = 0;
  int _wrongAnswers = 0;
  bool _isAnswered = false;
  int? _selectedAnswerIndex;
  String _feedbackMessage = "";
  List<String> _scoreHistory = []; // ✅ لتخزين تاريخ الدرجات

  final List<Map<String, dynamic>> _questions = [
    {"question": "What does Bill do on Tuesdays?", "options": ["Goes to the market", "Plays football", "Studies English", "Stays at home"], "correctIndex": 0},
    {"question": "Which verb fits a bicycle?", "options": ["Walking", "Riding", "Cooking", "Shopping"], "correctIndex": 1},
    {"question": "Where does Bill's family eat?", "options": ["In the garden", "At school", "In the kitchen", "At the market"], "correctIndex": 2},
    {"question": "What does 'Busy' mean?", "options": ["Quiet", "Large", "Far", "Crowded/Busy"], "correctIndex": 3},
    {"question": "Bill is ____ football now.", "options": ["playing", "play", "plays", "played"], "correctIndex": 0},
    {"question": "When does Bill play football?", "options": ["On Tuesdays", "On Thursdays", "Every morning", "On Fridays"], "correctIndex": 1},
    {"question": "What is 'Homework'?", "options": ["Office work", "House cleaning", "School tasks at home", "Building a house"], "correctIndex": 2},
    {"question": "Verb for 'talking on the phone':", "options": ["Cooking", "Riding", "Speaking", "Shopping"], "correctIndex": 2},
    {"question": "What is a 'Market'?", "options": ["School", "Market/Souq", "Hospital", "Garden"], "correctIndex": 1},
    {"question": "Bill ____ his homework before playing.", "options": ["finishes", "forget", "hates", "ignores"], "correctIndex": 0},
    {"question": "They are ____ in the kitchen.", "options": ["riding", "shopping", "studying", "cooking"], "correctIndex": 3},
    {"question": "What is a 'Routine'?", "options": ["Daily habits", "Surprise trip", "New game", "A person's name"], "correctIndex": 0},
    {"question": "Bill loves his friends at ____.", "options": ["Kitchen", "Market", "School", "Bed"], "correctIndex": 2},
    {"question": "He ____ to school every day.", "options": ["walks", "walking", "walk", "is walk"], "correctIndex": 0},
    {"question": "What are 'Friends'?", "options": ["Brothers", "Teachers", "Neighbors", "Friends"], "correctIndex": 3},
    {"question": "The market is on ____.", "options": ["Monday", "Tuesday", "Thursday", "Sunday"], "correctIndex": 1},
    {"question": "Verb for making food:", "options": ["Shopping", "Playing", "Talking", "Cooking"], "correctIndex": 3},
    {"question": "What is 'Thursdays'?", "options": ["أيام الخميس", "أيام الجمعة", "أيام السبت", "أيام الأربعاء"], "correctIndex": 0},
    {"question": "Bill ____ his mother.", "options": ["ignores", "helps", "calls", "forgets"], "correctIndex": 1},
    {"question": "Bill studies ____ he plays.", "options": ["after", "before", "never", "without"], "correctIndex": 1},
  ];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(duration: const Duration(milliseconds: 500), vsync: this);
    _shakeAnimation = Tween<double>(begin: 0, end: 10).chain(CurveTween(curve: Curves.elasticIn)).animate(_controller);
    _loadScoreHistory(); // ✅ تحميل الدرجات عند فتح الصفحة
  }

  // ✅ تحميل الدرجات المخزنة سابقاً
  Future<void> _loadScoreHistory() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _scoreHistory = prefs.getStringList('bill_quiz_history') ?? [];
    });
  }

  // ✅ حفظ الدرجة الجديدة
  Future<void> _saveScore(int score) async {
    final prefs = await SharedPreferences.getInstance();
    String timestamp = "${DateTime.now().day}/${DateTime.now().month} - ${DateTime.now().hour}:${DateTime.now().minute}";
    _scoreHistory.insert(0, "Score: $score/20 ($timestamp)"); // إضافة النتيجة في البداية
    if (_scoreHistory.length > 5) _scoreHistory.removeLast(); // حفظ آخر 5 نتائج فقط لتبقى القائمة رشيقة
    await prefs.setStringList('bill_quiz_history', _scoreHistory);
    setState(() {});
  }

  void _speak(String text) async {
    String cleanText = text.replaceAll(RegExp(r'_+'), 'blank');
    await _flutterTts.setLanguage("en-US");
    await _flutterTts.speak(cleanText);
  }

  void _checkAnswer(int index) {
    if (_isAnswered) return;
    setState(() {
      _isAnswered = true;
      _selectedAnswerIndex = index;
      if (index == _questions[_currentQuestionIndex]['correctIndex']) {
        _correctAnswers++;
        _feedbackMessage = "Excellent! ✨";
        _flutterTts.speak("Excellent");
      } else {
        _wrongAnswers++;
        _feedbackMessage = "Oops! Wrong ❌";
        _flutterTts.speak("Wrong answer");
        _controller.forward(from: 0);
      }
    });
  }

  void _nextQuestion() {
    setState(() {
      if (_currentQuestionIndex < _questions.length - 1) {
        _currentQuestionIndex++;
        _isAnswered = false;
        _selectedAnswerIndex = null;
        _feedbackMessage = "";
      } else {
        _saveScore(_correctAnswers); // ✅ حفظ النتيجة عند النهاية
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
        title: const Text("Quiz Completed! 🌟"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text("Correct: $_correctAnswers ✅", style: const TextStyle(color: Colors.green, fontSize: 18)),
            Text("Wrong: $_wrongAnswers ❌", style: const TextStyle(color: Colors.red, fontSize: 18)),
          ],
        ),
        actions: [
          Center(child: ElevatedButton(onPressed: () => Navigator.pop(context), child: const Text("Exit")))
        ],
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    _flutterTts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var q = _questions[_currentQuestionIndex];
    return Scaffold(
      backgroundColor: const Color(0xFFF0F2F5),
      appBar: AppBar(
        title: const Text("Bill's Quiz"), 
        backgroundColor: widget.themeColor,
        actions: [
          // ✅ زر القائمة المنسدلة لعرض التاريخ
          PopupMenuButton<String>(
            icon: const Icon(Icons.history, color: Colors.white),
            tooltip: "Show History",
            onSelected: (value) {},
            itemBuilder: (BuildContext context) {
              if (_scoreHistory.isEmpty) {
                return [const PopupMenuItem(enabled: false, child: Text("No history yet"))];
              }
              return _scoreHistory.map((String score) {
                return PopupMenuItem<String>(
                  value: score,
                  child: Text(score, style: const TextStyle(fontSize: 14)),
                );
              }).toList();
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(15),
            color: widget.themeColor.withOpacity(0.1),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildStat("Correct", "$_correctAnswers", Colors.green),
                _buildStat("Question", "${_currentQuestionIndex + 1}/20", Colors.blueGrey),
                _buildStat("Wrong", "$_wrongAnswers", Colors.red),
              ],
            ),
          ),
          
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  AnimatedBuilder(
                    animation: _shakeAnimation,
                    builder: (context, child) => Transform.translate(
                      offset: Offset(_isAnswered && _selectedAnswerIndex != q['correctIndex'] ? _shakeAnimation.value : 0, 0),
                      child: child,
                    ),
                    child: Card(
                      elevation: 5,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          children: [
                            IconButton(icon: Icon(Icons.volume_up, color: widget.themeColor), onPressed: () => _speak(q['question'])),
                            Text(q['question'], textAlign: TextAlign.center, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(_feedbackMessage, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: _feedbackMessage.contains("Excellent") ? Colors.green : Colors.red)),
                  const SizedBox(height: 20),
                  ...List.generate(4, (index) {
                    bool isCorrect = index == q['correctIndex'];
                    bool isSelected = index == _selectedAnswerIndex;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: SizedBox(
                        width: double.infinity,
                        height: 60,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: _isAnswered ? (isCorrect ? Colors.green[100] : (isSelected ? Colors.red[100] : Colors.white)) : Colors.white,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                          ),
                          onPressed: () => _checkAnswer(index),
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              Text(q['options'][index], style: const TextStyle(fontSize: 16, color: Colors.black)),
                              if (_isAnswered && isCorrect) const Align(alignment: Alignment.centerRight, child: Icon(Icons.check_circle, color: Colors.green)),
                            ],
                          ),
                        ),
                      ),
                    );
                  }),
                  const SizedBox(height: 20),
                  if (_isAnswered)
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(backgroundColor: widget.themeColor, padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 12)),
                      onPressed: _nextQuestion,
                      icon: const Icon(Icons.arrow_forward, color: Colors.white),
                      label: const Text("Next", style: TextStyle(color: Colors.white)),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStat(String label, String value, Color color) {
    return Column(
      children: [
        Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
        Text(value, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: color)),
      ],
    );
  }
}