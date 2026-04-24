import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TomQuiz7 extends StatefulWidget {
  const TomQuiz7({super.key});

  @override
  State<TomQuiz7> createState() => _TomQuiz7State();
}

class _TomQuiz7State extends State<TomQuiz7> with SingleTickerProviderStateMixin {
  final FlutterTts _flutterTts = FlutterTts();
  int _currentIndex = 0;
  int _correctAnswers = 0;
  int _wrongAnswers = 0;
  bool _isAnswered = false;
  int? _selectedAnswerIndex;
  List<String> _scoreHistory = [];

  final List<Map<String, dynamic>> _questions = [
    {"q": "Where was Tom's bicycle?", "a": ["In the shop", "Next to the window", "In the garden"], "c": 1},
    {"q": "Who found the bicycle yesterday?", "a": ["Anne", "Bill", "Tom"], "c": 2},
    {"q": "Was Bill thirsty?", "a": ["No, he wasn't", "Yes, he was", "He was hungry"], "c": 1},
    {"q": "What did Anne drink?", "a": ["Water", "7-up", "Orange juice"], "c": 1},
    {"q": "Tom ..... his bicycle yesterday.", "a": ["find", "finds", "found"], "c": 2},
    {"q": "Bill put the bicycle next to the ......", "a": ["Wall", "Shop", "Window"], "c": 0},
    {"q": "The opposite of 'Happy' is ......", "a": ["Thirsty", "Sad", "Hungry"], "c": 1},
    {"q": "Where was the 7-up?", "a": ["Outside", "Inside the house", "In the shop"], "c": 1},
    {"q": "Is 'Bicycle' a noun or a verb?", "a": ["Noun", "Verb", "Adjective"], "c": 0},
    {"q": "Anne had a 7-up. 'Had' is the past of ......", "a": ["Has", "Drink", "Go"], "c": 0},
    {"q": "Bill was in the ......", "a": ["School", "Garden", "Shop"], "c": 2},
    {"q": "Tom looked ..... his bicycle.", "a": ["at", "for", "on"], "c": 1},
    {"q": "Did Bill throw the bicycle?", "a": ["Yes, he did", "No, he didn't", "He found it"], "c": 0},
    {"q": "The word 'Thirsty' means we need ......", "a": ["Food", "Sleep", "Water"], "c": 2},
    {"q": "..... has got my bicycle?", "a": ["What", "Who", "Where"], "c": 1},
    {"q": "Orange juice is a ......", "a": ["Drink", "Fruit", "Subject"], "c": 0},
    {"q": "Where did Bill leave the bicycle?", "a": ["Next to the wall", "In the house", "At school"], "c": 0},
    {"q": "Was the story about Tom and Bill?", "a": ["Yes", "No", "Only Tom"], "c": 0},
    {"q": "The past of 'Go' is ......", "a": ["Goed", "Gone", "Went"], "c": 2},
    {"q": "Tom was ..... when he found his bike.", "a": ["Sad", "Happy", "Thirsty"], "c": 1},
  ];

  @override
  void initState() {
    super.initState();
    _loadHistory();
    _speakQuestion();
  }

