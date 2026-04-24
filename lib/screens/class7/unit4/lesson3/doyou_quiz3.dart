import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'dart:async';
import 'package:shared_preferences/shared_preferences.dart'; // ✅ إضافة مكتبة التخزين

class DoYouQuiz3 extends StatefulWidget {
  const DoYouQuiz3({super.key});

  @override
  State<DoYouQuiz3> createState() => _DoYouQuiz3State();
}

class _DoYouQuiz3State extends State<DoYouQuiz3> {
  final FlutterTts _flutterTts = FlutterTts();
  int _questionIndex = 0;
  int _score = 0;
  int _wrong = 0;
  bool _isFinished = false;
  bool? _isCorrect;
  String _selectedOption = "";
  late List<dynamic> _currentOptions;
  List<String> _scoreHistory = []; // ✅ قائمة لتخزين السجل محلياً

  final List<Map<String, dynamic>> _quizData = [
    {"type": "grammar", "q": "I'd like ___ banana.", "ans": "a", "opt": ["a", "an", "some"]},
    {"type": "grammar", "q": "Can I have ___ apple?", "ans": "an", "opt": ["a", "an", "some"]},
    {"type": "grammar", "q": "I want ___ water.", "ans": "some", "opt": ["a", "an", "some"]},
    {"type": "grammar", "q": "I'd like ___ orange juice.", "ans": "some", "opt": ["a", "an", "some"]},
    {"type": "grammar", "q": "I ___ want a glass of milk.", "ans": "just", "opt": ["just", "yet", "a"]},
    {"type": "grammar", "q": "I'm not hungry ___.", "ans": "yet", "opt": ["just", "yet", "some"]},
    {"type": "grammar", "q": "Is the food ready ___?", "ans": "yet", "opt": ["just", "yet", "an"]},
    {"type": "grammar", "q": "I have ___ orange.", "ans": "an", "opt": ["a", "an", "some"]},
    {"type": "grammar", "q": "I want ___ rice.", "ans": "some", "opt": ["a", "an", "some"]},
    {"type": "grammar", "q": "Give me ___ strawberry.", "ans": "a", "opt": ["a", "an", "some"]},
    {"type": "fruit", "q": "B _ n _ n _", "ans": "Banana", "emoji": "🍌"},
    {"type": "fruit", "q": "A _ p _ e", "ans": "Apple", "emoji": "🍎"},
    {"type": "fruit", "q": "O _ a _ g e", "ans": "Orange", "emoji": "🍊"},
    {"type": "fruit", "q": "M _ l _ n", "ans": "Melon", "emoji": "🍈"},
    {"type": "fruit", "q": "P _ a _", "ans": "Pear", "emoji": "🍐"},
    {"type": "phonics", "q": "Wat...", "ans": "er", "opt": ["er", "le", "th"]},
    {"type": "phonics", "q": "App...", "ans": "le", "opt": ["er", "le", "th"]},
    {"type": "phonics", "q": "...irsty", "ans": "th", "opt": ["er", "le", "th"]},
    {"type": "phonics", "q": "Butt...", "ans": "er", "opt": ["er", "le", "th"]},
    {"type": "phonics", "q": "Bot...", "ans": "le", "opt": ["er", "le", "th"]},
    {"type": "phonics", "q": "...ree", "ans": "th", "opt": ["er", "le", "th"]},
    {"type": "phonics", "q": "Dinn...", "ans": "er", "opt": ["er", "le", "th"]},
    {"type": "phonics", "q": "Tab...", "ans": "le", "opt": ["er", "le", "th"]},
    {"type": "phonics", "q": "Bro...er", "ans": "th", "opt": ["er", "le", "th"]},
    {"type": "phonics", "q": "Moth...", "ans": "er", "opt": ["er", "le", "th"]},
  ];

