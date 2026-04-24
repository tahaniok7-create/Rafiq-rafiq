import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Quiz6What extends StatefulWidget {
  const Quiz6What({super.key});

  @override
  State<Quiz6What> createState() => _Quiz6WhatState();
}

class _Quiz6WhatState extends State<Quiz6What> {
  final FlutterTts _tts = FlutterTts();
  int _currentIndex = 0;
  int _correct = 0;
  int _wrong = 0;
  bool _answered = false;
  String? _selectedOption;
  List<String> _history = [];
  int _bestScore = 0;

  // قائمة الـ 20 سؤالاً المستوحاة من محتواك
  final List<Map<String, dynamic>> _questions = [
    {"type": "choice", "q": "Who is the king of the jungle?", "options": ["Lion", "Elephant", "Snake"], "correct": "Lion"},
    {"type": "choice", "q": "I have got a very long neck. Who am I?", "options": ["Giraffe", "Cow", "Owl"], "correct": "Giraffe"},
    {"type": "choice", "q": "I am the biggest animal in the sea.", "options": ["Shark", "Whale", "Penguin"], "correct": "Whale"},
    {"type": "choice", "q": "It can't walk, but it can swim.", "options": ["Bird", "Fish", "Cat"], "correct": "Fish"},
    {"type": "choice", "q": "Which word rhymes with 'Sun'?", "options": ["Run", "She", "Look"], "correct": "Run"},
    {"type": "choice", "q": "Which word rhymes with 'Ball'?", "options": ["Wall", "Book", "Me"], "correct": "Wall"},
    {"type": "choice", "q": "I have got a horn on my nose.", "options": ["Rhino", "Cheetah", "Bat"], "correct": "Rhino"},
    {"type": "choice", "q": "I can fly at night, but I am not a bird.", "options": ["Owl", "Bat", "Falcon"], "correct": "Bat"},
    {"type": "choice", "q": "It hasn't got hands. It can sing.", "options": ["Bird", "Camel", "Snake"], "correct": "Bird"},
    {"type": "choice", "q": "You can ride it and it has 4 legs.", "options": ["Cat", "Camel", "Fish"], "correct": "Camel"},
    {"type": "choice", "q": "I have got many sharp teeth.", "options": ["Shark", "Deer", "Ostrich"], "correct": "Shark"},
    {"type": "choice", "q": "I have got spots and I am very fast.", "options": ["Cheetah", "Cow", "Goat"], "correct": "Cheetah"},
    {"type": "choice", "q": "I give you milk.", "options": ["Cow", "Lion", "Snake"], "correct": "Cow"},
    {"type": "choice", "q": "What colour is 'pgreenfo'?", "options": ["Green", "Red", "Blue"], "correct": "Green"},
    {"type": "choice", "q": "What colour is 'yredz'?", "options": ["Red", "Black", "Yellow"], "correct": "Red"},
    {"type": "spelling", "q": "L _ o n", "correct": "i"},
    {"type": "spelling", "q": "C _ t", "correct": "a"},
    {"type": "listen", "word": "Elephant", "options": ["Elephant", "Giraffe", "Bat"], "correct": "Elephant"},
    {"type": "listen", "word": "Ostrich", "options": ["Owl", "Ostrich", "Falcon"], "correct": "Ostrich"},
    {"type": "choice", "q": "I am a night bird with big eyes.", "options": ["Owl", "Penguin", "Deer"], "correct": "Owl"},
  ];

  @override
  void initState() {
    super.initState();
    _initTts();
    _loadData();
  }

  void _initTts() {
    _tts.setLanguage("en-US");
    _tts.setSpeechRate(0.4);
  }

