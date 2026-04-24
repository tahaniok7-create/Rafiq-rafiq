import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:shared_preferences/shared_preferences.dart'; // مكتبة التخزين
import 'dart:convert'; // للتعامل مع البيانات JSON
import 'package:intl/intl.dart'; // لتنسيق الوقت والتاريخ

class MeQuiz6 extends StatefulWidget {
  const MeQuiz6({super.key});

  @override
  State<MeQuiz6> createState() => _MeQuiz6State();
}

class _MeQuiz6State extends State<MeQuiz6> {
  final FlutterTts _flutterTts = FlutterTts();
  int _currentQuestionIndex = 0;
  int _score = 0;
  int _wrongAnswers = 0;
  bool _isFinished = false;
  String? _selectedOption;
  bool _isAnswered = false;

  final List<Map<String, dynamic>> _questions = [
    {"question": "How old is Aisha?", "options": ["Ten", "Eleven", "Twelve", "Nine"], "answer": "Eleven"},
    {"question": "Where is Aisha from?", "options": ["Jordan", "Egypt", "Syria", "Palestine"], "answer": "Egypt"},
    {"question": "How many brothers has Aisha got?", "options": ["One", "Two", "Three", "None"], "answer": "One"},
    {"question": "Aisha has got ..... sisters.", "options": ["one", "three", "two", "four"], "answer": "two"},
    {"question": "What does Anne do after school?", "options": ["Plays tennis", "Reads books", "Sleeps", "Cooks"], "answer": "Reads books"},
    {"question": "Tom and Bill ..... football.", "options": ["play", "plays", "playing", "played"], "answer": "play"},
    {"question": "Meaning of 'Watch TV'?", "options": ["يقرأ كتاب", "يشاهد التلفاز", "يسمع الراديو", "يلعب كرة"], "answer": "يشاهد التلفاز"},
    {"question": "I ..... my teeth every morning.", "options": ["brush", "wash", "clean", "do"], "answer": "brush"},
    {"question": "What do you do with a radio?", "options": ["Watch it", "Read it", "Listen to it", "Eat it"], "answer": "Listen to it"},
    {"question": "I ..... up early at 6 AM.", "options": ["go", "wake", "do", "ride"], "answer": "wake"},
  ];

  // --- دوال التخزين والسجل ---
  Future<void> _saveResult() async {
    final prefs = await SharedPreferences.getInstance();
    // مفتاح فريد لـ MeQuiz6 لضمان استقلالية النتائج
    List<String> history = prefs.getStringList('MeQuiz6_History') ?? [];
    
    Map<String, dynamic> result = {
      'score': _score,
      'total': _questions.length,
      'date': DateFormat('yyyy/MM/dd - hh:mm a').format(DateTime.now()),
    };
    
    history.add(jsonEncode(result));
    await prefs.setStringList('MeQuiz6_History', history);
  }

  void _showHistoryList() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> historyJson = prefs.getStringList('MeQuiz6_History') ?? [];
    List<Map<String, dynamic>> history = historyJson.map((e) => jsonDecode(e) as Map<String, dynamic>).toList();

