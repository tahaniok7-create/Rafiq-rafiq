import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:shared_preferences/shared_preferences.dart'; // ✅ إضافة مكتبة التخزين

class QuizFatma extends StatefulWidget {
  const QuizFatma({super.key});

  @override
  State<QuizFatma> createState() => _QuizFatmaState();
}

class _QuizFatmaState extends State<QuizFatma> {
  final FlutterTts _tts = FlutterTts();
  int _currentIndex = 0;
  int _score = 0;
  int _wrong = 0;
  bool _isAnswered = false;
  String? _selectedOption;
  List<String> _history = []; // ✅ قائمة السجل المحلي

  final List<Map<String, dynamic>> _questions = [
    {"q": "Fatma ..... find her camera.", "ops": ["can", "can not", "is"], "ans": "can not"},
    {"q": "..... has got the camera?", "ops": ["Who", "What", "Where"], "ans": "Who"},
    {"q": "Dad ..... got the camera.", "ops": ["has", "have", "has not"], "ans": "has not"},
    {"q": "Mum says: Ask your ......", "ops": ["brother", "sister", "friend"], "ans": "brother"},
    {"q": "Hassan is Fatma's ......", "ops": ["father", "brother", "uncle"], "ans": "brother"},
    {"q": "Amna is Fatma's small ......", "ops": ["brother", "sister", "mother"], "ans": "sister"},
    {"q": "I ..... got a new bike.", "ops": ["has", "have", "is"], "ans": "have"},
    {"q": "She ..... got a pretty doll.", "ops": ["has", "have", "are"], "ans": "has"},
    {"q": "We ..... got a big house.", "ops": ["has", "have", "am"], "ans": "have"},
    {"q": "It ..... got a long tail.", "ops": ["has", "have", "can"], "ans": "has"},
    {"q": "They ..... got blue pens.", "ops": ["has", "have", "is"], "ans": "have"},
    {"q": "Fatma's camera is ......", "ops": ["big", "small", "long"], "ans": "small"},
    {"q": "Where is the .....? I can't find it.", "ops": ["camera", "bike", "pen"], "ans": "camera"},
    {"q": "Has Hassan got the camera?", "ops": ["Yes", "No", "Maybe"], "ans": "No"},
    {"q": "Who has got the camera at the end?", "ops": ["Dad", "Mum", "Amna"], "ans": "Amna"},
    {"q": "You ...... got a fast car.", "ops": ["has", "have", "is"], "ans": "have"},
    {"q": "He ...... got a red ball.", "ops": ["has", "have", "are"], "ans": "has"},
    {"q": "A table ...... got four legs.", "ops": ["has", "have", "can"], "ans": "has"},
    {"q": "The children ...... got toys.", "ops": ["has", "have", "is"], "ans": "have"},
    {"q": "Oh, ......! Amna has the camera.", "ops": ["yes", "no", "good"], "ans": "no"},
  ];

  @override
  void initState() {
    super.initState();
    _initTts();
    _loadHistory(); // ✅ تحميل السجل عند البدء
  }

