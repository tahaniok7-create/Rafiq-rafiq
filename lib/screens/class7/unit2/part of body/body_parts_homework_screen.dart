import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'dart:math';

class BodyPartsHomeworkScreen extends StatefulWidget {
  const BodyPartsHomeworkScreen({super.key});

  @override
  State<BodyPartsHomeworkScreen> createState() => _BodyPartsHomeworkScreenState();
}

class _BodyPartsHomeworkScreenState extends State<BodyPartsHomeworkScreen> {
  final FlutterTts _tts = FlutterTts();
  final TextEditingController _charController = TextEditingController();

  final List<Map<String, String>> _bodyParts = [
    {"name": "Head", "emoji": "👤"},
    {"name": "Hand", "emoji": "✋"},
    {"name": "Arm", "emoji": "💪"},
    {"name": "Leg", "emoji": "🦵"},
    {"name": "Nose", "emoji": "👃"},
    {"name": "Mouth", "emoji": "👄"},
    {"name": "Eye", "emoji": "👁️"},
    {"name": "Ear", "emoji": "👂"},
  ];

  int matchCorrect = 0, matchWrong = 0, matchTotal = 0;
  int writeCorrect = 0, writeWrong = 0, writeTotal = 0;
  int quizCorrect = 0, quizWrong = 0, quizTotal = 0;

  String? _selectedEmoji;
  String? _selectedName;
  final Map<String, Color> _matchedColors = {};
  late List<Map<String, String>> _fixedNames;

  late Map<String, String> _currentFillWord;
  late int _missingCharIndex;

  late List<int> _quizIndices;
  int _currentQuizPointer = 0;
  late Map<String, String> _quizPart;
  late String _spokenWord;
  bool _isTrueQuiz = true;

  bool _isAnswered = false; 
  bool? _isLastAnswerCorrect;

  @override
  void initState() {
    super.initState();
    _initTts();
    _fixedNames = List.from(_bodyParts)..shuffle();
    _setupFillChallenge();
    _initQuizIndices();
    _setupTrueFalseQuiz();
  }

  void _initTts() async {
    await _tts.setLanguage("en-US");
    await _tts.setSpeechRate(0.4);
  }

  void _speak(String text) async => await _tts.speak(text);

  void _initQuizIndices() {
    _quizIndices = List<int>.generate(_bodyParts.length, (i) => i)..shuffle();
    _currentQuizPointer = 0;
  }

