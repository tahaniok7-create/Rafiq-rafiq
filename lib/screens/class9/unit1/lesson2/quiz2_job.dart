import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'dart:async';
import 'package:shared_preferences/shared_preferences.dart'; // ✅ إضافة مكتبة التخزين

class Quiz2Job extends StatefulWidget {
  const Quiz2Job({super.key});

  @override
  State<Quiz2Job> createState() => _Quiz2JobState();
}

class _Quiz2JobState extends State<Quiz2Job> {
  final FlutterTts _flutterTts = FlutterTts();
  int _currentQuestionIndex = 0;
  int _score = 0;
  int _wrongAnswers = 0;
  int _streak = 0;
  bool _isFinished = false;
  bool _showTrophy = false;
  List<String> _history = []; // ✅ قائمة لتخزين السجل

  final List<Map<String, dynamic>> _questions = [
    {"q": "I take care of people's teeth. What's my job?", "a": ["Dentist", "Doctor", "Engineer"], "correct": 0},
    {"q": "I help people cross the street and wear a uniform. I am a...", "a": ["Teacher", "Police Officer", "Baker"], "correct": 1},
    {"q": "I work in an office, answer the phone, and type letters. I am a...", "a": ["Secretary", "Architect", "Painter"], "correct": 0},
    {"q": "I work in a hospital and take care of ill people. I am a...", "a": ["Doctor", "Dentist", "Fisherman"], "correct": 0},
    {"q": "Who uses nails, a hammer, and wood?", "a": ["Baker", "Carpenter", "Painter"], "correct": 1},
    {"q": "Who uses flour and water to make bread?", "a": ["Baker", "Teacher", "Doctor"], "correct": 0},
    {"q": "Who works on a plane and wears a uniform?", "a": ["Flight Attendant", "Architect", "Engineer"], "correct": 0},
    {"q": "Who uses a boat and catches fish?", "a": ["Fisherman", "Painter", "Doctor"], "correct": 0},
    {"q": "I work in a classroom with a board and books. I am a...", "a": ["Teacher", "Police Officer", "Baker"], "correct": 0},
    {"q": "Who uses a ladder and brushes?", "a": ["Painter", "Dentist", "Engineer"], "correct": 0},
    {"q": "The restaurant is ......... the bakery.", "a": ["Next to", "Between", "Opposite"], "correct": 0},
    {"q": "The bakery is ......... the school.", "a": ["In front of", "Opposite", "Between"], "correct": 1},
    {"q": "The mosque is ......... the park and the police station.", "a": ["Next to", "In", "Between"], "correct": 2},
    {"q": "There is a car ......... the toy shop.", "a": ["In front of", "Opposite", "Under"], "correct": 0},
    {"q": "......... you live in Sana'a?", "a": ["Do", "Does", "Are"], "correct": 0},
    {"q": "......... your father walk to work?", "a": ["Do", "Does", "Is"], "correct": 1},
    {"q": "......... you got a bicycle?", "a": ["Have", "Has", "Can"], "correct": 0},
    {"q": "......... is your name?", "a": ["Where", "What", "When"], "correct": 1},
    {"q": "......... do you leave home in the morning?", "a": ["Who", "What", "When"], "correct": 2},
    {"q": "......... does your father go to work?", "a": ["How", "Who", "What"], "correct": 0},
  ];

  @override
  void initState() {
    super.initState();
    _setupTts();
    _loadHistory(); // ✅ تحميل السجل عند البدء
  }

