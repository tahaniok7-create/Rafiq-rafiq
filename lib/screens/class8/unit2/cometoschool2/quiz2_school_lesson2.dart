import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:shared_preferences/shared_preferences.dart'; // ✅ إضافة مكتبة التخزين

class Quiz2SchoolPage extends StatefulWidget {
  const Quiz2SchoolPage({super.key});

  @override
  State<Quiz2SchoolPage> createState() => _Quiz2SchoolPageState();
}

class _Quiz2SchoolPageState extends State<Quiz2SchoolPage> {
  final FlutterTts flutterTts = FlutterTts();
  int _currentIndex = 0;
  int _score = 0;
  int _wrong = 0;
  bool _isAnswered = false;
  int? _selectedOption;
  List<String> _history = []; // ✅ قائمة لتخزين السجل محلياً

  final List<Map<String, dynamic>> _questions = [
    {"q": "She ..... to school yesterday.", "ops": ["go", "went", "goes", "going"], "ans": 1},
    {"q": "They ..... football last week.", "ops": ["play", "plays", "played", "playing"], "ans": 2},
    {"q": "We ..... a movie last night.", "ops": ["watch", "watched", "watches", "watching"], "ans": 1},
    {"q": "He ..... his homework yesterday.", "ops": ["finish", "finished", "finishing", "finishes"], "ans": 1},
    {"q": "I ..... my friend two days ago.", "ops": ["meet", "meets", "met", "meeting"], "ans": 2},
    {"q": "They ..... to the market yesterday.", "ops": ["go", "goes", "went", "going"], "ans": 2},
    {"q": "She ..... breakfast at 7 a.m.", "ops": ["eat", "eats", "ate", "eating"], "ans": 2},
    {"q": "We ..... our teacher yesterday.", "ops": ["see", "saw", "seen", "seeing"], "ans": 1},
    {"q": "He ..... very tired after work.", "ops": ["is", "was", "are", "were"], "ans": 1},
    {"q": "They ..... in the park yesterday.", "ops": ["walk", "walked", "walks", "walking"], "ans": 1},
    {"q": "She ..... a letter last week.", "ops": ["write", "writes", "wrote", "writing"], "ans": 2},
    {"q": "I ..... coffee this morning.", "ops": ["drink", "drinks", "drank", "drinking"], "ans": 2},
    {"q": "We ..... our grandparents last weekend.", "ops": ["visit", "visited", "visits", "viewing"], "ans": 1},
    {"q": "He ..... the door quickly.", "ops": ["open", "opens", "opened", "opening"], "ans": 2},
    {"q": "They ..... their homework last night.", "ops": ["do", "did", "does", "doing"], "ans": 1},
    {"q": "Najeeb ..... to school by bus yesterday.", "ops": ["come", "comes", "came", "coming"], "ans": 2},
    {"q": "Aisha didn't come by bus. She ......", "ops": ["walks", "walked", "walk", "walking"], "ans": 1},
    {"q": "Hassan didn't walk. He ..... in front of a car.", "ops": ["run", "ran", "runs", "running"], "ans": 1},
    {"q": "Jack didn't come to school. He ..... fishing.", "ops": ["go", "goes", "went", "gone"], "ans": 2},
    {"q": "The car ..... Hassan because he didn't take care.", "ops": ["hits", "hitting", "hit", "hitted"], "ans": 2},
  ];

  @override
  void initState() {
    super.initState();
    _loadHistory(); // ✅ تحميل السجل عند فتح الصفحة
  }

