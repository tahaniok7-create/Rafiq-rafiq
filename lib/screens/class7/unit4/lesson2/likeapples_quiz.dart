import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:shared_preferences/shared_preferences.dart'; // ✅ إضافة مكتبة التخزين

class LikeApplesQuiz extends StatefulWidget {
  const LikeApplesQuiz({super.key});

  @override
  State<LikeApplesQuiz> createState() => _LikeApplesQuizState();
}

class _LikeApplesQuizState extends State<LikeApplesQuiz> {
  final FlutterTts _flutterTts = FlutterTts();
  int _currentIndex = 0;
  int _score = 0;
  int _wrong = 0;
  bool _isFinished = false;
  List<String> _scoreHistory = []; // ✅ قائمة لتخزين السجل محلياً

  final List<Map<String, dynamic>> _quizData = [
    {"q": "I am red and crunchy, what am I?", "a": "Apple", "options": ["Apple", "Banana", "Pear"]},
    {"q": "Monkeys love to eat me, I am yellow.", "a": "Banana", "options": ["Mango", "Banana", "Lemon"]},
    {"q": "I am a large green fruit with red inside.", "a": "Watermelon", "options": ["Melon", "Watermelon", "Kiwi"]},
    {"q": "I am small, red, and have seeds on my skin.", "a": "Strawberry", "options": ["Cherry", "Strawberry", "Plum"]},
    {"q": "I am orange and full of juice.", "a": "Orange", "options": ["Orange", "Apricot", "Peach"]},
    {"q": "I grow in bunches and can be purple or green.", "a": "Grapes", "options": ["Blueberry", "Grapes", "Fig"]},
    {"q": "I have a crown and I am prickly outside.", "a": "Pineapple", "options": ["Pineapple", "Coconut", "Mango"]},
    {"q": "I am green outside and fuzzy on my skin.", "a": "Kiwi", "options": ["Kiwi", "Pear", "Apple"]},
    {"q": "I am very sour and yellow.", "a": "Lemon", "options": ["Lemon", "Orange", "Banana"]},
    {"q": "I am the king of fruits, very sweet!", "a": "Mango", "options": ["Mango", "Peach", "Plum"]},
    {"q": "I am small, round, and dark blue.", "a": "Blueberry", "options": ["Grapes", "Blueberry", "Fig"]},
    {"q": "I am hard outside and have milk inside.", "a": "Coconut", "options": ["Coconut", "Melon", "Pineapple"]},
    {"q": "I am red and have a small stone inside.", "a": "Cherry", "options": ["Cherry", "Strawberry", "Apple"]},
    {"q": "I am shaped like a bell.", "a": "Pear", "options": ["Pear", "Kiwi", "Banana"]},
    {"q": "I am soft and have a fuzzy skin.", "a": "Peach", "options": ["Peach", "Mango", "Apricot"]},
    {"q": "I am a small orange fruit, like a small peach.", "a": "Apricot", "options": ["Apricot", "Orange", "Lemon"]},
    {"q": "I am green and sweet inside, not red.", "a": "Melon", "options": ["Watermelon", "Melon", "Kiwi"]},
    {"q": "I am dark purple and very sweet.", "a": "Fig", "options": ["Fig", "Grapes", "Plum"]},
    {"q": "I am round and purple, sometimes used for jam.", "a": "Plum", "options": ["Plum", "Cherry", "Fig"]},
    {"q": "I have many red seeds inside me.", "a": "Pomegranate", "options": ["Pomegranate", "Apple", "Orange"]},
  ];

  @override
  void initState() {
    super.initState();
    _initTts();
    _loadScoreHistory(); // ✅ تحميل السجل عند فتح الصفحة
  }