  Future<void> _loadData() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _history = prefs.getStringList('quiz6_history') ?? [];
      _bestScore = prefs.getInt('quiz6_best') ?? 0;
    });
  }

  Future<void> _saveResult() async {
    final prefs = await SharedPreferences.getInstance();
    String record = "Score: $_correct/20 | ${DateTime.now().day}/${DateTime.now().month}";
    _history.insert(0, record);
    if (_correct > _bestScore) {
      _bestScore = _correct;
      await prefs.setInt('quiz6_best', _bestScore);
    }
    await prefs.setStringList('quiz6_history', _history);
  }

  void _speak(String text) async {
    await _tts.stop();
    await _tts.speak(text);
  }

  void _checkAnswer(String userAns) {
    if (_answered) return;
    setState(() {
      _answered = true;
      _selectedOption = userAns;
      if (userAns.toLowerCase() == _questions[_currentIndex]['correct'].toString().toLowerCase()) {
        _correct++;
        _speak("Excellent! Correct answer.");
      } else {
        _wrong++;
        _speak("Incorrect. The answer is ${_questions[_currentIndex]['correct']}");
      }
    });

    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          if (_currentIndex < _questions.length - 1) {
            _currentIndex++;
            _answered = false;
            _selectedOption = null;
          } else {
            _saveResult();
            _currentIndex++; // لننتقل لشاشة النتائج
          }
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_currentIndex >= _questions.length) return _buildResultScreen();

    var q = _questions[_currentIndex];

    return Scaffold(
      backgroundColor: const Color(0xFFF0F4F8),
      appBar: AppBar(
        title: const Text("Unit 3 Final Test 🏆"),
        backgroundColor: Colors.deepOrange,
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: () => _showHistory(),
          )
        ],
      ),
      body: Column(
        children: [
          _buildHeaderStats(),
          LinearProgressIndicator(
            value: (_currentIndex + 1) / _questions.length,
            backgroundColor: Colors.grey.shade300,
            color: Colors.orange,
            minHeight: 8,
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  _buildQuestionCard(q),
                  const SizedBox(height: 20),
                  _buildOptions(q),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderStats() {
    return Container(
      padding: const EdgeInsets.all(15),
      color: Colors.white,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _statItem("✅ Correct", "$_correct", Colors.green),
          _statItem("📍 Question", "${_currentIndex + 1}/20", Colors.blue),
          _statItem("❌ Wrong", "$_wrong", Colors.red),
        ],
      ),
    );
  }

  Widget _statItem(String label, String value, Color color) {
    return Column(
      children: [
        Text(label, style: TextStyle(color: color, fontWeight: FontWeight.bold)),
        Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
      ],
    );
  }

  Widget _buildQuestionCard(Map<String, dynamic> q) {
    return GestureDetector(
      onTap: () => _speak(q['type'] == 'listen' ? "Listen carefully" : q['q']),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(25),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
        ),
        child: Column(
          children: [
            const Icon(Icons.volume_up, size: 40, color: Colors.deepOrange),
            const SizedBox(height: 15),
            Text(
              q['type'] == 'listen' ? "Listen and Choose 🎧" : q['q'],
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            if (q['type'] == 'listen')
              IconButton(
                icon: const Icon(Icons.play_circle_fill, size: 50, color: Colors.blue),
                onPressed: () => _speak(q['word']),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildOptions(Map<String, dynamic> q) {
    List<String> options = List<String>.from(q['options'] ?? ["a", "e", "i", "o", "u"]);
    return Column(
      children: options.map((opt) {
        bool isCorrect = opt == q['correct'];
        bool isSelected = _selectedOption == opt;

        Color btnColor = Colors.white;
        if (_answered) {
          if (isCorrect) {
            btnColor = Colors.green;
          // ignore: curly_braces_in_flow_control_structures
          } else if (isSelected) btnColor = Colors.red;
        }

        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: SizedBox(
            width: double.infinity,
            height: 60,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: btnColor,
                foregroundColor: _answered && (isCorrect || isSelected) ? Colors.white : Colors.black87,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                elevation: 2,
              ),
              onPressed: () => _checkAnswer(opt),
              child: Text(opt, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildResultScreen() {
    bool isPerfect = _correct == 20;
    return Scaffold(
      backgroundColor: Colors.indigo,
      body: Center(
        child: Container(
          width: 320,
          padding: const EdgeInsets.all(30),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(30)),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              isPerfect 
                ? const Column(children: [
                    Icon(Icons.emoji_events, color: Colors.orange, size: 100),
                    Text("Perfect Score! 🏆", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.orange))
                  ])
                : const Icon(Icons.stars, color: Colors.blue, size: 80),
              const SizedBox(height: 20),
              const Text("Quiz Completed!", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              Text("$_correct / 20", style: const TextStyle(fontSize: 45, fontWeight: FontWeight.w900, color: Colors.indigo)),
              Text("Best Score: $_bestScore", style: const TextStyle(color: Colors.grey)),
              const SizedBox(height: 30),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.green, minimumSize: const Size(double.infinity, 50)),
                icon: const Icon(Icons.replay),
                label: const Text("Restart Quiz"),
                onPressed: () => setState(() {
                  _currentIndex = 0; _correct = 0; _wrong = 0; _answered = false; _selectedOption = null;
                }),
              ),
              const SizedBox(height: 10),
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Exit to Lessons", style: TextStyle(color: Colors.red)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showHistory() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(25))),
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text("Your History 📊", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const Divider(),
            Expanded(
              child: _history.isEmpty 
                ? const Center(child: Text("No attempts yet"))
                : ListView.builder(
                    itemCount: _history.length,
                    itemBuilder: (context, i) => ListTile(
                      leading: const Icon(Icons.grade, color: Colors.orange),
                      title: Text(_history[i]),
                    ),
                  ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _tts.stop();
    super.dispose();
  }
}