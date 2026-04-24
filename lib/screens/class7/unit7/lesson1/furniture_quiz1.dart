import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class FurnitureQuiz1 extends StatefulWidget {
  const FurnitureQuiz1({super.key});

  @override
  State<FurnitureQuiz1> createState() => _FurnitureQuiz1State();
}

class _FurnitureQuiz1State extends State<FurnitureQuiz1> {
  final FlutterTts _flutterTts = FlutterTts();
  int _currentIndex = 0;
  int _score = 0;
  int _wrongAnswers = 0;
  bool _isAnswered = false;
  int? _selectedAnswerIndex;

  final List<Map<String, dynamic>> _questions = [
    {"q": "What is this? 🪑", "options": ["Table", "Chair", "Bed", "Desk"], "correct": 1},
    {"q": "Where do you sleep? 🛏️", "options": ["Sofa", "Shelf", "Bed", "Mirror"], "correct": 2},
    {"q": "A very tall building is a...", "options": ["House", "Skyscraper", "Garage", "Gym"], "correct": 1},
    {"q": "You find many books in the...", "options": ["Hospital", "Factory", "Library", "Bank"], "correct": 2},
    {"q": "What is this? 🛋️", "options": ["Armchair", "Sofa", "Rug", "Curtain"], "correct": 1},
    {"q": "Where do doctors work? 🏥", "options": ["School", "Mall", "Hospital", "Cinema"], "correct": 2},
    {"q": "What do you use to work on? 💻", "options": ["Cradle", "Desk", "Bench", "Stool"], "correct": 1},
    {"q": "A place to keep cars: 🚗", "options": ["Garage", "Villa", "Castle", "Bank"], "correct": 0},
    {"q": "What is this? 🪞", "options": ["Window", "Mirror", "Door", "Wall"], "correct": 1},
    {"q": "A place to pray for Muslims: 🕌", "options": ["Church", "Mosque", "Museum", "Stadium"], "correct": 1},
    {"q": "You keep clothes in a...", "options": ["Cabinet", "Wardrobe", "Drawer", "Shelf"], "correct": 1},
    {"q": "What is this? 💡", "options": ["Clock", "Lamp", "Safe", "Rug"], "correct": 1},
    {"q": "A building where products are made:", "options": ["Store", "Factory", "Mall", "Bank"], "correct": 1},
    {"q": "Where do you watch movies? 🎬", "options": ["Gym", "Cinema", "Museum", "Hotel"], "correct": 1},
    {"q": "What is this? ⏰", "options": ["Watch", "Clock", "Phone", "Timer"], "correct": 1},
    {"q": "A large, expensive house: 🏡", "options": ["Flat", "Apartment", "Villa", "Hut"], "correct": 2},
    {"q": "You sit on it in the garden: 🪵", "options": ["Bench", "Bed", "Desk", "Sink"], "correct": 0},
    {"q": "A place to save money: 🏦", "options": ["Library", "Bank", "School", "Store"], "correct": 1},
    {"q": "What is this? 📚", "options": ["Bookshelf", "Table", "Drawer", "Safe"], "correct": 0},
    {"q": "A place for sports: 🏟️", "options": ["Cinema", "Stadium", "Library", "Museum"], "correct": 1},
  ];

  @override
  void dispose() {
    _flutterTts.stop(); // إيقاف النطق عند الخروج من الصفحة
    super.dispose();
  }

  void _speakQuestionOnly(String text) async {
    await _flutterTts.stop();
    await _flutterTts.setLanguage("en-US");
    await _flutterTts.setSpeechRate(0.5);
    await _flutterTts.speak(text);
  }

  void _checkAnswer(int index) async {
    if (_isAnswered) return;
    await _flutterTts.stop(); // إيقاف النطق فور النقر على خيار

    setState(() {
      _isAnswered = true;
      _selectedAnswerIndex = index;
      if (index == _questions[_currentIndex]['correct']) {
        _score++;
      } else {
        _wrongAnswers++;
      }
    });
  }

  void _nextQuestion() {
    setState(() {
      if (_currentIndex < _questions.length - 1) {
        _currentIndex++;
        _isAnswered = false;
        _selectedAnswerIndex = null;
      } else {
        _saveResult(); // حفظ النتيجة تلقائياً قبل عرض الحوار النهائي
        _showFinalResult();
      }
    });
  }

  // دالة حفظ النتيجة في SharedPreferences
  Future<void> _saveResult() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> history = prefs.getStringList('furniture_quiz_history') ?? [];
    
    Map<String, dynamic> result = {
      'score': _score,
      'total': _questions.length,
      'date': DateTime.now().toString().substring(0, 16) // التاريخ والوقت
    };
    