  @override
  void initState() {
    super.initState();
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.5);
    _generateOptions();
    _loadScoreHistory(); // ✅ تحميل السجل عند فتح الصفحة
  }

  // ✅ تحميل الدرجات المخزنة لهذا الاختبار تحديداً
  Future<void> _loadScoreHistory() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      // استخدمنا مفتاحاً فريداً لهذا الاختبار 'doyou_quiz3_history'
      _scoreHistory = prefs.getStringList('doyou_quiz3_history') ?? [];
    });
  }

  // ✅ حفظ الدرجة الجديدة مع التاريخ
  Future<void> _saveScore(int score) async {
    final prefs = await SharedPreferences.getInstance();
    final now = DateTime.now();
    String formattedDate = "${now.day}/${now.month} ${now.hour}:${now.minute}";
    String record = "Score: $score/${_quizData.length} ($formattedDate)";
    
    _scoreHistory.insert(0, record); // إضافة الأحدث في القمة
    await prefs.setStringList('doyou_quiz3_history', _scoreHistory);
  }

  void _generateOptions() {
    var current = _quizData[_questionIndex];
    if (current['type'] == 'fruit') {
      _currentOptions = [current['ans'], "Grape", "Mango", "Peach"];
    } else {
      _currentOptions = List.from(current['opt']);
    }
    _currentOptions.shuffle();
  }

  void _checkAnswer(String selected) {
    if (_isCorrect != null) return;

    _flutterTts.speak(selected);

    setState(() {
      _selectedOption = selected;
      if (selected.toLowerCase() == _quizData[_questionIndex]['ans'].toString().toLowerCase()) {
        _score++;
        _isCorrect = true;
      } else {
        _wrong++;
        _isCorrect = false;
      }
    });

    Timer(const Duration(milliseconds: 1500), () {
      if (mounted) {
        setState(() {
          if (_questionIndex < _quizData.length - 1) {
            _questionIndex++;
            _isCorrect = null;
            _selectedOption = "";
            _generateOptions();
          } else {
            _saveScore(_score); // ✅ حفظ النتيجة عند الانتهاء
            _isFinished = true;
          }
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFE0B2),
        elevation: 0,
        actions: [
          // ✅ الزر المطلوب: قائمة منسدلة لعرض السجل
          PopupMenuButton<String>(
            icon: const Icon(Icons.history, color: Colors.orange),
            tooltip: "My Records",
            onSelected: (value) {},
            itemBuilder: (BuildContext context) {
              if (_scoreHistory.isEmpty) {
                return [
                  const PopupMenuItem(child: Text("No records yet 📝")),
                ];
              }
              return _scoreHistory.map((String record) {
                return PopupMenuItem<String>(
                  value: record,
                  child: Text(record, style: const TextStyle(fontSize: 14)),
                );
              }).toList();
            },
          ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFFFE0B2), Color(0xFFE1F5FE)],
          ),
        ),
        child: SafeArea(
          child: _isFinished ? _buildResult() : _buildQuizBody(),
        ),
      ),
    );
  }

  Widget _buildQuizBody() {
    var current = _quizData[_questionIndex];
    
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _statCard("Question", "${_questionIndex + 1}/25", Colors.orange),
              _statCard("Correct", "$_score", Colors.green),
              _statCard("Wrong", "$_wrong", Colors.red),
            ],
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(25),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(30),
              boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 10)],
            ),
            child: Column(
              children: [
                if (current['type'] == 'fruit')
                  Text(current['emoji'], style: const TextStyle(fontSize: 80)),
                const SizedBox(height: 10),
                GestureDetector(
                  onTap: () {
                    String textToSpeak = current['q'].toString().replaceAll("___", "blank");
                    _flutterTts.speak(textToSpeak);
                  },
                  child: Text(
                    current['q'],
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 26, 
                      fontWeight: FontWeight.bold, 
                      color: Colors.blueAccent,
                      decoration: TextDecoration.underline,
                      decorationColor: Colors.transparent, 
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 30),
          Expanded(
            child: ListView.builder(
              itemCount: _currentOptions.length,
              itemBuilder: (context, index) {
                String option = _currentOptions[index].toString();
                bool isSelected = _selectedOption == option;
                
                Color cardColor = Colors.white;
                if (isSelected && _isCorrect != null) {
                  cardColor = _isCorrect! ? Colors.green.shade200 : Colors.red.shade200;
                }

                return Padding(
                  padding: const EdgeInsets.only(bottom: 15),
                  child: InkWell(
                    onTap: () => _checkAnswer(option),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      padding: const EdgeInsets.symmetric(vertical: 18),
                      decoration: BoxDecoration(
                        color: cardColor,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: isSelected && _isCorrect != null
                              ? (_isCorrect! ? Colors.green : Colors.red)
                              : Colors.blue.shade200,
                          width: 3,
                        ),
                        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 5, offset: const Offset(0, 3))],
                      ),
                      child: Center(
                        child: Text(
                          option,
                          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.blue.shade900),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          if (_isCorrect != null)
              Icon(
                _isCorrect! ? Icons.sentiment_very_satisfied : Icons.sentiment_very_dissatisfied,
                size: 80,
                color: _isCorrect! ? Colors.green : Colors.red,
              ),
        ],
      ),
    );
  }

  Widget _statCard(String label, String value, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: color, width: 2),
      ),
      child: Column(
        children: [
          Text(label, style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: color)),
          Text(value, style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: color)),
        ],
      ),
    );
  }

  Widget _buildResult() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(30.0),
        child: Container(
          padding: const EdgeInsets.all(40),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(40),
            boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 20)],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text("🎉 Awesome! 🎉", style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.orange)),
              const SizedBox(height: 20),
              Text("Score: $_score / 25", style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              Text("Mistakes: $_wrong", style: const TextStyle(fontSize: 18, color: Colors.redAccent)),
              const SizedBox(height: 40),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                ),
                child: const Text("Finish Game", style: TextStyle(fontSize: 20, color: Colors.white)),
              )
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