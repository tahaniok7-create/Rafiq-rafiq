import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:shared_preferences/shared_preferences.dart'; // ✅ إضافة المكتبة

class Quiz4Family extends StatefulWidget {
  const Quiz4Family({super.key});

  @override
  State<Quiz4Family> createState() => _Quiz4FamilyState();
}

class _Quiz4FamilyState extends State<Quiz4Family> {
  final FlutterTts _tts = FlutterTts();
  int _currentQuestionIndex = 0;
  int _score = 0;
  int _wrongAnswers = 0;
  bool _isAnswered = false;
  int? _selectedAnswerIndex;
  List<String> _scoreHistory = []; // ✅ قائمة لتخزين السجل محلياً

  @override
  void initState() {
    super.initState();
    _tts.setLanguage("en-US");
    _tts.setSpeechRate(0.4);
    _loadHistory(); // ✅ تحميل السجل عند فتح الصفحة
  }

  // --- دالات التعامل مع التخزين المحلي ---
  Future<void> _loadHistory() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      // استخدمنا مفتاحاً خاصاً 'family_quiz_prefs' ليكون الاختبار مستقلاً
      _scoreHistory = prefs.getStringList('family_quiz_prefs') ?? [];
    });
  }

  Future<void> _saveScoreToHistory() async {
    final prefs = await SharedPreferences.getInstance();
    String date = "${DateTime.now().day}/${DateTime.now().month} ${DateTime.now().hour}:${DateTime.now().minute}";
    String record = "Score: $_score/20 | $date";
    
    _scoreHistory.insert(0, record); // إضافة النتيجة الجديدة في البداية
    if (_scoreHistory.length > 10) _scoreHistory = _scoreHistory.sublist(0, 10); // حفظ آخر 10 نتائج فقط
    
    await prefs.setStringList('family_quiz_prefs', _scoreHistory);
    setState(() {});
  }

  Future<void> _clearHistory() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('family_quiz_prefs');
    setState(() => _scoreHistory = []);
  }

  final List<Map<String, dynamic>> _questions = [
    {
      "question": "Your father's father is your...",
      "options": ["Uncle", "Grandfather", "Brother", "Son"],
      "correctIndex": 1,
      "speech": "Your father's father is your..."
    },
    {
      "question": "My mother is ________. (Opposite of Tall)",
      "options": ["Big", "Short", "Happy", "Small"],
      "correctIndex": 1,
      "speech": "My mother is..."
    },
    {
      "question": "We live in a ______ house.",
      "options": ["Red", "White", "Blue", "Green"],
      "correctIndex": 1,
      "speech": "We live in a..."
    },
    {
      "question": "Your mother's sister is your...",
      "options": ["Uncle", "Aunt", "Grandmother", "Daughter"],
      "correctIndex": 1,
      "speech": "Your mother's sister is your..."
    },
    {
      "question": "Hassan is a good ________. (Boy)",
      "options": ["Daughter", "Son", "Mother", "Sister"],
      "correctIndex": 1,
      "speech": "Hassan is a good..."
    },
    {
      "question": "Our house is next to the ________.",
      "options": ["Park", "Sea", "School", "Market"],
      "correctIndex": 1,
      "speech": "Our house is next to the..."
    },
    {
      "question": "Father and mother are my...",
      "options": ["Brothers", "Parents", "Sisters", "Cousins"],
      "correctIndex": 1,
      "speech": "Father and mother are my..."
    },
    {
      "question": "How ________ brothers have you got?",
      "options": ["Much", "Many", "Old", "Tall"],
      "correctIndex": 1,
      "speech": "How many brothers have you got?"
    },
    {
      "question": "Amna is Fatma's ________.",
      "options": ["Brother", "Sister", "Father", "Uncle"],
      "correctIndex": 1,
      "speech": "Amna is Fatma's..."
    },
    {
      "question": "My grandfather is 80. He is...",
      "options": ["Young", "Old", "Small", "Happy"],
      "correctIndex": 1,
      "speech": "My grandfather is 80, he is..."
    },
    {
      "question": "Listen & Choose: 'We are a ______ family.'",
      "options": ["Sad", "Happy", "Angry", "Small"],
      "correctIndex": 1,
      "speech": "We are a... family"
    },
    {
      "question": "Your father's brother is your...",
      "options": ["Aunt", "Uncle", "Grandfather", "Cousin"],
      "correctIndex": 1,
      "speech": "Your father's brother is your..."
    },
    {
      "question": "Fatma is a clever ________. (Girl)",
      "options": ["Son", "Daughter", "Brother", "Father"],
      "correctIndex": 1,
      "speech": "Fatma is a clever..."
    },
    {
      "question": "Fuad and Hassan are ________.",
      "options": ["Sisters", "Brothers", "Mothers", "Aunts"],
      "correctIndex": 1,
      "speech": "Fuad and Hassan are..."
    },
    {
      "question": "The opposite of 'Old' is...",
      "options": ["Tall", "Young", "Big", "Short"],
      "correctIndex": 1,
      "speech": "The opposite of old is..."
    },
    {
      "question": "Your mother's mother is your...",
      "options": ["Grandmother", "Aunt", "Sister", "Daughter"],
      "correctIndex": 0,
      "speech": "Your mother's mother is your..."
    },
    {
      "question": "I ______ my parents very much.",
      "options": ["Eat", "Love", "Go", "Sleep"],
      "correctIndex": 1,
      "speech": "I... my parents very much."
    },
    {
      "question": "Is your father short? No, he is...",
      "options": ["Small", "Tall", "Happy", "Old"],
      "correctIndex": 1,
      "speech": "No, he is..."
    },
    {
      "question": "A family with many people is a... family",
      "options": ["Small", "Big", "Tall", "Short"],
      "correctIndex": 1,
      "speech": "A family with many people is a... family"
    },
    {
      "question": "My father is ________. (Height)",
      "options": ["Tall", "Old", "Many", "White"],
      "correctIndex": 0,
      "speech": "My father is..."
    },
  ];

  void _speak(String text) async {
    await _tts.speak(text);
  }

  void _checkAnswer(int index) {
    if (_isAnswered) return;
    setState(() {
      _isAnswered = true;
      _selectedAnswerIndex = index;
      if (index == _questions[_currentQuestionIndex]['correctIndex']) {
        _score++;
      } else {
        _wrongAnswers++;
      }
    });
  }

  void _nextQuestion() {
    setState(() {
      if (_currentQuestionIndex < _questions.length - 1) {
        _currentQuestionIndex++;
        _isAnswered = false;
        _selectedAnswerIndex = null;
      } else {
        _saveScoreToHistory(); // ✅ حفظ النتيجة عند الانتهاء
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
        title: const Text("Quiz Completed! 🎉", textAlign: TextAlign.center),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text("✅ Correct: $_score", style: const TextStyle(color: Colors.green, fontSize: 18)),
            Text("❌ Wrong: $_wrongAnswers", style: const TextStyle(color: Colors.red, fontSize: 18)),
            const Divider(),
            Text(
              "Final Score: ${(_score / _questions.length * 100).toInt()}%",
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        actions: [
          Center(
            child: ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                setState(() {
                  _currentQuestionIndex = 0;
                  _score = 0;
                  _wrongAnswers = 0;
                  _isAnswered = false;
                });
              },
              child: const Text("Try Again"),
            ),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    var current = _questions[_currentQuestionIndex];

    return Scaffold(
      backgroundColor: const Color(0xFFF3F5F9),
      appBar: AppBar(
        title: const Text("Family Quiz"),
        backgroundColor: Colors.indigo,
        centerTitle: true,
        elevation: 0,
        actions: [
          // ✅ زر القائمة المنسدلة لعرض السجل
          PopupMenuButton<String>(
            icon: const Icon(Icons.history, color: Colors.white),
            onSelected: (val) {
              if (val == 'clear') _clearHistory();
            },
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            itemBuilder: (context) {
              if (_scoreHistory.isEmpty) {
                return [const PopupMenuItem(enabled: false, child: Text("No scores yet"))];
              }
              return [
                const PopupMenuItem(
                  enabled: false,
                  child: Text("History 🏆", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.indigo)),
                ),
                const PopupMenuDivider(),
                ..._scoreHistory.map((s) => PopupMenuItem(enabled: false, child: Text(s, style: const TextStyle(fontSize: 13)))),
                const PopupMenuDivider(),
                const PopupMenuItem(value: 'clear', child: Text("Clear History", style: TextStyle(color: Colors.grey, fontSize: 12))),
              ];
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
            decoration: const BoxDecoration(
              color: Colors.indigo,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(25),
                bottomRight: Radius.circular(25),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildStatItem("Questions", "${_currentQuestionIndex + 1}/20", Colors.white),
                _buildStatItem("Correct", "$_score", Colors.greenAccent),
                _buildStatItem("Wrong", "$_wrongAnswers", Colors.redAccent),
              ],
            ),
          ),
          
          Expanded(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Card(
                      elevation: 4,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                      child: Padding(
                        padding: const EdgeInsets.all(25),
                        child: Column(
                          children: [
                            Text(
                              current['question'],
                              textAlign: TextAlign.center,
                              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: 20),
                            IconButton(
                              onPressed: () => _speak(current['speech']),
                              icon: const Icon(Icons.volume_up, size: 40, color: Colors.orangeAccent),
                            ),
                            const Text("Listen to question", style: TextStyle(color: Colors.grey)),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 30),
                    ...List.generate(4, (index) {
                      Color btnColor = Colors.white;
                      if (_isAnswered) {
                        if (index == current['correctIndex']) btnColor = Colors.green.shade200;
                        if (_selectedAnswerIndex == index && index != current['correctIndex']) btnColor = Colors.red.shade200;
                      }

                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: SizedBox(
                          width: double.infinity,
                          height: 55,
                          child: ElevatedButton(
                            onPressed: () => _checkAnswer(index),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: btnColor,
                              foregroundColor: Colors.black87,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                              side: BorderSide(color: Colors.grey.shade300),
                              elevation: 0,
                            ),
                            child: Text(current['options'][index], style: const TextStyle(fontSize: 18)),
                          ),
                        ),
                      );
                    }),
                    const SizedBox(height: 20),
                    if (_isAnswered)
                      ElevatedButton.icon(
                        onPressed: _nextQuestion,
                        icon: const Icon(Icons.arrow_forward),
                        label: Text(_currentQuestionIndex == 19 ? "View Result" : "Next Question"),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.indigo,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String label, String value, Color color) {
    return Column(
      children: [
        Text(label, style: const TextStyle(color: Colors.white70, fontSize: 12)),
        Text(value, style: TextStyle(color: color, fontSize: 18, fontWeight: FontWeight.bold)),
      ],
    );
  }
}