  // ✅ وظائف تخزين الدرجات
  Future<void> _loadHistory() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _history = prefs.getStringList('fatma_quiz_history') ?? [];
    });
  }

  Future<void> _saveCurrentScore() async {
    final prefs = await SharedPreferences.getInstance();
    String timestamp = "${DateTime.now().day}/${DateTime.now().month} ${DateTime.now().hour}:${DateTime.now().minute}";
    _history.insert(0, "Score: $_score/${_questions.length} | $timestamp");
    if (_history.length > 10) _history = _history.sublist(0, 10); // حفظ آخر 10 نتائج فقط
    await prefs.setStringList('fatma_quiz_history', _history);
    setState(() {});
  }

  Future<void> _clearHistory() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('fatma_quiz_history');
    setState(() => _history = []);
  }

  void _initTts() async {
    await _tts.setLanguage("en-US");
    await _tts.setSpeechRate(0.4);
    _speakQuestion();
  }

  void _speakQuestion() {
    _tts.speak(_questions[_currentIndex]['q']);
  }

  void _handleAnswer(String selected) {
    if (_isAnswered) return;

    setState(() {
      _isAnswered = true;
      _selectedOption = selected;
      if (selected == _questions[_currentIndex]['ans']) {
        _score++;
        _tts.speak("Correct!");
      } else {
        _wrong++;
        _tts.speak("Incorrect. The answer is ${_questions[_currentIndex]['ans']}");
      }
    });
  }

  void _goToNextQuestion() {
    if (_currentIndex < _questions.length - 1) {
      setState(() {
        _currentIndex++;
        _isAnswered = false;
        _selectedOption = null;
        _speakQuestion();
      });
    } else {
      _saveCurrentScore(); // ✅ حفظ الدرجة عند إنهاء الأسئلة
      _showResult();
    }
  }

  void _showResult() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text("Quiz Completed! 🎉", textAlign: TextAlign.center),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.stars, color: Colors.orange, size: 60),
            const SizedBox(height: 15),
            Text("Your Score: $_score / ${_questions.length}", 
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.indigo)),
            const SizedBox(height: 10),
            Text("Incorrect: $_wrong", style: const TextStyle(color: Colors.redAccent)),
          ],
        ),
        actions: [
          Center(
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.indigo),
              onPressed: () {
                Navigator.pop(context);
                setState(() {
                  _currentIndex = 0;
                  _score = 0;
                  _wrong = 0;
                  _isAnswered = false;
                  _selectedOption = null;
                  _speakQuestion();
                });
              },
              child: const Text("Try Again", style: TextStyle(color: Colors.white)),
            ),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    var q = _questions[_currentIndex];
    double progress = (_currentIndex + 1) / _questions.length;

    return Scaffold(
      backgroundColor: const Color(0xFFF0F4F8),
      appBar: AppBar(
        title: const Text("Fatma's Quiz 🏆"),
        centerTitle: true,
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          // ✅ زر القائمة المنسدلة لسجل الدرجات
          PopupMenuButton<String>(
            icon: const Icon(Icons.history_edu_rounded),
            onSelected: (val) {
              if (val == 'clear') _clearHistory();
            },
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            itemBuilder: (context) {
              if (_history.isEmpty) {
                return [const PopupMenuItem(enabled: false, child: Text("No records yet 📭"))];
              }
              return [
                const PopupMenuItem(enabled: false, child: Text("Recent Scores 🏆", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.indigo))),
                const PopupMenuDivider(),
                ..._history.map((h) => PopupMenuItem(enabled: false, child: Text(h, style: const TextStyle(fontSize: 13)))),
                const PopupMenuDivider(),
                const PopupMenuItem(value: 'clear', child: Text("Clear History 🗑️", style: TextStyle(color: Colors.red, fontSize: 12))),
              ];
            },
          ),
        ],
      ),
      body: Column(
        children: [
          _buildScoreBoard(),
          LinearProgressIndicator(
            value: progress,
            backgroundColor: Colors.indigo.shade100,
            color: Colors.orangeAccent,
            minHeight: 8,
          ),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  _buildQuestionCard(q['q']),
                  const SizedBox(height: 30),
                  ...((q['ops'] as List<String>).map((opt) => _buildOptionButton(opt, q['ans']))),
                  const SizedBox(height: 30),
                  if (_isAnswered) _buildNextButton(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildScoreBoard() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
      color: Colors.indigo,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _scoreItem("Correct", "$_score", Colors.greenAccent),
          _scoreItem("Level", "${_currentIndex + 1}/${_questions.length}", Colors.white),
          _scoreItem("Mistakes", "$_wrong", Colors.orangeAccent),
        ],
      ),
    );
  }

  Widget _scoreItem(String label, String value, Color color) {
    return Column(
      children: [
        Text(label, style: const TextStyle(color: Colors.white70, fontSize: 12)),
        Text(value, style: TextStyle(color: color, fontSize: 18, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildQuestionCard(String question) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        // ignore: deprecated_member_use
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
      ),
      child: Text(
        question,
        textAlign: TextAlign.center,
        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.indigo),
      ),
    );
  }

  Widget _buildOptionButton(String option, String correctAns) {
    Color btnColor = Colors.white;
    IconData? icon;

    if (_isAnswered) {
      if (option == correctAns) {
        btnColor = Colors.green.shade100;
        icon = Icons.check_circle;
      } else if (option == _selectedOption) {
        btnColor = Colors.red.shade100;
        icon = Icons.cancel;
      }
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: SizedBox(
        width: double.infinity,
        height: 65,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: btnColor,
            foregroundColor: Colors.indigo,
            elevation: 2,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            side: BorderSide(
              color: _isAnswered && option == correctAns ? Colors.green : Colors.transparent,
              width: 2,
            ),
          ),
          onPressed: () => _handleAnswer(option),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(option, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
              if (icon != null) ...[const SizedBox(width: 10), Icon(icon, color: icon == Icons.check_circle ? Colors.green : Colors.red)],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNextButton() {
    return ElevatedButton.icon(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.orangeAccent,
        foregroundColor: Colors.white,
        minimumSize: const Size(double.infinity, 60),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        elevation: 4,
      ),
      onPressed: _goToNextQuestion,
      icon: const Icon(Icons.arrow_forward_rounded, size: 28),
      label: Text(
        _currentIndex < _questions.length - 1 ? "NEXT QUESTION" : "SEE RESULTS",
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
    );
  }

  @override
  void dispose() {
    _tts.stop();
    super.dispose();
  }
}