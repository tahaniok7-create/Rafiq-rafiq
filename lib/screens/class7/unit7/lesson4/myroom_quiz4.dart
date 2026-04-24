import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:async';
import 'dart:convert'; // لإدارة بيانات السجل

class MyRoomQuiz4 extends StatefulWidget {
  const MyRoomQuiz4({super.key});

  @override
  State<MyRoomQuiz4> createState() => _MyRoomQuiz4State();
}

class Question {
  final String text;
  final List<String> options;
  final int correctAnswerIndex;
  Question(this.text, this.options, this.correctAnswerIndex);
}

class _MyRoomQuiz4State extends State<MyRoomQuiz4> {
  final FlutterTts _flutterTts = FlutterTts();
  int _currentQuestionIndex = 0;
  int _correctAnswers = 0;
  int? _selectedAnswerIndex;
  bool _isAnswered = false;
  int _bestScore = 0;

  final List<Question> _questions = [
    Question("Where is the lamp in Jack's room?", ["In front of the sofa", "Behind the sofa", "Under the table"], 1),
    Question("Does Jack like watching TV?", ["Yes, he does", "No, he doesn't", "He likes cassettes"], 1),
    Question("There are some ..... on the shelf.", ["cushions", "lamps", "books"], 2),
    Question("The small table is ..... the sofa.", ["next to", "behind", "on"], 0),
    Question("Are there two armchairs in the room?", ["Yes, there are", "No, there aren't", "There is one"], 0),
    Question("There is a ..... behind the sofa.", ["stereo", "lamp", "mirror"], 1),
    Question("Sara's room has a ..... bed.", ["blue", "green", "pink"], 2),
    Question("Ali has three books next to the ......", ["TV", "computer", "bed"], 1),
    Question("Where is the football in Tom's room?", ["On the wall", "On the floor", "On the bed"], 1),
    Question("Emma has a piano ..... the chair.", ["under", "behind", "next to"], 1),
    Question("There are ..... pictures on the wall.", ["four", "six", "five"], 1),
    Question("The cassettes are next to the ......", ["stereo", "table", "lamp"], 0),
    Question("In Zaid's room, there is a ..... next to the window.", ["cat", "telescope", "radio"], 1),
    Question("What color is the rug in Leo's room?", ["Red", "Blue", "Yellow"], 1),
    Question("There are some ..... on the table.", ["apples", "bananas", "oranges"], 1),
    Question("Huda has two ..... in her room.", ["doors", "windows", "desks"], 1),
    Question("The ..... are on the sofa.", ["books", "cushions", "cassettes"], 1),
    Question("Maya has some ..... in a pot.", ["flowers", "pens", "toys"], 1),
    Question("There is a ..... on the wall.", ["clock", "map", "mirror"], 0),
    Question("Judy has a ..... on the floor.", ["ball", "dollhouse", "rug"], 1),
  ];

