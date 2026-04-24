import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'package:intl/intl.dart';

class WereYouQuiz3 extends StatefulWidget {
  const WereYouQuiz3({super.key});

  @override
  State<WereYouQuiz3> createState() => _WereYouQuiz3State();
}

class _WereYouQuiz3State extends State<WereYouQuiz3> {
  final FlutterTts _flutterTts = FlutterTts();
  int _currentQuestionIndex = 0;
  int _score = 0;
  int _wrongAnswers = 0;
  bool _isAnswered = false;
  int? _selectedOptionIndex;

  final List<Map<String, dynamic>> _questions = [
    {'q': 'Yesterday, I ..... a friend.', 'o': ['phone', 'phoned', 'phoning', 'phones'], 'a': 1},
    {'q': 'Did you ..... shopping on Tuesday?', 'o': ['go', 'went', 'gone', 'goes'], 'a': 0},
    {'q': 'He ..... his homework last night.', 'o': ['do', 'does', 'did', 'done'], 'a': 2},
    {'q': 'We ..... at the mosque at noon.', 'o': ['pray', 'prays', 'prayed', 'praying'], 'a': 2},
    {'q': 'She ..... to the beach by car.', 'o': ['drive', 'drove', 'driven', 'drives'], 'a': 1},
    {'q': 'They ..... a delicious dinner.', 'o': ['eat', 'ate', 'eats', 'eating'], 'a': 1},
    {'q': 'I ..... not help my father yesterday.', 'o': ['do', 'was', 'did', 'does'], 'a': 2},
    {'q': 'Where ..... you yesterday afternoon?', 'o': ['was', 'were', 'did', 'are'], 'a': 1},
    {'q': 'Mona ..... a very good book.', 'o': ['read', 'reads', 'reading', 'readed'], 'a': 0},
    {'q': 'The boys ..... football in the park.', 'o': ['play', 'played', 'playing', 'plays'], 'a': 1},
    {'q': 'Yesterday, I ..... to a restaurant.', 'o': ['go', 'went', 'goes', 'going'], 'a': 1},
    {'q': 'Did they ..... their mother?', 'o': ['helped', 'help', 'helps', 'helping'], 'a': 1},
    {'q': 'It ..... a very sunny day.', 'o': ['was', 'were', 'is', 'did'], 'a': 0},
    {'q': 'I ..... my room two days ago.', 'o': ['clean', 'cleaned', 'cleans', 'cleaning'], 'a': 1},
    {'q': 'We ..... our grandparents.', 'o': ['visit', 'visits', 'visited', 'visiting'], 'a': 2},
    {'q': 'My friend ..... a new car.', 'o': ['buy', 'bought', 'buys', 'buying'], 'a': 1},
    {'q': 'The teacher ..... us a story.', 'o': ['tell', 'told', 'tells', 'telling'], 'a': 1},
    {'q': '..... you at school yesterday?', 'o': ['Was', 'Were', 'Did', 'Do'], 'a': 1},
    {'q': 'I ..... early this morning.', 'o': ['wake up', 'woke up', 'wakes up', 'waking up'], 'a': 1},
    {'q': 'She ..... not go shopping.', 'o': ['did', 'do', 'was', 'were'], 'a': 0},
  ];

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() async {
    await _flutterTts.setLanguage("en-US");
    await _flutterTts.setSpeechRate(0.5);
  }

  void _speak(String text) async {
    await _flutterTts.stop();
    await _flutterTts.speak(text);
  }

  void _handleAnswer(int selectedIndex) {
    if (_isAnswered) return;
    setState(() {
      _isAnswered = true;
      _selectedOptionIndex = selectedIndex;
      if (selectedIndex == _questions[_currentQuestionIndex]['a']) {
        _score++;
      } else {
        _wrongAnswers++;
      }
    });
  }

  void _nextQuestion() {
    if (_currentQuestionIndex < _questions.length - 1) {
      setState(() {
        _currentQuestionIndex++;
        _isAnswered = false;
        _selectedOptionIndex = null;
      });
    } else {
      _saveScore();
      _showFinalResult();
    }
  }