  Future<void> _loadHistory() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _scoreHistory = prefs.getStringList('tom_quiz_scores') ?? [];
    });
  }

  Future<void> _saveScore() async {
    final prefs = await SharedPreferences.getInstance();
    String record = "Score: $_correctAnswers/20 | ${DateTime.now().day}/${DateTime.now().month} ${DateTime.now().hour}:${DateTime.now().minute}";
    _scoreHistory.insert(0, record);
    await prefs.setStringList('tom_quiz_scores', _scoreHistory);
  }

  void _speakQuestion() async {
    await _flutterTts.stop();
    await _flutterTts.setPitch(1.1);
    await _flutterTts.speak(_questions[_currentIndex]['q']);
  }

  void _checkAnswer(int index) {
    if (_isAnswered) return;
    setState(() {
      _isAnswered = true;
      _selectedAnswerIndex = index;
      if (index == _questions[_currentIndex]['c']) {
        _correctAnswers++;
      } else {
        _wrongAnswers++;
      }
    });
  }

  void _nextQuestion() {
    if (_currentIndex < _questions.length - 1) {
      setState(() {
        _currentIndex++;
        _isAnswered = false;
        _selectedAnswerIndex = null;
      });
      _speakQuestion();
    } else {
      _saveScore();
      _showResultDialog();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text("Mastery Quiz", style: TextStyle(fontWeight: FontWeight.w900, color: Colors.white)),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.insights_rounded, size: 28, color: Colors.cyanAccent),
            onPressed: _showHistory,
          ),
        ],
      ),
      body: Container(
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF0F172A), Color.fromARGB(255, 134, 169, 227)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              _buildProgressHeader(),
              // إضافة التمرير هنا يحل مشكلة الشريط الأصفر والأسود
              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  child: Column(
                    children: [
                      _buildQuestionCard(),
                      const SizedBox(height: 25),
                      ...List.generate(
                        _questions[_currentIndex]['a'].length,
                        (index) => _buildModernOption(index),
                      ),
                    ],
                  ),
                ),
              ),
              _buildBottomControls(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProgressHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 10, 20, 10),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _badge("CORRECT", "$_correctAnswers", Colors.greenAccent),
              Text("${_currentIndex + 1} / 20", 
                  style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
              _badge("WRONG", "$_wrongAnswers", Colors.redAccent),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: (_currentIndex + 1) / 20,
              minHeight: 6,
              backgroundColor: Colors.white10,
              valueColor: const AlwaysStoppedAnimation<Color>(Colors.cyanAccent),
            ),
          ),
        ],
      ),
    );
  }

  Widget _badge(String label, String value, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Text(value, style: TextStyle(color: color, fontSize: 16, fontWeight: FontWeight.w900)),
        ],
      ),
    );
  }

  Widget _buildQuestionCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        children: [
          IconButton(
            onPressed: _speakQuestion,
            icon: const Icon(Icons.volume_up_rounded, color: Colors.cyanAccent, size: 30),
          ),
          const SizedBox(height: 10),
          Text(
            _questions[_currentIndex]['q'],
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }

  Widget _buildModernOption(int index) {
    bool isCorrect = index == _questions[_currentIndex]['c'];
    bool isSelected = _selectedAnswerIndex == index;
    Color border = Colors.white12;
    Color bg = Colors.white.withOpacity(0.05);

    if (_isAnswered) {
      if (isCorrect) {
        border = Colors.greenAccent;
        bg = Colors.greenAccent.withOpacity(0.1);
      } else if (isSelected) {
        border = Colors.redAccent;
        bg = Colors.redAccent.withOpacity(0.1);
      }
    }

    return GestureDetector(
      onTap: () => _checkAnswer(index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: border, width: 2),
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 14,
              backgroundColor: Colors.white10,
              child: Text(String.fromCharCode(65 + index), 
                  style: const TextStyle(color: Colors.cyanAccent, fontSize: 12, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(width: 15),
            Expanded(child: Text(_questions[_currentIndex]['a'][index], style: const TextStyle(color: Colors.white, fontSize: 16))),
            if (_isAnswered && isCorrect) const Icon(Icons.check_circle_rounded, color: Colors.greenAccent),
            if (_isAnswered && isSelected && !isCorrect) const Icon(Icons.cancel_rounded, color: Colors.redAccent),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomControls() {
    return Container(
      padding: const EdgeInsets.all(20),
      child: ElevatedButton(
        onPressed: _isAnswered ? _nextQuestion : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.cyanAccent,
          disabledBackgroundColor: Colors.white10,
          minimumSize: const Size(double.infinity, 55),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        ),
        child: Text(
          _currentIndex == 19 ? "FINISH" : "NEXT",
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF0F172A)),
        ),
      ),
    );
  }

  void _showResultDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1E293B),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.emoji_events_rounded, size: 70, color: Colors.cyanAccent),
            const SizedBox(height: 15),
            const Text("Quiz Finished!", style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Text("Score: $_correctAnswers / 20", style: const TextStyle(color: Colors.white70, fontSize: 18)),
            const SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.cyanAccent),
              onPressed: () { Navigator.pop(context); setState(() { _currentIndex = 0; _correctAnswers = 0; _wrongAnswers = 0; _isAnswered = false; }); _speakQuestion(); },
              child: const Text("RETRY", style: TextStyle(color: Color(0xFF0F172A))),
            )
          ],
        ),
      ),
    );
  }

  void _showHistory() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF0F172A),
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text("History", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
            const Divider(color: Colors.white10),
            Expanded(
              child: ListView.builder(
                itemCount: _scoreHistory.length,
                itemBuilder: (context, index) => ListTile(
                  leading: const Icon(Icons.stars, color: Colors.cyanAccent),
                  title: Text(_scoreHistory[index], style: const TextStyle(color: Colors.white70)),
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
    _flutterTts.stop();
    super.dispose();
  }
}