  // ✅ دالة تحميل البيانات من ذاكرة الجهاز
  Future<void> _loadHistory() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _history = prefs.getStringList('quiz2_history') ?? [];
    });
  }

  // ✅ دالة حفظ النتيجة بشكل مستقل
  Future<void> _saveScore() async {
    final prefs = await SharedPreferences.getInstance();
    String timestamp = "${DateTime.now().day}/${DateTime.now().month} - ${DateTime.now().hour}:${DateTime.now().minute}";
    String record = "Score: $_score/${_questions.length} ($timestamp)";
    _history.insert(0, record); // إضافة النتيجة الجديدة في بداية القائمة
    await prefs.setStringList('quiz2_history', _history);
    setState(() {});
  }

  void _speak(String text) async {
    await flutterTts.setLanguage("en-US");
    await flutterTts.speak(text);
  }

  void _checkAnswer(int index) {
    if (_isAnswered) return;
    setState(() {
      _isAnswered = true;
      _selectedOption = index;
      if (index == _questions[_currentIndex]['ans']) {
        _score++;
        _speak("Correct!");
      } else {
        _wrong++;
        _speak("Wrong answer!");
      }
    });
  }

  void _nextQuestion() {
    setState(() {
      if (_currentIndex < _questions.length - 1) {
        _currentIndex++;
        _isAnswered = false;
        _selectedOption = null;
        _speak(_questions[_currentIndex]['q']);
      } else {
        _saveScore(); // ✅ حفظ الدرجة عند انتهاء الاختبار
        _showResult();
      }
    });
  }

  void _showResult() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text("Quiz Finished! 🎉", textAlign: TextAlign.center),
        content: Text("Your Score: $_score / ${_questions.length}", 
          textAlign: TextAlign.center, style: const TextStyle(fontSize: 20)),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                _currentIndex = 0; _score = 0; _wrong = 0; _isAnswered = false;
              });
            },
            child: const Text("Restart Quiz"),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    var q = _questions[_currentIndex];
    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F6),
      appBar: AppBar(
        title: const Text("Unit 2 Quiz", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.deepPurple,
        centerTitle: true,
        actions: [
          // ✅ زر السجل الذي يعرض قائمة منسدلة بالدرجات السابقة
          PopupMenuButton<String>(
            icon: const Icon(Icons.history),
            onSelected: (value) {},
            itemBuilder: (BuildContext context) {
              if (_history.isEmpty) {
                return [const PopupMenuItem(enabled: false, child: Text("No records yet"))];
              }
              return _history.map((String choice) {
                return PopupMenuItem<String>(
                  value: choice,
                  child: Text(choice, style: const TextStyle(fontSize: 13)),
                );
              }).toList();
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            _buildScoreBoard(),
            const SizedBox(height: 30),
            _buildQuestionCard(q['q']),
            const SizedBox(height: 20),
            ...List.generate(4, (index) => _buildOption(index, q['ops'][index], q['ans'])),
            const Spacer(),
            if (_isAnswered)
              ElevatedButton(
                onPressed: _nextQuestion,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                ),
                child: Text(_currentIndex == _questions.length - 1 ? "Finish" : "Next Question"),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildScoreBoard() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _scoreItem("Correct", _score, Colors.green),
        _scoreItem("Question", "${_currentIndex + 1}/20", Colors.blue),
        _scoreItem("Wrong", _wrong, Colors.red),
      ],
    );
  }

  Widget _scoreItem(String label, dynamic value, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15), 
        boxShadow: [BoxShadow(color: color.withOpacity(0.2), blurRadius: 5)]),
      child: Column(
        children: [
          Text(label, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 12)),
          Text("$value", style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildQuestionCard(String question) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Colors.deepPurple, Colors.indigoAccent]),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          IconButton(onPressed: () => _speak(question), icon: const Icon(Icons.volume_up, color: Colors.white)),
          Text(question, textAlign: TextAlign.center, 
            style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildOption(int index, String text, int correctIndex) {
    Color cardColor = Colors.white;
    if (_isAnswered) {
      if (index == correctIndex) {cardColor = Colors.green.shade100;}
      else if (index == _selectedOption){ cardColor = Colors.red.shade100;}
    }

    return GestureDetector(
      onTap: () => _checkAnswer(index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        margin: const EdgeInsets.symmetric(vertical: 8),
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: _isAnswered && index == correctIndex ? Colors.green : Colors.transparent, 
            width: 2
          ),
        ),
        child: Row(
          children: [
            CircleAvatar(backgroundColor: Colors.deepPurple.shade50, radius: 15,
              child: Text(String.fromCharCode(65 + index), style: const TextStyle(fontSize: 12))),
            const SizedBox(width: 15),
            Text(text, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
            const Spacer(),
            if (_isAnswered && index == correctIndex) const Icon(Icons.check_circle, color: Colors.green),
            if (_isAnswered && index == _selectedOption && index != correctIndex) const Icon(Icons.cancel, color: Colors.red),
          ],
        ),
      ),
    );
  }
}