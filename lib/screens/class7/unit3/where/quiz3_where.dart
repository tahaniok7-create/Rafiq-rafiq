import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:shared_preferences/shared_preferences.dart'; // ✅ إضافة مكتبة التخزين

class Quiz3Where extends StatefulWidget {
  const Quiz3Where({super.key});

  @override
  State<Quiz3Where> createState() => _Quiz3WhereState();
}

class _Quiz3WhereState extends State<Quiz3Where> {
  final FlutterTts _tts = FlutterTts();
  int _currentIndex = 0;
  int _correct = 0;
  int _wrong = 0;
  bool _answered = false;
  String? _selectedOption;
  final TextEditingController _spellingController = TextEditingController();
  List<String> _scoreHistory = []; // ✅ قائمة السجل

  final List<Map<String, dynamic>> _questions = [
    {"type": "choice", "q": "Where are you from?", "options": ["I am from Egypt.", "He is happy.", "It is a cat."], "correct": "I am from Egypt."},
    {"type": "choice", "q": "Where is he from?", "options": ["She is from Iraq.", "He is from Iraq.", "They are from Iraq."], "correct": "He is from Iraq."},
    {"type": "choice", "q": "Are you from Jordan?", "options": ["Yes, I am.", "Yes, he is.", "No, she isn't."], "correct": "Yes, I am."},
    {"type": "choice", "q": "Where is Rome? It is in ...", "options": ["Italy", "France", "Spain"], "correct": "Italy"},
    {"type": "choice", "q": "Where is Paris? It is in ...", "options": ["England", "France", "Germany"], "correct": "France"},
    {"type": "listen", "word": "Saudi Arabia", "options": ["Sudan", "Saudi Arabia", "Syria"], "correct": "Saudi Arabia"},
    {"type": "listen", "word": "Yemen", "options": ["Oman", "Yemen", "Qatar"], "correct": "Yemen"},
    {"type": "listen", "word": "Palestine", "options": ["Lebanon", "Jordan", "Palestine"], "correct": "Palestine"},
    {"type": "listen", "word": "Germany", "options": ["Germany", "Italy", "Spain"], "correct": "Germany"},
    {"type": "listen", "word": "Iraq", "options": ["Iraq", "Iran", "Egypt"], "correct": "Iraq"},
    {"type": "spelling", "q": "I r _ q", "correct": "a"},
    {"type": "spelling", "q": "Y e m _ n", "correct": "e"},
    {"type": "spelling", "q": "S y r i _", "correct": "a"},
    {"type": "spelling", "q": "J o r d _ n", "correct": "a"},
    {"type": "spelling", "q": "S u d _ n", "correct": "a"},
  ];

  @override
  void initState() {
    super.initState();
    _tts.setLanguage("en-US");
    _tts.setSpeechRate(0.4);
    _loadScoreHistory(); // ✅ تحميل السجل عند البدء
  }