  @override
  void initState() {
    super.initState();
    _initTts();
    _loadBestScore();
    _speakQuestion();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.5);
  }

  Future<void> _loadBestScore() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _bestScore = prefs.getInt('best_score_unit7_room') ?? 0;
    });
  }

  // ✅ حفظ النتيجة الحالية في السجل التاريخي وحفظ أفضل نتيجة
  Future<void> _saveFinalResults() async {
    final prefs = await SharedPreferences.getInstance();
    
    // 1. تحديث أفضل نتيجة
    if (_correctAnswers > _bestScore) {
      await prefs.setInt('best_score_unit7_room', _correctAnswers);
    }

    // 2. إضافة النتيجة الحالية للسجل (History)
    List<String> history = prefs.getStringList('quiz_history_unit7_room') ?? [];
    Map<String, dynamic> currentResult = {
      'score': _correctAnswers,
      'total': _questions.length,
      'date': DateTime.now().toString().substring(0, 16), // عرض التاريخ والوقت فقط
    };
    history.insert(0, jsonEncode(currentResult)); // إضافة النتيجة في بداية القائمة
    await prefs.setStringList('quiz_history_unit7_room', history);
  }

  void _speakQuestion() {
    _flutterTts.speak(_questions[_currentQuestionIndex].text);
  }

  // ✅ إيقاف النطق تماماً
  Future<void> _stopTts() async {
    await _flutterTts.stop();
  }

  void _handleAnswer(int index) {
    if (_isAnswered) return;

    setState(() {
      _selectedAnswerIndex = index;
      _isAnswered = true;
      if (index == _questions[_currentQuestionIndex].correctAnswerIndex) {
        _correctAnswers++;
        _flutterTts.speak("Correct");
      } else {
        _flutterTts.speak("Wrong answer");
      }
    });

    Timer(const Duration(seconds: 2), () {
      if (!mounted) return;
      if (_currentQuestionIndex < _questions.length - 1) {
        setState(() {
          _currentQuestionIndex++;
          _selectedAnswerIndex = null;
          _isAnswered = false;
        });
        _speakQuestion();
      } else {
        _saveFinalResults();
        _showResultDialog();
      }
    });
  }

  void _resetQuiz() {
    setState(() {
      _currentQuestionIndex = 0;
      _correctAnswers = 0;
      _selectedAnswerIndex = null;
      _isAnswered = false;
    });
    _loadBestScore();
    _speakQuestion();
  }

  // ✅ عرض سجل النتائج المحفوظة
  void _showHistory() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> historyData = prefs.getStringList('quiz_history_unit7_room') ?? [];
    
    if (!mounted) return;
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(25))),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const Text("My Progress History", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const Divider(),
              Expanded(
                child: historyData.isEmpty 
                  ? const Center(child: Text("No records yet!"))
                  : ListView.builder(
                      itemCount: historyData.length,
                      itemBuilder: (context, index) {
                        var item = jsonDecode(historyData[index]);
                        return ListTile(
                          leading: const Icon(Icons.stars, color: Colors.amber),
                          title: Text("Score: ${item['score']} / ${item['total']}"),
                          subtitle: Text("Date: ${item['date']}"),
                          trailing: Text("${((item['score']/item['total'])*100).toInt()}%", 
                            style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.blue)),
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

  void _showResultDialog() {
    bool isPerfect = _correctAnswers == _questions.length;
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(isPerfect ? "🏆" : "⭐", style: const TextStyle(fontSize: 60)),
            const SizedBox(height: 10),
            Text(isPerfect ? "Excellent Job!" : "Good Try!", style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const Divider(),
            Text("Correct Answers: $_correctAnswers", style: const TextStyle(color: Colors.green, fontSize: 18)),
            const SizedBox(height: 15),
            ElevatedButton.icon(
              onPressed: _showHistory, 
              icon: const Icon(Icons.history),
              label: const Text("View My History"),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.blueGrey, foregroundColor: Colors.white),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                TextButton(onPressed: () { Navigator.pop(context); _resetQuiz(); }, child: const Text("Retry")),
                TextButton(onPressed: () { Navigator.pop(context); Navigator.pop(context); }, child: const Text("Exit", style: TextStyle(color: Colors.red))),
              ],
            )
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _stopTts(); // إيقاف النطق فوراً عند مغادرة الصفحة
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var currentQuestion = _questions[_currentQuestionIndex];

    return Scaffold(
      backgroundColor: const Color(0xFFF0F2F5),
      appBar: AppBar(
        title: const Text("Unit 7: My Room Quiz"),
        actions: [
          IconButton(icon: const Icon(Icons.history), onPressed: _showHistory)
        ],
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            // لوحة الإحصائيات
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15)),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _statusBox("Question", "${_currentQuestionIndex + 1}/${_questions.length}", Colors.blue),
                  _statusBox("Score", "$_correctAnswers", Colors.green),
                ],
              ),
            ),
            const SizedBox(height: 20),
            // صندوق السؤال
            Expanded(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      IconButton(onPressed: _speakQuestion, icon: const Icon(Icons.volume_up, color: Colors.indigo, size: 40)),
                      Text(currentQuestion.text, textAlign: TextAlign.center, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 30),
                      ...List.generate(currentQuestion.options.length, (index) {
                        return _buildOptionButton(index, currentQuestion.options[index], currentQuestion.correctAnswerIndex);
                      }),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _statusBox(String title, String value, Color color) {
    return Column(
      children: [
        Text(title, style: TextStyle(color: Colors.grey.shade600, fontSize: 14)),
        Text(value, style: TextStyle(color: color, fontSize: 20, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildOptionButton(int index, String text, int correctIndex) {
    Color buttonColor = Colors.white;
    if (_isAnswered) {
      if (index == correctIndex) {
        buttonColor = Colors.green.shade100;
      // ignore: curly_braces_in_flow_control_structures
      } else if (_selectedAnswerIndex == index) buttonColor = Colors.red.shade100;
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: InkWell(
        onTap: () {
          _stopTts(); // إيقاف أي نطق حالي عند اختيار إجابة
          _handleAnswer(index);
        },
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: buttonColor,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.shade300),
          ),
          child: Text(text, style: const TextStyle(fontSize: 18)),
        ),
      ),
    );
  }
}