    showModalBottomSheet(
      // ignore: use_build_context_synchronously
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(25))),
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text("Quiz 6 History - سجل النتائج", 
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.redAccent)),
            const Divider(),
            Expanded(
              child: history.isEmpty 
                ? const Center(child: Text("No records found yet."))
                : ListView.builder(
                    itemCount: history.length,
                    itemBuilder: (context, index) {
                      final item = history.reversed.toList()[index];
                      return Card(
                        child: ListTile(
                          leading: const Icon(Icons.emoji_events, color: Colors.amber),
                          title: Text("Score: ${item['score']} / ${item['total']}"),
                          subtitle: Text(item['date']),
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
  // -------------------------

  @override
  void initState() {
    super.initState();
    _initTts();
    _speak(_questions[0]['question']);
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.4);
  }

  void _speak(String text) async {
    await _flutterTts.stop();
    await _flutterTts.speak(text);
  }

  void _handleAnswer(String selected) {
    if (_isAnswered) return;
    setState(() {
      _selectedOption = selected;
      _isAnswered = true;
      if (selected == _questions[_currentQuestionIndex]['answer']) {
        _score++;
      } else {
        _wrongAnswers++;
      }
    });
    _speak(selected);
  }

  void _nextQuestion() {
    if (_currentQuestionIndex < _questions.length - 1) {
      setState(() {
        _currentQuestionIndex++;
        _selectedOption = null;
        _isAnswered = false;
      });
      _speak(_questions[_currentQuestionIndex]['question']);
    } else {
      _saveResult(); // حفظ النتيجة عند بلوغ النهاية
      setState(() => _isFinished = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F2F5),
      appBar: AppBar(
        title: const Text("Unit 6 Challenge"),
        backgroundColor: Colors.redAccent,
        centerTitle: true,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.history_edu),
            onPressed: _showHistoryList, // زر القائمة المنسدلة للسجل
          )
        ],
      ),
      body: _isFinished ? _buildResult() : _buildQuizBody(),
    );
  }

  Widget _buildQuizBody() {
    final question = _questions[_currentQuestionIndex];
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: const BoxDecoration(
            color: Colors.redAccent,
            borderRadius: BorderRadius.only(bottomLeft: Radius.circular(30), bottomRight: Radius.circular(30)),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildStatItem("Questions", "${_currentQuestionIndex + 1}/${_questions.length}", Colors.white),
              _buildStatItem("Correct", "$_score", Colors.greenAccent),
              _buildStatItem("Wrong", "$_wrongAnswers", Colors.orangeAccent),
            ],
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                LinearProgressIndicator(
                  value: (_currentQuestionIndex + 1) / _questions.length,
                  backgroundColor: Colors.grey[300],
                  color: Colors.greenAccent,
                  minHeight: 8,
                ),
                const SizedBox(height: 30),
                Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  child: Padding(
                    padding: const EdgeInsets.all(25),
                    child: Text(
                      question['question'],
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.blueGrey),
                    ),
                  ),
                ),
                const SizedBox(height: 30),
                ...((question['options'] as List<String>).map((option) => _buildOptionButton(option, question['answer']))),
                const SizedBox(height: 20),
                if (_isAnswered)
                  ElevatedButton.icon(
                    onPressed: _nextQuestion,
                    icon: const Icon(Icons.arrow_forward),
                    label: Text(_currentQuestionIndex == _questions.length - 1 ? "Show Result" : "Next Question"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueAccent,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildOptionButton(String option, String correctAnswer) {
    Color buttonColor = Colors.white;
    Color textColor = Colors.black87;

    if (_isAnswered) {
      if (option == correctAnswer) {
        buttonColor = Colors.green.shade400;
        textColor = Colors.white;
      } else if (option == _selectedOption && option != correctAnswer) {
        buttonColor = Colors.red.shade400;
        textColor = Colors.white;
      }
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: buttonColor,
            foregroundColor: textColor,
            padding: const EdgeInsets.symmetric(vertical: 18),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
              side: BorderSide(
                color: _isAnswered && option == correctAnswer ? Colors.green : Colors.transparent,
                width: 2,
              ),
            ),
          ),
          onPressed: () => _handleAnswer(option),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(option, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
              if (_isAnswered && option == correctAnswer) const Icon(Icons.check_circle, color: Colors.white),
              if (_isAnswered && option == _selectedOption && option != correctAnswer) const Icon(Icons.cancel, color: Colors.white),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatItem(String label, String value, Color valColor) {
    return Column(
      children: [
        Text(label, style: const TextStyle(color: Colors.white70, fontSize: 12)),
        Text(value, style: TextStyle(color: valColor, fontSize: 20, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildResult() {
    return Container(
      width: double.infinity,
      color: Colors.white,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.stars, size: 120, color: _score > 7 ? Colors.amber : Colors.grey),
          const SizedBox(height: 20),
          Text(_score > 7 ? "Excellent Work!" : "Good Try!", style: const TextStyle(fontSize: 30, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Text("Final Score: $_score / ${_questions.length}", style: const TextStyle(fontSize: 22, color: Colors.redAccent)),
          const SizedBox(height: 40),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _currentQuestionIndex = 0;
                _score = 0;
                _wrongAnswers = 0;
                _isFinished = false;
                _isAnswered = false;
                _selectedOption = null;
              });
              _speak(_questions[0]['question']);
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent, padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15)),
            child: const Text("Restart Quiz", style: TextStyle(color: Colors.white, fontSize: 18)),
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