    history.add(jsonEncode(result));
    await prefs.setStringList('furniture_quiz_history', history);
  }

  // عرض سجل الدرجات في BottomSheet
  void _showHistory() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> historyStrings = prefs.getStringList('furniture_quiz_history') ?? [];
    List<Map<String, dynamic>> history = historyStrings
        .map((item) => jsonDecode(item) as Map<String, dynamic>)
        .toList()
        .reversed // عرض الأحدث أولاً
        .toList();

    if (!mounted) return;

    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(25))),
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Score History 📈", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                IconButton(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.close))
              ],
            ),
            const Divider(),
            Expanded(
              child: history.isEmpty 
                ? const Center(child: Text("No scores saved yet."))
                : ListView.builder(
                    itemCount: history.length,
                    itemBuilder: (context, index) {
                      final item = history[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        child: ListTile(
                          leading: const CircleAvatar(backgroundColor: Color(0xFF0984E3), child: Icon(Icons.stars, color: Colors.white)),
                          title: Text("Score: ${item['score']} / ${item['total']}", style: const TextStyle(fontWeight: FontWeight.bold)),
                          subtitle: Text("Date: ${item['date']}"),
                        ),
                      );
                    },
                  ),
            ),
          ],
        ),
      ),
    );
  }

  void _showFinalResult() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text("Quiz Completed! 🎉", textAlign: TextAlign.center),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text("Correct: $_score ✅", style: const TextStyle(color: Colors.green, fontSize: 18)),
            Text("Wrong: $_wrongAnswers ❌", style: const TextStyle(color: Colors.red, fontSize: 18)),
            const SizedBox(height: 10),
            const Text("Your score has been saved to history.", style: TextStyle(fontSize: 12, color: Colors.grey)),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              _flutterTts.stop();
              Navigator.pop(context); 
              Navigator.pop(context); 
            }, 
            child: const Text("Exit", style: TextStyle(color: Colors.grey))
          ),
          ElevatedButton(
            onPressed: () { Navigator.pop(context); _resetQuiz(); },
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF0984E3)),
            child: const Text("Restart", style: TextStyle(color: Colors.white))
          ),
        ],
      ),
    );
  }

  void _resetQuiz() {
    setState(() {
      _currentIndex = 0; _score = 0; _wrongAnswers = 0; _isAnswered = false; _selectedAnswerIndex = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final currentQuestion = _questions[_currentIndex];

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F7),
      appBar: AppBar(
        title: const Text("Furniture Quiz"),
        backgroundColor: const Color(0xFF0984E3),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.history_rounded), 
            onPressed: _showHistory,
            tooltip: "View History",
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            _buildStatBox(),
            const SizedBox(height: 30),
            
            GestureDetector(
              onTap: () => _speakQuestionOnly(currentQuestion['q']),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(25),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 10)],
                ),
                child: Column(
                  children: [
                    const Icon(Icons.volume_up, color: Color(0xFF0984E3), size: 30),
                    const SizedBox(height: 12),
                    Text(
                      currentQuestion['q'],
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 30),

            Expanded(
              child: ListView.builder(
                itemCount: currentQuestion['options'].length,
                itemBuilder: (context, index) => _buildOption(index, currentQuestion),
              ),
            ),

            if (_isAnswered)
              Padding(
                padding: const EdgeInsets.only(top: 10),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF0984E3),
                    minimumSize: const Size(double.infinity, 55),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  ),
                  onPressed: _nextQuestion,
                  child: Text(
                    _currentIndex == _questions.length - 1 ? "View Result" : "Next Question",
                    style: const TextStyle(color: Colors.white, fontSize: 18),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatBox() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _statItem("Question", "${_currentIndex + 1}/20", Colors.blue),
        _statItem("Correct", "$_score", Colors.green),
        _statItem("Wrong", "$_wrongAnswers", Colors.red),
      ],
    );
  }

  Widget _statItem(String label, String value, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
      decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(15)),
      child: Column(children: [Text(label, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 12)), Text(value, style: TextStyle(color: color, fontSize: 18, fontWeight: FontWeight.bold))]),
    );
  }

  Widget _buildOption(int index, Map<String, dynamic> question) {
    Color cardColor = Colors.white;
    Color textColor = Colors.black87;

    if (_isAnswered) {
      if (index == question['correct']) {
        cardColor = Colors.green.shade400;
        textColor = Colors.white;
      } else if (_selectedAnswerIndex == index) {
        cardColor = Colors.red.shade400;
        textColor = Colors.white;
      }
    }

    return GestureDetector(
      onTap: () => _checkAnswer(index),
      child: Container(
        margin: const EdgeInsets.only(bottom: 15),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: Colors.grey.shade200),
          boxShadow: [
            if (!_isAnswered) const BoxShadow(color: Colors.black, blurRadius: 5, offset: Offset(0, 2))
          ]
        ),
        child: Text(
          question['options'][index],
          style: TextStyle(fontSize: 18, color: textColor, fontWeight: FontWeight.w500),
        ),
      ),
    );
  }
}