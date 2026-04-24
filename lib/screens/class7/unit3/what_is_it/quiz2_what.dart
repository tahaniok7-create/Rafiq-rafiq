import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:shared_preferences/shared_preferences.dart'; // ✅ إضافة مكتبة التخزين

class Quiz2What extends StatefulWidget {
  const Quiz2What({super.key});

  @override
  State<Quiz2What> createState() => _Quiz2WhatState();
}

class _Quiz2WhatState extends State<Quiz2What> {
  final FlutterTts _tts = FlutterTts();
  int _currentIndex = 0;
  int _correct = 0;
  int _wrong = 0;
  bool _answered = false;
  String? _selectedOption;
  final TextEditingController _spellingController = TextEditingController();
  List<String> _scoreHistory = []; // ✅ قائمة لتخزين السجل

  final List<Map<String, dynamic>> _questions = [
    {"type": "choice", "q": "This is my pen. It is ...", "options": ["mine", "yours", "hers"], "correct": "mine"},
    {"type": "choice", "q": "Is this your bag? Yes, it is ...", "options": ["my", "mine", "yours"], "correct": "mine"},
    {"type": "choice", "q": "The cat is washing ... paws.", "options": ["its", "it is", "his"], "correct": "its"},
    {"type": "choice", "q": "They have a car. The car is ...", "options": ["their", "theirs", "them"], "correct": "theirs"},
    {"type": "choice", "q": "She has a new dress. It is ...", "options": ["hers", "her", "his"], "correct": "hers"},
    {"type": "choice", "q": "We bought this house. It is ...", "options": ["our", "ours", "us"], "correct": "ours"},
    {"type": "choice", "q": "That is his phone. The phone is ...", "options": ["his", "him", "he"], "correct": "his"},
    {"type": "choice", "q": "Whose book is this? It's ... (Sarah's)", "options": ["hers", "his", "mine"], "correct": "hers"},
    {"type": "choice", "q": "This is ... classroom. (belong to us)", "options": ["ours", "our", "we"], "correct": "our"},
    {"type": "choice", "q": "I like ... new shoes.", "options": ["your", "yours", "you"], "correct": "your"},
    {"type": "listen", "word": "Mine", "options": ["My", "Mine", "Me"], "correct": "Mine"},
    {"type": "listen", "word": "Theirs", "options": ["There", "Theirs", "Their"], "correct": "Theirs"},
    {"type": "listen", "word": "Ours", "options": ["Ours", "Our", "Us"], "correct": "Ours"},
    {"type": "listen", "word": "Whose", "options": ["Who", "Whose", "How"], "correct": "Whose"},
    {"type": "spelling", "q": "M _ n e", "correct": "i"},
    {"type": "spelling", "q": "Y o u _ s", "correct": "r"},
    {"type": "spelling", "q": "H e _ s", "correct": "r"},
    {"type": "spelling", "q": "T h e _ r s", "correct": "i"},
    {"type": "spelling", "q": "O u _ s", "correct": "r"},
    {"type": "spelling", "q": "I _ s", "correct": "t"},
  ];

  @override
  void initState() {
    super.initState();
    _tts.setLanguage("en-US");
    _tts.setSpeechRate(0.4);
    _loadScoreHistory(); // ✅ تحميل السجل عند فتح الصفحة
  }

