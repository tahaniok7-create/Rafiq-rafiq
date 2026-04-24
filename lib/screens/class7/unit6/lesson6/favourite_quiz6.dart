import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:shared_preferences/shared_preferences.dart'; // مكتبة التخزين
import 'dart:convert'; // للتعامل مع البيانات
import 'package:intl/intl.dart'; // لتنسيق التاريخ

class FavouriteQuiz6 extends StatefulWidget {
  const FavouriteQuiz6({super.key});

  @override
  State<FavouriteQuiz6> createState() => _FavouriteQuiz6State();
}

class _FavouriteQuiz6State extends State<FavouriteQuiz6> {
  final FlutterTts _flutterTts = FlutterTts();
  int _currentIndex = 0;
  int _score = 0;
  int _wrong = 0;
  bool _isAnswered = false;
  int? _selectedOptionIndex;

  final List<Map<String, dynamic>> _questions = [
    {"question": "What is your favourite colour?", "options": ["Blue", "Meat", "Swimming", "Water"], "answer": 0},
    {"question": "My favourite food is ...", "options": ["Red", "Rice", "Tea", "Playing"], "answer": 1},
    {"question": "Which one is a drink?", "options": ["Apple", "Orange", "Pepsi", "Pizza"], "answer": 2},
    {"question": "Is 'Swimming' a pastime?", "options": ["Yes, it is", "No, it isn't"], "answer": 0},
    {"question": "I ... like fish. It is not my favourite.", "options": ["do", "don't", "best", "what"], "answer": 1},
    {"question": "My favourite ... is Playing Football.", "options": ["drink", "food", "pastime", "colour"], "answer": 2},
    {"question": "What ... you like to eat?", "options": ["is", "do", "are", "have"], "answer": 1},
    {"question": "The sky is ...", "options": ["Green", "Yellow", "Blue", "Black"], "answer": 2},
    {"question": "Orange juice is a ...", "options": ["Food", "Drink", "Pastime", "Colour"], "answer": 1},
    {"question": "I like ... . It's a healthy fruit.", "options": ["Cake", "Apple", "Pizza", "Candy"], "answer": 1},
    {"question": "Do you like chicken? Yes, I ...", "options": ["am", "do", "don't", "like"], "answer": 1},
    {"question": "Which one is a pastime?", "options": ["Bread", "Reading", "Yellow", "Milk"], "answer": 1},
    {"question": "Is red a colour?", "options": ["Yes, it is", "No, it isn't"], "answer": 0},
    {"question": "My ... food is Pizza.", "options": ["favourite", "like", "pastime", "colour"], "answer": 0},
    {"question": "I don't like ... . I prefer water.", "options": ["Cola", "Meat", "Chicken", "Apples"], "answer": 0},
    {"question": "Running is a good ...", "options": ["drink", "pastime", "food", "colour"], "answer": 1},
    {"question": "What is ... favourite drink?", "options": ["you", "your", "yours", "is"], "answer": 1},
    {"question": "Bananas are ...", "options": ["Red", "Blue", "Yellow", "Green"], "answer": 2},
    {"question": "Is tea a food?", "options": ["Yes, it is", "No, it isn't"], "answer": 1},
    {"question": "I love ... football with my friends.", "options": ["playing", "eating", "drinking", "reading"], "answer": 0},
  ];

  // --- دوال الحفظ وعرض السجل ---
  Future<void> _saveQuizResult() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> history = prefs.getStringList('FavouriteQuiz6_History') ?? [];
    
    Map<String, dynamic> result = {
      'score': _score,
      'total': _questions.length,
      'date': DateFormat('yyyy/MM/dd - hh:mm a').format(DateTime.now()),
    };
    
