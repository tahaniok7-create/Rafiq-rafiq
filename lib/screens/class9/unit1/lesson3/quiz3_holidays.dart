import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'dart:async';

class Quiz3Holidays extends StatefulWidget {
  const Quiz3Holidays({super.key});

  @override
  State<Quiz3Holidays> createState() => _Quiz3HolidaysState();
}

class _Quiz3HolidaysState extends State<Quiz3Holidays> {
  final FlutterTts _flutterTts = FlutterTts();
  int _currentIndex = 0;
  int _score = 0;
  int _wrong = 0;
  int _streak = 0;
  bool _isFinished = false;
  bool _showMilestone = false;
  int? _selectedAnswerIndex; 
  bool _hasAnswered = false; 

  // قائمة لتخزين سجل الدرجات
  final List<String> _history = [];

  final List<Map<String, dynamic>> _questions = [
    {"q": "Where did Mr. Al-Sabri and his family go?", "a": ["Sana'a", "London", "Cairo"], "correct": 1},
    {"q": "How did they travel to London?", "a": ["By Ship", "By Bus", "By Plane"], "correct": 2},
    {"q": "What did they see in London?", "a": ["Big Ben", "The Pyramids", "Great Wall"], "correct": 0},
    {"q": "Aisha went to a village by the sea. What did she do?", "a": ["Climbing", "Swimming and fishing", "Cooking"], "correct": 1},
    {"q": "Who did Asma and Fuad help at home?", "a": ["Their mother", "Their friend", "Their uncle"], "correct": 0},
    {"q": "Asma and Fuad bought meat and ....... from the market.", "a": ["Fruit", "Vegetables", "Milk"], "correct": 1},
    {"q": "Yesterday morning, Mrs. White went .......", "a": ["Shopping", "Camping", "Running"], "correct": 0},
    {"q": "What is the past tense of 'Go'?", "a": ["Went", "Goed", "Gone"], "correct": 0},
    {"q": "What is the past tense of 'Eat'?", "a": ["Ate", "Eated", "Eating"], "correct": 0},
    {"q": "What is the past tense of 'See'?", "a": ["Seed", "Saw", "Seen"], "correct": 1},
    {"q": "The opposite of 'Cheap' is .......", "a": ["Easy", "Expensive", "Small"], "correct": 1},
    {"q": "The opposite of 'Boring' is .......", "a": ["Sad", "Old", "Interesting"], "correct": 2},
    {"q": "I stayed at home ....... I helped my mother.", "a": ["because", "so", "but"], "correct": 0},
    {"q": "He was hungry, ....... he ate a sandwich.", "a": ["but", "or", "so"], "correct": 2},
    {"q": "Did you go to the park? - No, I .......", "a": ["don't", "didn't", "wasn't"], "correct": 1},
    {"q": "Where did you ....... on your holiday?", "a": ["go", "went", "going"], "correct": 0},
    {"q": "I ....... my friend yesterday.", "a": ["visit", "visited", "visiting"], "correct": 1},
    {"q": "Who ....... you see at the museum?", "a": ["did", "do", "does"], "correct": 0},
    {"q": "It was a ....... holiday! I was very happy.", "a": ["terrible", "bad", "wonderful"], "correct": 2},
    {"q": "Mrs. White bought a present ....... she went home.", "a": ["then", "but", "so"], "correct": 0},
  ];

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() async {
    await _flutterTts.setLanguage("en-US");
    await _flutterTts.setSpeechRate(0.45);
    _speakQuestion();
  }

  void _speakQuestion() {
    _flutterTts.speak(_questions[_currentIndex]['q']);
  }

  void _handleAnswer(int index) {
    if (_hasAnswered) return; 

    bool isCorrect = index == _questions[_currentIndex]['correct'];
    setState(() {
      _selectedAnswerIndex = index;
      _hasAnswered = true;
      if (isCorrect) {
        _score++;
        _streak++;
        _flutterTts.speak("Correct!");
      } else {
        _wrong++;
        _streak = 0;
        _flutterTts.speak("Wrong answer.");
      }
    });
  }