  // ✅ وظائف إدارة البيانات المحلية
  Future<void> _loadScoreHistory() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _scoreHistory = prefs.getStringList('quiz2_ownership_history') ?? [];
    });
  }

  Future<void> _saveCurrentScore() async {
    final prefs = await SharedPreferences.getInstance();
    String date = "${DateTime.now().day}/${DateTime.now().month} ${DateTime.now().hour}:${DateTime.now().minute}";
    _scoreHistory.insert(0, "Score: $_correct/20 | $date");
    if (_scoreHistory.length > 10) _scoreHistory = _scoreHistory.sublist(0, 10); // حفظ آخر 10 فقط
    await prefs.setStringList('quiz2_ownership_history', _scoreHistory);
    setState(() {});
  }

  Future<void> _clearHistory() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('quiz2_ownership_history');
    setState(() => _scoreHistory = []);
  }

  void _speak(String text) async {
    await _tts.stop();
    await _tts.speak(text);
  }

  void _onSpeakerPressed() {
    var q = _questions[_currentIndex];
    if (q['type'] == 'listen') {
      _speak(q['word']);
    } else {
      _speak(q['q'].toString().replaceAll("...", "blank"));
    }
  }

  void _checkAnswer(String userAns) {
    if (_answered) return;
    setState(() {
      _answered = true;
      _selectedOption = userAns.trim().toLowerCase();
      String correct = _questions[_currentIndex]['correct'].toString().toLowerCase();

      if (_selectedOption == correct) {
        _correct++;
        _speak("Excellent! Well done.");
      } else {
        _wrong++;
        _speak("Not quite. The correct answer is $correct");
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_currentIndex >= _questions.length) {
      return _buildResultScreen();
    }

    var q = _questions[_currentIndex];

    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FF),
      appBar: AppBar(
        title: const Text("Ownership Quiz 🏆", style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.indigoAccent,
        elevation: 0,
        actions: [
          // ✅ زر القائمة المنسدلة للسجل
          PopupMenuButton<String>(
            icon: const Icon(Icons.history),
            tooltip: "History",
            onSelected: (val) { if (val == 'clear') _clearHistory(); },
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            itemBuilder: (context) {
              if (_scoreHistory.isEmpty) {
                return [const PopupMenuItem(enabled: false, child: Text("No records yet 📭"))];
              }
              return [
                const PopupMenuItem(enabled: false, child: Text("My Records 🏅", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.indigo))),
                const PopupMenuDivider(),
                ..._scoreHistory.map((h) => PopupMenuItem(enabled: false, child: Text(h, style: const TextStyle(fontSize: 13)))),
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
            value: (_currentIndex + 1) / _questions.length,
            backgroundColor: Colors.indigo.withOpacity(0.1),
            color: Colors.orangeAccent,
            minHeight: 8,
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  _buildQuestionCard(q),
                  const SizedBox(height: 25),
                  _buildInteractionArea(q),
                ],
              ),
            ),
          ),
          if (_answered) _buildNextButton(),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildScoreBoard() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20),
      decoration: const BoxDecoration(
        color: Colors.indigoAccent,
        borderRadius: BorderRadius.only(bottomLeft: Radius.circular(30), bottomRight: Radius.circular(30)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _scoreItem("✅ Correct", _correct, Colors.greenAccent),
          _scoreItem("📍 Question", "${_currentIndex + 1}/20", Colors.white),
          _scoreItem("❌ Wrong", _wrong, Colors.redAccent),
        ],
      ),
    );
  }

  Widget _scoreItem(String label, dynamic value, Color color) {
    return Column(
      children: [
        Text(label, style: const TextStyle(color: Colors.white70, fontSize: 14)),
        Text("$value", style: TextStyle(color: color, fontSize: 20, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildQuestionCard(Map<String, dynamic> q) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [BoxShadow(color: Colors.indigo.withOpacity(0.1), blurRadius: 20, offset: const Offset(0, 10))],
      ),
      child: Column(
        children: [
          CircleAvatar(
            radius: 35,
            backgroundColor: Colors.indigo.withOpacity(0.1),
            child: IconButton(
              icon: const Icon(Icons.volume_up, size: 35, color: Colors.indigoAccent),
              onPressed: _onSpeakerPressed,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            q['type'] == 'listen' ? "Listen and Choose:" : q['q'],
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.indigo),
          ),
        ],
      ),
    );
  }

  Widget _buildInteractionArea(Map<String, dynamic> q) {
    if (q['type'] == 'choice' || q['type'] == 'listen') {
      List<String> options = List<String>.from(q['options']);
      return Column(
        children: options.map((opt) {
          bool isCorrect = opt.toLowerCase() == q['correct'].toString().toLowerCase();
          bool isSelected = _selectedOption == opt.toLowerCase();
          
          Color cardColor = Colors.white;
          if (_answered) {
            if (isCorrect) {
              cardColor = Colors.green.shade100;
            // ignore: curly_braces_in_flow_control_structures
            } else if (isSelected) cardColor = Colors.red.shade100;
          }

          return GestureDetector(
            onTap: () => _checkAnswer(opt),
            child: Container(
              margin: const EdgeInsets.only(bottom: 15),
              padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 20),
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(15),
                border: Border.all(
                  color: _answered && isCorrect ? Colors.green : (_answered && isSelected ? Colors.red : Colors.indigo.withOpacity(0.1)),
                  width: 2,
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(opt, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                  if (_answered && isCorrect) const Icon(Icons.check_circle, color: Colors.green),
                  if (_answered && isSelected && !isCorrect) const Icon(Icons.cancel, color: Colors.red),
                ],
              ),
            ),
          );
        }).toList(),
      );
    } else {
      return Column(
        children: [
          TextField(
            controller: _spellingController,
            enabled: !_answered,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, letterSpacing: 2),
            decoration: InputDecoration(
              hintText: "Type missing letter",
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(20), borderSide: BorderSide.none),
            ),
          ),
          const SizedBox(height: 20),
          if (!_answered)
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orangeAccent,
                minimumSize: const Size(200, 55),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              ),
              onPressed: () => _checkAnswer(_spellingController.text),
              child: const Text("CHECK ANSWER", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
        ],
      );
    }
  }

  Widget _buildNextButton() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.indigoAccent,
          minimumSize: const Size(double.infinity, 60),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        ),
        onPressed: () {
          if (_currentIndex == _questions.length - 1) {
             _saveCurrentScore(); // ✅ حفظ النتيجة عند آخر سؤال
          }
          setState(() {
            _currentIndex++;
            _answered = false;
            _selectedOption = null;
            _spellingController.clear();
          });
        },
        child: Text(_currentIndex == _questions.length - 1 ? "FINISH ➔" : "NEXT QUESTION ➔", 
          style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
      ),
    );
  }

  Widget _buildResultScreen() {
    bool isPass = _correct >= 15;
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(isPass ? Icons.emoji_events : Icons.sentiment_very_dissatisfied, 
                 size: 100, color: isPass ? Colors.orange : Colors.grey),
            const SizedBox(height: 20),
            Text(isPass ? "AMAZING JOB!" : "KEEP PRACTICING!", 
                 style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.indigo)),
            const SizedBox(height: 10),
            Text("Your Score: $_correct / 20", style: const TextStyle(fontSize: 22)),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.indigoAccent, padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15)),
              child: const Text("BACK TO MENU", style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}