import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:async';

class MyHouseQuiz5 extends StatefulWidget {
  const MyHouseQuiz5({super.key});

  @override
  State<MyHouseQuiz5> createState() => _MyHouseQuiz5State();
}

class Question {
  final String text;
  final List<String> options;
  final int correctAnswerIndex;
  Question(this.text, this.options, this.correctAnswerIndex);
}

class _MyHouseQuiz5State extends State<MyHouseQuiz5> {
  final FlutterTts _flutterTts = FlutterTts();
  int _currentQuestionIndex = 0;
  int _correctAnswers = 0;
  int _wrongAnswers = 0;
  int? _selectedAnswerIndex;
  bool _isAnswered = false;
  int _bestScore = 0;
  List<String> _scoreHistory = []; 

  int? _start, _end;

  final List<Question> _questions = [
    Question("Where is the house located in the song?", ["Paris", "London", "New York"], 1),
    Question("How many rooms does the house have?", ["Four", "Five", "Six"], 2),
    Question("Are the bedrooms up or down?", ["Up", "Down", "In the garden"], 0),
    Question("There is a ______ next to the hall.", ["kitchen", "pool", "garage"], 0),
    Question("The sofa in the homework is in front of the ______.", ["door", "window", "stairs"], 1),
    Question("Where do we put the small lamp?", ["On the floor", "Under the bed", "On the table"], 2),
    Question("The armchairs are ______ the sofa.", ["behind", "next to", "under"], 1),
    Question("How many chairs are in the first room (Page 63)?", ["Two", "Three", "Four"], 1),
    Question("How many pictures are in the second room?", ["Two", "Three", "One"], 1),
    Question("A small cottage usually has ______ bedroom.", ["one", "four", "ten"], 0),
    Question("The modern house has a large ______.", ["farm", "swimming pool", "forest"], 1),
    Question("Where is the cat in the vocabulary lesson?", ["On the rug", "On the roof", "In the kitchen"], 0),
    Question("The cassettes are next to the ______.", ["TV", "stereo", "lamp"], 1),
    Question("In a traditional house, there are many ______.", ["elevators", "stairs", "robots"], 1),
    Question("What is next to the mirror in Mona's room?", ["Books", "Flowers", "Dolls"], 1),
    Question("The books in the comparison are on the ______.", ["floor", "table", "shelf"], 1),
    Question("Is there a bathroom in the house song?", ["Yes, there is", "No, there isn't", "Only a kitchen"], 0),
    Question("The big lamp is ______ the corner.", ["in", "on", "under"], 0),
    Question("We find 'stairs' in a house to go ______.", ["outside", "up and down", "to sleep"], 1),
    Question("The living room is part of the ______.", ["house", "garden", "street"], 0),
  ];