  void _nextQuestion() {
    setState(() {
      if (_streak == 4) {
        _showMilestone = true;
        _streak = 0;
        Timer(const Duration(seconds: 2), () => setState(() => _showMilestone = false));
      }

      if (_currentIndex < _questions.length - 1) {
        _currentIndex++;
        _selectedAnswerIndex = null;
        _hasAnswered = false;
        _speakQuestion(); 
      } else {
        // عند انتهاء الامتحان، نقوم بتخزين النتيجة في القائمة
        _history.add("Attempt ${_history.length + 1}: Score $_score/${_questions.length}");
        _isFinished = true;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: const Text("Unit 1: Holiday Quiz ✈️", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.teal[800],
        elevation: 0,
        centerTitle: true,
        // إضافة زر القائمة المنسدلة في الـ AppBar
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.history, color: Colors.white),
            tooltip: "Show History",
            onSelected: (value) {},
            itemBuilder: (BuildContext context) {
              if (_history.isEmpty) {
                return [
                  const PopupMenuItem(
                    enabled: false,
                    child: Text("No scores recorded yet"),
                  )
                ];
              }
              return _history.map((String result) {
                return PopupMenuItem<String>(
                  value: result,
                  child: Text(result, style: const TextStyle(fontSize: 14)),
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
              _buildStatsCard(),
              _buildProgressIndicator(),
              Expanded(child: _isFinished ? _buildResult() : _buildQuizBody()),
            ],
          ),
          if (_showMilestone) _buildMilestoneOverlay(),
        ],
      ),
    );
  }

  Widget _buildStatsCard() {
    return Container(
      margin: const EdgeInsets.all(15),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _statIcon(Icons.check_circle, Colors.green, "$_score"),
          _statIcon(Icons.cancel, Colors.red, "$_wrong"),
          _statIcon(Icons.bolt, Colors.orange, "$_streak/4"),
        ],
      ),
    );
  }

  Widget _statIcon(IconData icon, Color color, String val) {
    return Row(children: [Icon(icon, color: color), const SizedBox(width: 5), Text(val, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold))]);
  }

  Widget _buildProgressIndicator() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: LinearProgressIndicator(
        value: (_currentIndex + 1) / _questions.length,
        backgroundColor: Colors.teal.withOpacity(0.1),
        valueColor: AlwaysStoppedAnimation<Color>(Colors.teal[600]!),
        minHeight: 6,
      ),
    );
  }

  Widget _buildQuizBody() {
    var q = _questions[_currentIndex];
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.teal[50],
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.teal.shade200),
            ),
            child: Text(
              "Question ${_currentIndex + 1} of ${_questions.length}",
              style: TextStyle(
                color: Colors.teal[800],
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),
          const SizedBox(height: 15),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(25),
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: [Colors.teal[700]!, Colors.teal[500]!]),
              borderRadius: BorderRadius.circular(25),
            ),
            child: Text(
              q['q'],
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 25),
          ...List.generate(q['a'].length, (i) {
            Color btnColor = Colors.white;
            if (_hasAnswered) {
              if (i == q['correct']) btnColor = Colors.green[100]!;
              if (_selectedAnswerIndex == i && i != q['correct']) btnColor = Colors.red[100]!;
            }

            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: ElevatedButton(
                onPressed: () => _handleAnswer(i),
                style: ElevatedButton.styleFrom(
                  backgroundColor: btnColor,
                  foregroundColor: Colors.teal[900],
                  minimumSize: const Size(double.infinity, 55),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                    side: BorderSide(
                      color: _selectedAnswerIndex == i ? Colors.teal : Colors.transparent,
                      width: 2,
                    ),
                  ),
                ),
                child: Text(q['a'][i], style: const TextStyle(fontSize: 17)),
              ),
            );
          }),
          const Spacer(),
          if (_hasAnswered)
            ElevatedButton.icon(
              onPressed: _nextQuestion,
              icon: const Text("Next Question", style: TextStyle(fontSize: 18, color: Colors.white)),
              label: const Icon(Icons.arrow_forward, color: Colors.white),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange[700],
                minimumSize: const Size(double.infinity, 60),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildMilestoneOverlay() {
    return Container(
      color: Colors.teal.withOpacity(0.9),
      alignment: Alignment.center,
      child: const Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.emoji_events, color: Colors.amber, size: 120),
          Text("AMAZING!", style: TextStyle(color: Colors.white, fontSize: 30, fontWeight: FontWeight.bold)),
          Text("4 in a row! You are a star!", style: TextStyle(color: Colors.white70, fontSize: 18)),
        ],
      ),
    );
  }

  Widget _buildResult() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.star, size: 80, color: Colors.amber),
          const Text("Quiz Completed!", style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Text("Your Score: $_score / ${_questions.length}", style: const TextStyle(fontSize: 22, color: Colors.teal)),
          const SizedBox(height: 30),
          ElevatedButton(
            onPressed: () => setState(() { 
              _currentIndex = 0; 
              _score = 0; 
              _wrong = 0; 
              _streak = 0;
              _isFinished = false; 
              _hasAnswered = false; 
              _selectedAnswerIndex = null;
              _speakQuestion(); 
            }),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.teal[800], padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15)),
            child: const Text("Play Again", style: TextStyle(color: Colors.white)),
          ),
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