  // ✅ دالة تحميل السجل من ذاكرة الجهاز
  Future<void> _loadHistory() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _history = prefs.getStringList('quiz2job_history') ?? [];
    });
  }

  // ✅ دالة حفظ النتيجة بشكل مستقل
  Future<void> _saveScore() async {
    final prefs = await SharedPreferences.getInstance();
    String date = "${DateTime.now().day}/${DateTime.now().month} ${DateTime.now().hour}:${DateTime.now().minute}";
    String record = "Score: $_score/${_questions.length} ($date)";
    _history.insert(0, record);
    await prefs.setStringList('quiz2job_history', _history);
    setState(() {});
  }

  Future<void> _setupTts() async {
    await _flutterTts.setLanguage("en-US");
    await _flutterTts.setSpeechRate(0.45);
    _speakQuestion();
  }

  void _speak(String text) async {
    await _flutterTts.stop();
    await _flutterTts.speak(text);
  }

  void _speakQuestion() {
    _speak(_questions[_currentQuestionIndex]['q']);
  }

  void _answerQuestion(int selectedIndex) {
    bool isCorrect = selectedIndex == _questions[_currentQuestionIndex]['correct'];

    setState(() {
      if (isCorrect) {
        _score++;
        _streak++;
        _speak("Great! That is correct.");
        if (_streak == 4) {
          _showTrophy = true;
          _speak("Unstoppable! You got a trophy!");
          _streak = 0;
          Timer(const Duration(seconds: 3), () {
            setState(() { _showTrophy = false; });
          });
        }
      } else {
        _wrongAnswers++;
        _streak = 0;
        _speak("Don't worry, try the next one!");
      }

      if (_currentQuestionIndex < _questions.length - 1) {
        _currentQuestionIndex++;
        Timer(const Duration(milliseconds: 1500), _speakQuestion);
      } else {
        _isFinished = true;
        _saveScore(); // ✅ حفظ النتيجة عند الانتهاء
        _speak("Amazing work! You have finished the jobs challenge.");
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: const Text("Jobs Mastery Quiz 🌟", style: TextStyle(fontWeight: FontWeight.w900)),
        backgroundColor: Colors.indigo[800],
        centerTitle: true,
        elevation: 10,
        actions: [
          // ✅ إضافة القائمة المنسدلة لعرض السجل في شريط العنوان
          PopupMenuButton<String>(
            icon: const Icon(Icons.history, color: Colors.white),
            tooltip: "Score History",
            onSelected: (value) {},
            itemBuilder: (BuildContext context) {
              if (_history.isEmpty) {
                return [const PopupMenuItem(enabled: false, child: Text("No history yet"))];
              }
              return _history.map((String record) {
                return PopupMenuItem<String>(
                  value: record,
                  child: Text(record, style: const TextStyle(fontSize: 13)),
                );
              }).toList();
            },
          ),
        ],
      ),
      body: Stack(
        children: [
          Column(
            children: [
              _buildStatsBar(),
              LinearProgressIndicator(
                value: (_currentQuestionIndex + 1) / _questions.length,
                backgroundColor: Colors.indigo.withOpacity(0.1),
                valueColor: const AlwaysStoppedAnimation<Color>(Colors.amber),
                minHeight: 10,
              ),
              Expanded(
                child: _isFinished ? _buildResultScreen() : _buildQuizScreen(),
              ),
            ],
          ),
          if (_showTrophy) _buildTrophyOverlay(),
        ],
      ),
    );
  }

  Widget _buildStatsBar() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _statItem(Icons.check_circle, Colors.green, "Correct", _score.toString()),
          _statItem(Icons.cancel, Colors.red, "Wrong", _wrongAnswers.toString()),
          _statItem(Icons.local_fire_department, Colors.orange, "Streak", "$_streak/4"),
        ],
      ),
    );
  }

  Widget _statItem(IconData icon, Color color, String label, String value) {
    return Column(
      children: [
        Icon(icon, color: color, size: 20),
        Text(value, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: color)),
        Text(label, style: const TextStyle(fontSize: 10, color: Colors.grey)),
      ],
    );
  }

  Widget _buildQuizScreen() {
    var currentQuestion = _questions[_currentQuestionIndex];
    return SingleChildScrollView(
      padding: const EdgeInsets.all(25.0),
      child: Column(
        children: [
          const SizedBox(height: 10),
          Text(
            "QUESTION ${_currentQuestionIndex + 1} OF ${_questions.length}",
            style: TextStyle(letterSpacing: 1.5, fontWeight: FontWeight.bold, color: Colors.indigo[300]),
          ),
          const SizedBox(height: 20),
          Card(
            elevation: 12,
            shadowColor: Colors.indigo.withOpacity(0.2),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
            child: Container(
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(25),
                gradient: LinearGradient(colors: [Colors.white, Colors.blue[50]!], begin: Alignment.topLeft),
              ),
              child: Column(
                children: [
                  const Icon(Icons.psychology, size: 45, color: Colors.indigo),
                  const SizedBox(height: 15),
                  Text(
                    currentQuestion['q'],
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, height: 1.4),
                  ),
                  const SizedBox(height: 10),
                  IconButton.filledTonal(
                    onPressed: _speakQuestion,
                    icon: const Icon(Icons.volume_up_rounded),
                  )
                ],
              ),
            ),
          ),
          const SizedBox(height: 30),
          ...List.generate(currentQuestion['a'].length, (index) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 15),
              child: InkWell(
                onTap: () => _answerQuestion(index),
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: Colors.indigo.withOpacity(0.2), width: 2),
                    boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), offset: const Offset(0, 4), blurRadius: 4)],
                  ),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 15,
                        backgroundColor: Colors.indigo[100],
                        child: Text(String.fromCharCode(65 + index), style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                      ),
                      const SizedBox(width: 15),
                      Expanded(
                        child: Text(
                          currentQuestion['a'][index],
                          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                        ),
                      ),
                      const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey),
                    ],
                  ),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildTrophyOverlay() {
    return Container(
      color: Colors.indigo.withOpacity(0.8),
      width: double.infinity,
      height: double.infinity,
      child: const Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.emoji_events, size: 150, color: Colors.amber),
          SizedBox(height: 20),
          Text("FANTASTIC STREAK!", style: TextStyle(color: Colors.white, fontSize: 30, fontWeight: FontWeight.bold)),
          Text("4 Correct Answers in a row!", style: TextStyle(color: Colors.white70, fontSize: 18)),
          SizedBox(height: 30),
          CircularProgressIndicator(color: Colors.white),
        ],
      ),
    );
  }

  Widget _buildResultScreen() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.green[50]),
            child: const Icon(Icons.stars, size: 80, color: Colors.green),
          ),
          const SizedBox(height: 20),
          const Text("Final Results", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          const SizedBox(height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _finalScoreTile("Correct", _score.toString(), Colors.green),
              const SizedBox(width: 20),
              _finalScoreTile("Wrong", _wrongAnswers.toString(), Colors.red),
            ],
          ),
          const SizedBox(height: 40),
          ElevatedButton.icon(
            onPressed: () { setState(() { _isFinished = false; _score = 0; _wrongAnswers = 0; _currentQuestionIndex = 0; _speakQuestion(); }); },
            icon: const Icon(Icons.refresh),
            label: const Text("Restart Challenge"),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.indigo, foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _finalScoreTile(String label, String val, Color col) {
    return Container(
      width: 100,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(color: col.withOpacity(0.1), borderRadius: BorderRadius.circular(15)),
      child: Column(
        children: [
          Text(val, style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold, color: col)),
          Text(label, style: TextStyle(fontSize: 12, color: col)),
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