  // ✅ تحميل الدرجات من ذاكرة الهاتف
  Future<void> _loadScoreHistory() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      // استخدمنا مفتاحاً فريداً لهذا الاختبار 'apples_quiz_history' لضمان استقلاليته
      _scoreHistory = prefs.getStringList('apples_quiz_history') ?? [];
    });
  }

  // ✅ حفظ الدرجة الجديدة مع التاريخ والوقت
  Future<void> _saveScore(int score) async {
    final prefs = await SharedPreferences.getInstance();
    final now = DateTime.now();
    String formattedDate = "${now.day}/${now.month} ${now.hour}:${now.minute}";
    String record = "Score: $score/${_quizData.length} ($formattedDate)";
    
    _scoreHistory.insert(0, record); // إضافة الأحدث في القمة
    await prefs.setStringList('apples_quiz_history', _scoreHistory);
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setPitch(1.2);
    _flutterTts.setSpeechRate(0.4);
    Future.delayed(const Duration(milliseconds: 500), () {
      _speak(_quizData[_currentIndex]['q']);
    });
  }

  Future<void> _speak(String text) async {
    await _flutterTts.speak(text);
  }

  void _checkAnswer(String selected) {
    if (selected == _quizData[_currentIndex]['a']) {
      _score++;
    } else {
      _wrong++;
    }

    if (_currentIndex < _quizData.length - 1) {
      setState(() {
        _currentIndex++;
      });
      _speak(_quizData[_currentIndex]['q']);
    } else {
      _saveScore(_score); // ✅ حفظ النتيجة عند الانتهاء
      setState(() {
        _isFinished = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F7FF),
      appBar: AppBar(
        title: const Text("Fruit Listening Quiz 🎧"),
        backgroundColor: const Color(0xFF7BA8F5),
        elevation: 0,
        centerTitle: true,
        actions: [
          // ✅ الزر المطلوب: قائمة منسدلة لعرض السجل
          PopupMenuButton<String>(
            icon: const Icon(Icons.history, color: Colors.white),
            tooltip: "My Scores",
            onSelected: (value) {},
            itemBuilder: (BuildContext context) {
              if (_scoreHistory.isEmpty) {
                return [
                  const PopupMenuItem(child: Text("No scores yet 📝")),
                ];
              }
              return _scoreHistory.map((String record) {
                return PopupMenuItem<String>(
                  value: record,
                  child: Row(
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 18),
                      const SizedBox(width: 10),
                      Text(record, style: const TextStyle(fontSize: 13)),
                    ],
                  ),
                );
              }).toList();
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: _isFinished ? _buildResult() : _buildQuiz(),
      ),
    );
  }

  Widget _buildQuiz() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        LinearProgressIndicator(
          value: (_currentIndex + 1) / _quizData.length,
          backgroundColor: Colors.white,
          color: Colors.orangeAccent,
          minHeight: 10,
        ),
        const SizedBox(height: 10),
        Text("Question ${_currentIndex + 1} of 20", style: const TextStyle(fontWeight: FontWeight.bold)),
        const Spacer(),
        GestureDetector(
          onTap: () => _speak(_quizData[_currentIndex]['q']),
          child: Container(
            padding: const EdgeInsets.all(30),
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              boxShadow: [BoxShadow(color: Colors.blue.withOpacity(0.1), blurRadius: 20)],
            ),
            child: const Icon(Icons.volume_up_rounded, size: 80, color: Color(0xFF7BA8F5)),
          ),
        ),
        const SizedBox(height: 20),
        const Text("Tap the speaker to hear again!", style: TextStyle(color: Colors.grey)),
        const Spacer(),
        ...(_quizData[_currentIndex]['options'] as List<String>).map((option) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 15),
            child: SizedBox(
              width: double.infinity,
              height: 60,
              child: ElevatedButton(
                onPressed: () => _checkAnswer(option),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.blueGrey,
                  elevation: 5,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                ),
                child: Text(option, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              ),
            ),
          );
        }).toList(),
      ],
    );
  }

  Widget _buildResult() {
    return Center(
      child: Container(
        padding: const EdgeInsets.all(30),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 20)],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text("🎉 Amazing Work!", style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.blueAccent)),
            const SizedBox(height: 20),
            _resultRow("Correct Answers ✅", _score, Colors.green),
            _resultRow("Wrong Answers ❌", _wrong, Colors.red),
            const SizedBox(height: 30),
            ElevatedButton.icon(
              onPressed: () {
                setState(() {
                  _currentIndex = 0;
                  _score = 0;
                  _wrong = 0;
                  _isFinished = false;
                });
                _speak(_quizData[0]['q']);
              },
              icon: const Icon(Icons.refresh),
              label: const Text("Try Again"),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF7BA8F5),
                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _resultRow(String label, int value, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontSize: 18)),
          Text(value.toString(), style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: color)),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _flutterTts.stop();
    super.dispose();
  }
}