  void _checkLimit(int currentTotal, String tabName) {
    if (currentTotal >= 10) {
      _speak("Excellent! You finished the $tabName challenge.");
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: Text("$tabName Done! 🏆"),
          content: const Text("You have completed 10 questions in this section."),
          actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text("OK"))],
        ),
      );
    }
  }

  // --- 1. التوصيل ---
  void _handleMatching(String value, bool isEmoji) {
    if (matchTotal >= 10) return;
    setState(() {
      if (isEmoji) {
        _selectedEmoji = value;
      } else {
        _selectedName = value;
      }
      if (_selectedEmoji != null && _selectedName != null) {
        matchTotal++;
        var match = _bodyParts.firstWhere((e) => e['emoji'] == _selectedEmoji);
        if (match['name'] == _selectedName) {
          matchCorrect++;
          _matchedColors[_selectedEmoji!] = Colors.primaries[Random().nextInt(Colors.primaries.length)];
          _matchedColors[_selectedName!] = _matchedColors[_selectedEmoji!]!;
          _speak("Correct!");
        } else {
          matchWrong++;
          _speak("Try again");
        }
        _selectedEmoji = null;
        _selectedName = null;
        _checkLimit(matchTotal, "Matching");
      }
    });
  }

  // --- 2. الكتابة ---
  void _setupFillChallenge() {
    _currentFillWord = _bodyParts[Random().nextInt(_bodyParts.length)];
    _missingCharIndex = Random().nextInt(_currentFillWord['name']!.length);
    _charController.clear();
  }

  void _checkFillAnswer() {
    if (writeTotal >= 10) return;
    String input = _charController.text.trim().toLowerCase();
    String correctChar = _currentFillWord['name']![_missingCharIndex].toLowerCase();
    String fullName = _currentFillWord['name']!;
    setState(() {
      writeTotal++;
      if (input == correctChar) {
        writeCorrect++;
        _speak("Perfect!");
      } else {
        writeWrong++;
        _speak("It's $fullName");
      }
      _setupFillChallenge();
      _checkLimit(writeTotal, "Writing");
    });
  }

  // --- 3. صح أو خطأ (مع نطق الإجابة) ---
  void _setupTrueFalseQuiz() {
    if (_currentQuizPointer >= _quizIndices.length) _initQuizIndices();
    int index = _quizIndices[_currentQuizPointer];
    _quizPart = _bodyParts[index];
    _isTrueQuiz = Random().nextBool();
    _spokenWord = _isTrueQuiz ? _quizPart['name']! : _bodyParts.firstWhere((e) => e['name'] != _quizPart['name'])['name']!;
    _currentQuizPointer++;
    _isAnswered = false; 
  }

  void _checkTrueFalse(bool userChoice) {
    if (quizTotal >= 10 || _isAnswered) return;

    setState(() {
      _isAnswered = true;
      _isLastAnswerCorrect = (userChoice == _isTrueQuiz);
      quizTotal++;
      
      if (_isLastAnswerCorrect!) {
        quizCorrect++;
        _speak("Correct! It is a ${_quizPart['name']}");
      } else {
        quizWrong++;
        _speak("Wrong! It is a ${_quizPart['name']}");
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: const Color(0xFFF0F4F8),
        appBar: AppBar(
          title: const Text("Body Parts Fun 🎮"),
          backgroundColor: Colors.orangeAccent,
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.extension), text: "Match"),
              Tab(icon: Icon(Icons.edit), text: "Write"),
              Tab(icon: Icon(Icons.question_answer), text: "Quiz"),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildTabWrapper(_buildMatchingTab(), matchCorrect, matchWrong, matchTotal),
            _buildTabWrapper(_buildFillingTab(), writeCorrect, writeWrong, writeTotal),
            _buildTabWrapper(_buildTrueFalseTab(), quizCorrect, quizWrong, quizTotal),
          ],
        ),
      ),
    );
  }

  Widget _buildTabWrapper(Widget child, int correct, int wrong, int total) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          margin: const EdgeInsets.all(10),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15)),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _statItem("Correct", correct, Colors.green),
              _statItem("Wrong", wrong, Colors.red),
              _statItem("Left", 10 - total, Colors.blueGrey),
            ],
          ),
        ),
        Expanded(child: child),
      ],
    );
  }

  Widget _statItem(String label, int val, Color color) {
    return Column(
      children: [
        Text(label, style: TextStyle(fontSize: 11, color: color, fontWeight: FontWeight.bold)),
        Text("$val", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: color)),
      ],
    );
  }

  Widget _buildMatchingTab() {
    return Row(
      children: [
        Expanded(child: ListView(children: _bodyParts.map((e) => _buildMatchItem(e['emoji']!, true)).toList())),
        const VerticalDivider(width: 1),
        Expanded(child: ListView(children: _fixedNames.map((e) => _buildMatchItem(e['name']!, false)).toList())),
      ],
    );
  }

  Widget _buildMatchItem(String val, bool isEmoji) {
    bool isMatched = _matchedColors.containsKey(val);
    bool isSelected = (_selectedEmoji == val || _selectedName == val);
    return GestureDetector(
      onTap: isMatched || matchTotal >= 10 ? null : () => _handleMatching(val, isEmoji),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: isMatched ? _matchedColors[val] : (isSelected ? Colors.orange[100] : Colors.white),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: isSelected ? Colors.orange : Colors.grey[200]!, width: 2),
        ),
        child: Center(child: Text(val, style: TextStyle(fontSize: isEmoji ? 32 : 16, fontWeight: FontWeight.bold))),
      ),
    );
  }

  Widget _buildFillingTab() {
    String word = _currentFillWord['name']!;
    return Column(
      children: [
        const SizedBox(height: 30),
        Text(_currentFillWord['emoji']!, style: const TextStyle(fontSize: 100)),
        const SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(word.length, (index) {
            return Text(index == _missingCharIndex ? "_ " : "${word[index]} ", style: const TextStyle(fontSize: 35, fontWeight: FontWeight.bold));
          }),
        ),
        const SizedBox(height: 30),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 50),
          child: TextField(
            controller: _charController,
            textAlign: TextAlign.center,
            maxLength: 1,
            decoration: InputDecoration(hintText: "?", border: OutlineInputBorder(borderRadius: BorderRadius.circular(15))),
            onSubmitted: (_) => _checkFillAnswer(),
          ),
        ),
        ElevatedButton(onPressed: _checkFillAnswer, child: const Text("Check")),
      ],
    );
  }

  Widget _buildTrueFalseTab() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(_quizPart['emoji']!, style: const TextStyle(fontSize: 120)),
          const SizedBox(height: 20),
          Text("Is this a $_spokenWord?", style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          const SizedBox(height: 40),
          
          if (!_isAnswered) 
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _quizBtn(true, "YES ✅", Colors.green),
                _quizBtn(false, "NO ❌", Colors.red),
              ],
            )
          else 
            Column(
              children: [
                Text(
                  _isLastAnswerCorrect! ? "Correct! 🌟" : "Wrong! It's a ${_quizPart['name']} ❌",
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: _isLastAnswerCorrect! ? Colors.green : Colors.red),
                ),
                const SizedBox(height: 20),
                ElevatedButton.icon(
                  onPressed: () {
                    setState(() {
                      _setupTrueFalseQuiz();
                      _checkLimit(quizTotal, "Quiz");
                    });
                  },
                  icon: const Icon(Icons.arrow_forward, color: Colors.white),
                  label: const Text("Next Question", style: TextStyle(fontSize: 20, color: Colors.white)),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.blue, padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15)),
                ),
              ],
            ),
        ],
      ),
    );
  }

  Widget _quizBtn(bool val, String text, Color color) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(backgroundColor: color, minimumSize: const Size(130, 60)),
      onPressed: () => _checkTrueFalse(val),
      child: Text(text, style: const TextStyle(fontSize: 20, color: Colors.white)),
    );
  }

  @override
  void dispose() {
    _tts.stop();
    _charController.dispose();
    super.dispose();
  }
}