  // ✅ وظائف إدارة البيانات المحلية الخاصة بهذا الاختبار (Unit 3)
  Future<void> _loadScoreHistory() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _scoreHistory = prefs.getStringList('quiz3_where_history') ?? [];
    });
  }

  Future<void> _saveCurrentScore() async {
    final prefs = await SharedPreferences.getInstance();
    String timeNow = "${DateTime.now().day}/${DateTime.now().month} ${DateTime.now().hour}:${DateTime.now().minute}";
    _scoreHistory.insert(0, "Score: $_correct/${_questions.length} | $timeNow");
    if (_scoreHistory.length > 10) _scoreHistory = _scoreHistory.sublist(0, 10);
    await prefs.setStringList('quiz3_where_history', _scoreHistory);
    setState(() {});
  }

  Future<void> _clearHistory() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('quiz3_where_history');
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
    } else if (q['type'] == 'spelling') {
      String cleanWord = q['q'].toString().replaceAll("_", "").replaceAll(" ", "");
      _speak(cleanWord);
    } else {
      _speak(q['q'].toString());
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
        _speak("Great job!");
      } else {
        _wrong++;
        _speak("The correct answer is $correct");
      }
    });
  }

  String _displayQuestionText(Map<String, dynamic> q) {
    if (q['type'] == 'listen') return "Listen and choose";
    return q['q'];
  }

  @override
  Widget build(BuildContext context) {
    if (_currentIndex >= _questions.length) {
      return _buildResultScreen();
    }

    var q = _questions[_currentIndex];

    return Scaffold(
      backgroundColor: const Color(0xFFF0F4F8),
      appBar: AppBar(
        title: const Text("Unit 3: Where Quiz", style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.indigo,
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
                const PopupMenuItem(enabled: false, child: Text("Your History 🏅", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.indigo))),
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
            color: Colors.orange,
            minHeight: 6,
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(25),
              child: Column(
                children: [
                  _buildQuestionCard(q),
                  const SizedBox(height: 30),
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
      padding: const EdgeInsets.symmetric(vertical: 15),
      color: Colors.white,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Text("✅ $_correct", style: const TextStyle(color: Colors.green, fontSize: 18, fontWeight: FontWeight.bold)),
          Text("📍 ${_currentIndex + 1}/${_questions.length}", style: const TextStyle(color: Colors.indigo, fontSize: 18, fontWeight: FontWeight.bold)),
          Text("❌ $_wrong", style: const TextStyle(color: Colors.red, fontSize: 18, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildQuestionCard(Map<String, dynamic> q) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(30),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
      ),
      child: Column(
        children: [
          IconButton(
            icon: const Icon(Icons.volume_up, size: 50, color: Colors.indigo),
            onPressed: _onSpeakerPressed,
          ),
          const SizedBox(height: 15),
          Text(
            _displayQuestionText(q),
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.indigo),
          ),
        ],
      ),
    );
  }

  Widget _buildInteractionArea(Map<String, dynamic> q) {
    if (q['type'] == 'choice' || q['type'] == 'listen') {
      List<String> options = List<String>.from(q['options'] ?? []);
      return Column(
        children: options.map<Widget>((opt) {
          bool isCorrect = opt.toLowerCase() == q['correct'].toString().toLowerCase();
          bool isSelected = _selectedOption == opt.toLowerCase();
          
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
                ),
                onPressed: () => _checkAnswer(opt),
                child: Text(opt, style: const TextStyle(fontSize: 18)),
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
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            decoration: InputDecoration(
              hintText: "Type the missing letter",
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
            ),
          ),
          const SizedBox(height: 20),
          if (!_answered)
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.indigo, minimumSize: const Size(150, 50)),
              onPressed: () => _checkAnswer(_spellingController.text),
              child: const Text("Check", style: TextStyle(color: Colors.white)),
            ),
          if (_answered) 
             Padding(
               padding: const EdgeInsets.only(top: 10),
               child: Text("Answer: ${q['correct']}", style: const TextStyle(fontSize: 18, color: Colors.green, fontWeight: FontWeight.bold)),
             ),
        ],
      );
    }
  }

  Widget _buildNextButton() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          minimumSize: const Size(double.infinity, 55),
          backgroundColor: Colors.orange,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        ),
        onPressed: () {
          if (_currentIndex == _questions.length - 1) {
            _saveCurrentScore(); // ✅ حفظ النتيجة عند الانتهاء
          }
          setState(() {
            _currentIndex++;
            _answered = false;
            _selectedOption = null;
            _spellingController.clear();
          });
        },
        child: Text(
          _currentIndex == _questions.length - 1 ? "FINISH" : "NEXT QUESTION ➔",
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  Widget _buildResultScreen() {
    return Scaffold(
      backgroundColor: Colors.indigo,
      body: Center(
        child: Container(
          padding: const EdgeInsets.all(30),
          margin: const EdgeInsets.all(20),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(30)),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.stars, color: Colors.orange, size: 80),
              const SizedBox(height: 10),
              const Text("Well Done!", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 20),
              Text(
                "$_correct / ${_questions.length}", 
                style: const TextStyle(fontSize: 40, fontWeight: FontWeight.w900, color: Colors.indigo)
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.indigo, padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15)),
                onPressed: () => Navigator.pop(context),
                child: const Text("Finish Quiz", style: TextStyle(color: Colors.white)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}