    history.add(jsonEncode(result));
    await prefs.setStringList('FavouriteQuiz6_History', history);
  }

  void _showHistoryBottomSheet() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> historyJson = prefs.getStringList('FavouriteQuiz6_History') ?? [];
    List<Map<String, dynamic>> history = historyJson
        .map((e) => jsonDecode(e) as Map<String, dynamic>)
        .toList();

    showModalBottomSheet(
      // ignore: use_build_context_synchronously
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(25))),
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        height: 400,
        child: Column(
          children: [
            const Text("Quiz 6 History", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.amber)),
            const Divider(),
            Expanded(
              child: history.isEmpty 
                ? const Center(child: Text("No records found yet."))
                : ListView.builder(
                    itemCount: history.length,
                    itemBuilder: (context, index) {
                      final item = history.reversed.toList()[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(vertical: 5),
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
    _speak(_questions[_currentIndex]['question']);
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setPitch(1.0);
    _flutterTts.setSpeechRate(0.4);
  }

  Future<void> _speak(String text) async {
    await _flutterTts.stop();
    await _flutterTts.speak(text);
  }

  void _checkAnswer(int index) {
    if (_isAnswered) return;
    setState(() {
      _isAnswered = true;
      _selectedOptionIndex = index;
      if (index == _questions[_currentIndex]['answer']) {
        _score++;
      } else {
        _wrong++;
      }
    });
  }

  void _nextQuestion() {
    if (_currentIndex < _questions.length - 1) {
      setState(() {
        _currentIndex++;
        _isAnswered = false;
        _selectedOptionIndex = null;
      });
      _speak(_questions[_currentIndex]['question']);
    } else {
      _saveQuizResult(); // حفظ النتيجة عند بلوغ النهاية
      _showResultDialog();
    }
  }

  void _resetQuiz() {
    setState(() {
      _currentIndex = 0;
      _score = 0;
      _wrong = 0;
      _isAnswered = false;
      _selectedOptionIndex = null;
    });
    Navigator.pop(context); 
    _speak(_questions[_currentIndex]['question']);
  }

  void _showResultDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text("Quiz Results 🎉", textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.bold)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Divider(),
            _buildResultRow("Correct Answers", "$_score", Colors.green),
            const SizedBox(height: 10),
            _buildResultRow("Wrong Answers", "$_wrong", Colors.red),
            const SizedBox(height: 20),
            Text(
              "Final Grade: ${((_score / _questions.length) * 100).toInt()}%",
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        actions: [
          Row(
            children: [
              Expanded(
                child: TextButton(
                  onPressed: _resetQuiz,
                  child: const Text("Try Again", style: TextStyle(fontWeight: FontWeight.bold)),
                ),
              ),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    _flutterTts.stop();
                    Navigator.pop(context);
                    Navigator.pop(context);
                  },
                  child: const Text("Exit"),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildResultRow(String label, String value, Color color) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(fontSize: 16)),
        Text(value, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: color)),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    var q = _questions[_currentIndex];

    return PopScope(
      canPop: true,
      onPopInvoked: (didPop) {
        _flutterTts.stop();
      },
      child: Scaffold(
        backgroundColor: const Color(0xFFF8F9FD),
        appBar: AppBar(
          title: const Text("Knowledge Quiz 6"),
          backgroundColor: Colors.amber.shade800,
          centerTitle: true,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () {
              _flutterTts.stop();
              Navigator.pop(context);
            },
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.history_edu, color: Colors.white),
              onPressed: _showHistoryBottomSheet, // زر عرض السجل المنسدل
            )
          ],
        ),
        body: Column(
          children: [
            LinearProgressIndicator(
              value: (_currentIndex + 1) / _questions.length,
              backgroundColor: Colors.amber.shade100,
              color: Colors.amber.shade800,
              minHeight: 6,
            ),
            
            Container(
              padding: const EdgeInsets.all(15),
              margin: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 10)],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                                children: [
                  _buildHeaderStat("Question", "${_currentIndex + 1}/${_questions.length}", Colors.blue),
                  _buildHeaderStat("Correct", "$_score", Colors.green),
                  _buildHeaderStat("Wrong", "$_wrong", Colors.red),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: [
                    GestureDetector(
                      onTap: () => _speak(q['question']),
                      child: Container(
                        padding: const EdgeInsets.all(25),
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Colors.amber.shade50,
                          borderRadius: BorderRadius.circular(25),
                          border: Border.all(color: Colors.amber.shade200, width: 2),
                        ),
                        child: Column(
                          children: [
                            const Icon(Icons.volume_up_rounded, color: Colors.amber, size: 40),
                            const SizedBox(height: 15),
                            Text(
                              q['question'],
                              textAlign: TextAlign.center,
                              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black87),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 25),
                    ...List.generate(q['options'].length, (index) {
                      return _buildOptionCard(index, q['options'][index], q['answer']);
                    }),
                  ],
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(20),
              child: ElevatedButton(
                onPressed: _isAnswered ? _nextQuestion : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.amber.shade800,
                  minimumSize: const Size(double.infinity, 60),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  disabledBackgroundColor: Colors.grey.shade300,
                ),
                child: Text(
                  _currentIndex == _questions.length - 1 ? "FINISH QUIZ" : "NEXT QUESTION",
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderStat(String title, String value, Color color) {
    return Column(
      children: [
        Text(value, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: color)),
        Text(title, style: const TextStyle(fontSize: 12, color: Colors.grey)),
      ],
    );
  }

  Widget _buildOptionCard(int index, String text, int correctAnswerIndex) {
    Color cardColor = Colors.white;
    Color borderColor = Colors.grey.shade200;
    IconData? feedbackIcon;

    if (_isAnswered) {
      if (index == correctAnswerIndex) {
        cardColor = Colors.green.shade50;
        borderColor = Colors.green;
        feedbackIcon = Icons.check_circle;
      } else if (index == _selectedOptionIndex) {
        cardColor = Colors.red.shade50;
        borderColor = Colors.red;
        feedbackIcon = Icons.cancel;
      }
    }

    return GestureDetector(
      onTap: () => _checkAnswer(index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: borderColor, width: 2),
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 14,
              backgroundColor: borderColor,
              child: Text("${index + 1}", style: const TextStyle(color: Colors.white, fontSize: 12)),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Text(
                text,
                style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w500),
              ),
            ),
            if (feedbackIcon != null) Icon(feedbackIcon, color: borderColor),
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