  Future<void> _saveScore() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> history = prefs.getStringList('quiz_history') ?? [];
    String date = DateFormat('yyyy-MM-dd HH:mm').format(DateTime.now());
    Map<String, dynamic> record = {'score': _score, 'total': _questions.length, 'date': date};
    history.add(jsonEncode(record));
    await prefs.setStringList('quiz_history', history);
  }

  void _showHistory() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> history = prefs.getStringList('quiz_history') ?? [];
    List<Map<String, dynamic>> records = history.map((e) => jsonDecode(e) as Map<String, dynamic>).toList().reversed.toList();

    // فحص mounted قبل استخدام context في عمليات الـ async
    if (!mounted) return;

    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text("Quiz History - سجل الدرجات", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const Divider(),
            Expanded(
              child: records.isEmpty 
                ? const Center(child: Text("No records yet!"))
                : ListView.builder(
                    itemCount: records.length,
                    itemBuilder: (context, i) => ListTile(
                      leading: const Icon(Icons.stars, color: Colors.amber),
                      title: Text("Score: ${records[i]['score']}/${records[i]['total']}"),
                      subtitle: Text(records[i]['date']),
                      trailing: Text(
                        "${((records[i]['score']/records[i]['total'])*100).toInt()}%",
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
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
        title: const Center(child: Text("Quiz Completed! 🏁")),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text("Correct: $_score ✅", style: const TextStyle(color: Colors.green, fontSize: 18)),
            Text("Wrong: $_wrongAnswers ❌", style: const TextStyle(color: Colors.red, fontSize: 18)),
            const SizedBox(height: 20),
            Text("Your Score: ${(_score / _questions.length * 100).toInt()}%", 
                 style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          ],
        ),
        actions: [
          TextButton(onPressed: () {
            Navigator.pop(context);
            _showHistory();
          }, child: const Text("Show History")),
          ElevatedButton(onPressed: () { Navigator.pop(context); _resetQuiz(); }, child: const Text("Retry")),
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Exit")),
        ],
      ),
    );
  }

  void _resetQuiz() {
    setState(() {
      _currentQuestionIndex = 0;
      _score = 0;
      _wrongAnswers = 0;
      _isAnswered = false;
      _selectedOptionIndex = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    var q = _questions[_currentQuestionIndex];
    double progress = (_currentQuestionIndex + 1) / _questions.length;

    return Scaffold(
      backgroundColor: const Color(0xFFF1F5F9),
      appBar: AppBar(
        title: const Text("Past Tense Quiz", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.indigo,
        actions: [
          IconButton(onPressed: _showHistory, icon: const Icon(Icons.history, color: Colors.white)),
        ],
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            color: Colors.indigo,
            child: Column(
              children: [
                LinearProgressIndicator(value: progress, backgroundColor: Colors.indigo.shade200, color: Colors.amber),
                const SizedBox(height: 15),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _infoBox("Correct", "$_score", Colors.greenAccent),
                    _infoBox("Question", "${_currentQuestionIndex + 1}/20", Colors.white),
                    _infoBox("Wrong", "$_wrongAnswers", Colors.redAccent),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  GestureDetector(
                    onTap: () => _speak(q['q']),
                    child: Card(
                      elevation: 4,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                      child: Padding(
                        padding: const EdgeInsets.all(25),
                        child: Column(
                          children: [
                            const Icon(Icons.volume_up, color: Colors.indigo, size: 30),
                            const SizedBox(height: 10),
                            Text(q['q'], textAlign: TextAlign.center, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
                  ...List.generate(4, (index) => _buildOption(index)),
                  const SizedBox(height: 30),
                  if (_isAnswered)
                    SizedBox(
                      width: double.infinity,
                      height: 55,
                      child: ElevatedButton.icon(
                        onPressed: _nextQuestion,
                        icon: const Icon(Icons.arrow_forward),
                        label: Text(_currentQuestionIndex == 19 ? "Finish Quiz" : "Next Question"),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.indigo,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOption(int index) {
    var q = _questions[_currentQuestionIndex];
    Color color = Colors.white;
    if (_isAnswered) {
      if (index == q['a']) {
        color = Colors.green.shade100;
      } else if (index == _selectedOptionIndex) {
        color = Colors.red.shade100;
      }
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: _isAnswered && index == q['a'] 
              ? Colors.green 
              : (_isAnswered && index == _selectedOptionIndex ? Colors.red : Colors.grey.shade300),
          width: 2,
        ),
      ),
      child: ListTile(
        tileColor: color,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        title: Text(q['o'][index], style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),
        trailing: _isAnswered && index == q['a'] ? const Icon(Icons.check_circle, color: Colors.green) : null,
        onTap: () => _handleAnswer(index),
      ),
    );
  }

  Widget _infoBox(String label, String value, Color color) {
    return Column(
      children: [
        Text(label, style: const TextStyle(color: Colors.white70, fontSize: 12)),
        Text(value, style: TextStyle(color: color, fontSize: 20, fontWeight: FontWeight.bold)),
      ],
    );
  }

  @override
  void dispose() {
    _flutterTts.stop();
    super.dispose();
  }
}