  @override
  void initState() {
    super.initState();
    _initTts();
    _loadSavedData();
    // ✅ تم حذف القراءة التلقائية من هنا
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.45);
    _flutterTts.setProgressHandler((text, start, end, word) {
      setState(() { _start = start; _end = end; });
    });
    _flutterTts.setCompletionHandler(() {
      setState(() { _start = null; _end = null; });
    });
  }

  Future<void> _loadSavedData() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _bestScore = prefs.getInt('best_score_myhouse') ?? 0;
      _scoreHistory = prefs.getStringList('score_history_myhouse') ?? [];
    });
  }

  Future<void> _saveCurrentScore() async {
    final prefs = await SharedPreferences.getInstance();
    if (_correctAnswers > _bestScore) {
      await prefs.setInt('best_score_myhouse', _correctAnswers);
      _bestScore = _correctAnswers;
    }
    String dateTime = "${DateTime.now().day}/${DateTime.now().month} ${DateTime.now().hour}:${DateTime.now().minute.toString().padLeft(2, '0')}";
    _scoreHistory.insert(0, "Score: $_correctAnswers/20 | $dateTime");
    if (_scoreHistory.length > 10) _scoreHistory.removeLast();
    await prefs.setStringList('score_history_myhouse', _scoreHistory);
    setState(() {});
  }

  void _showHistory() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(25))),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text("My Progress - سجل نتائجي", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.indigo)),
              const Divider(),
              _scoreHistory.isEmpty 
                ? const Padding(padding: EdgeInsets.all(20), child: Text("No scores recorded yet."))
                : Flexible(
                    child: ListView.builder(
                      shrinkWrap: true,
                      itemCount: _scoreHistory.length,
                      itemBuilder: (context, index) {
                        return ListTile(
                          leading: const Icon(Icons.stars, color: Colors.amber),
                          title: Text(_scoreHistory[index], style: const TextStyle(fontWeight: FontWeight.w500)),
                        );
                      },
                    ),
                  ),
            ],
          ),
        );
      },
    );
  }

  // ✅ نطق السؤال (يعمل فقط عند النقر اليدوي)
  void _speakQuestion() async {
    await _flutterTts.stop(); // إيقاف أي نطق سابق
    await _flutterTts.speak(_questions[_currentQuestionIndex].text);
  }

  void _handleAnswer(int index) {
    if (_isAnswered) return;
    _flutterTts.stop(); // ✅ إيقاف نطق السؤال فور اختيار إجابة
    setState(() {
      _selectedAnswerIndex = index;
      _isAnswered = true;
      if (index == _questions[_currentQuestionIndex].correctAnswerIndex) {
        _correctAnswers++;
        _flutterTts.speak("Correct");
      } else {
        _wrongAnswers++;
        _flutterTts.speak("Try again next time");
      }
    });

    Timer(const Duration(seconds: 2), () {
      if (_currentQuestionIndex < _questions.length - 1) {
        setState(() {
          _currentQuestionIndex++;
          _selectedAnswerIndex = null;
          _isAnswered = false;
        });
        // ✅ تم حذف القراءة التلقائية عند الانتقال للسؤال التالي
      } else {
        _saveCurrentScore();
        _showFinalResult();
      }
    });
  }

  void _showFinalResult() {
    bool isPerfect = _correctAnswers == _questions.length;
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(isPerfect ? "🏆" : "⭐", style: const TextStyle(fontSize: 70)),
            const SizedBox(height: 15),
            Text(isPerfect ? "Amazing! Perfect Score" : "Well Done!", style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Text("Correct: $_correctAnswers", style: const TextStyle(color: Colors.green, fontSize: 18, fontWeight: FontWeight.bold)),
            Text("Wrong: $_wrongAnswers", style: const TextStyle(color: Colors.red, fontSize: 18)),
            const Divider(),
            Text("Best Score: $_bestScore", style: const TextStyle(color: Colors.blueGrey)),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () { Navigator.pop(context); _reset(); },
                  child: const Text("Retry"),
                ),
                ElevatedButton(
                  onPressed: () { 
                    _flutterTts.stop(); // ✅ إيقاف النطق عند الخروج
                    Navigator.pop(context); 
                    Navigator.pop(context); 
                  },
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                  child: const Text("Exit", style: TextStyle(color: Colors.white)),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }

  void _reset() {
    _flutterTts.stop();
    setState(() {
      _currentQuestionIndex = 0;
      _correctAnswers = 0;
      _wrongAnswers = 0;
      _isAnswered = false;
      _selectedAnswerIndex = null;
    });
  }

  @override
  void dispose() {
    _flutterTts.stop(); // ✅ إيقاف القراءة عند الخروج من الصفحة
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var q = _questions[_currentQuestionIndex];
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFF),
      appBar: AppBar(
        title: const Text("Unit 7 - Final Quiz"), 
        centerTitle: true, 
        backgroundColor: Colors.indigo,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            _flutterTts.stop(); // ✅ إيقاف النطق عند العودة
            Navigator.pop(context);
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.history, color: Colors.white),
            onPressed: _showHistory,
            tooltip: "Score History",
          )
        ],
      ),
      body: Column(
        children: [
          _buildScoreBoard(),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  _buildQuestionBox(q),
                  const SizedBox(height: 20),
                  ...List.generate(q.options.length, (i) => _buildOption(i, q.options[i], q.correctAnswerIndex)),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Text("Best Score: $_bestScore", style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.indigo)),
          )
        ],
      ),
    );
  }

  Widget _buildScoreBoard() {
    return Container(
      margin: const EdgeInsets.all(15),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15), boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 5)]),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _statItem("Question", "${_currentQuestionIndex + 1}/20", Colors.blue),
          _statItem("Correct", "$_correctAnswers", Colors.green),
          _statItem("Wrong", "$_wrongAnswers", Colors.red),
        ],
      ),
    );
  }

  Widget _statItem(String label, String val, Color col) {
    return Column(children: [Text(label, style: const TextStyle(fontSize: 12)), Text(val, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: col))]);
  }

  Widget _buildQuestionBox(Question q) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque, 
        onTap: _speakQuestion, // ✅ النطق يعمل فقط عند النقر هنا
        child: _buildHighlightedText(q.text),
      ),
    );
  }

  Widget _buildHighlightedText(String text) {
    if (_start == null || _end == null) return Text(text, textAlign: TextAlign.center, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold));
    return RichText(
      textAlign: TextAlign.center,
      text: TextSpan(
        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.black),
        children: [
          TextSpan(text: text.substring(0, _start)),
          TextSpan(text: text.substring(_start!, _end!), style: const TextStyle(color: Colors.indigo, backgroundColor: Colors.yellowAccent)),
          TextSpan(text: text.substring(_end!)),
        ],
      ),
    );
  }

  Widget _buildOption(int index, String text, int correctIndex) {
    Color bColor = Colors.white;
    if (_isAnswered) {
      if (index == correctIndex) {
        bColor = Colors.green.shade100;
      // ignore: curly_braces_in_flow_control_structures
      } else if (_selectedAnswerIndex == index) bColor = Colors.red.shade100;
    }
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: () => _handleAnswer(index),
        child: Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: bColor,
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: _isAnswered && index == correctIndex ? Colors.green : Colors.grey.shade300),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(text, style: const TextStyle(fontSize: 18)),
              if (_isAnswered && index == correctIndex) const Icon(Icons.check_circle, color: Colors.green),
              if (_isAnswered && _selectedAnswerIndex == index && index != correctIndex) const Icon(Icons.cancel, color: Colors.red),
            ],
          ),
        ),
      ),
    );
  }
}