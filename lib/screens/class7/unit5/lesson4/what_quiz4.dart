import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:shared_preferences/shared_preferences.dart'; // مكتبة التخزين
import 'dart:convert'; // للتعامل مع البيانات
import 'package:intl/intl.dart'; // لتنسيق التاريخ والوقت

class WhatQuiz4 extends StatefulWidget {
  const WhatQuiz4({super.key});

  @override
  State<WhatQuiz4> createState() => _WhatQuiz4State();
}

class _WhatQuiz4State extends State<WhatQuiz4> {
  final FlutterTts _flutterTts = FlutterTts();
  int _currentQuestionIndex = 0;
  int _correctAnswers = 0;
  int _wrongAnswers = 0;
  int? _selectedOptionIndex;
  bool _isAnswered = false;

  final List<Map<String, dynamic>> _questions = [
    {"q": "Ali ...... up at six o'clock.", "options": ["get", "gets", "getting"], "correct": 1},
    {"q": "Tom ...... to school at nine.", "options": ["come", "comes", "coming"], "correct": 1},
    {"q": "I ...... my homework every day.", "options": ["do", "does", "doing"], "correct": 0},
    {"q": "She ...... her teeth in the morning.", "options": ["brush", "brushes", "brushies"], "correct": 1},
    {"q": "They ...... to the park on Fridays.", "options": ["go", "goes", "going"], "correct": 0},
    {"q": "The bird ...... in the sky.", "options": ["fly", "flys", "flies"], "correct": 2},
    {"q": "He ...... TV in the evening.", "options": ["watch", "watches", "watchs"], "correct": 1},
    {"q": "We ...... English at school.", "options": ["study", "studies", "studying"], "correct": 0},
    {"q": "My mom ...... delicious food.", "options": ["cook", "cooks", "cooking"], "correct": 1},
    {"q": "The cat ...... milk.", "options": ["drink", "drinks", "drinking"], "correct": 1},
    {"q": "Ali and Tom ...... football.", "options": ["play", "plays", "playing"], "correct": 0},
    {"q": "Sara ...... to bed at ten.", "options": ["go", "goes", "goes to"], "correct": 1},
    {"q": "A mechanic ...... cars.", "options": ["fix", "fixs", "fixes"], "correct": 2},
    {"q": "You ...... very fast.", "options": ["run", "runs", "running"], "correct": 0},
    {"q": "The sun ...... in the morning.", "options": ["rise", "rises", "rising"], "correct": 1},
    {"q": "He ...... his father at work.", "options": ["help", "helps", "helping"], "correct": 1},
    {"q": "We ...... our faces every day.", "options": ["wash", "washes", "washing"], "correct": 0},
    {"q": "She ...... a lot of books.", "options": ["read", "reads", "reading"], "correct": 1},
    {"q": "They ...... a new car.", "options": ["have", "has", "having"], "correct": 0},
    {"q": "It ...... rain in winter.", "options": ["do", "does", "doing"], "correct": 1},
  ];

  // --- دوال تخزين وعرض السجل ---
  Future<void> _saveResult() async {
    final prefs = await SharedPreferences.getInstance();
    // مفتاح فريد لضمان استقلالية WhatQuiz4
    List<String> history = prefs.getStringList('WhatQuiz4_History') ?? [];
    
    Map<String, dynamic> result = {
      'score': _correctAnswers,
      'total': _questions.length,
      'date': DateFormat('yyyy/MM/dd - hh:mm a').format(DateTime.now()),
    };
    
    history.add(jsonEncode(result));
    await prefs.setStringList('WhatQuiz4_History', history);
  }

  void _showHistory() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> historyJson = prefs.getStringList('WhatQuiz4_History') ?? [];
    List<Map<String, dynamic>> history = historyJson.map((e) => jsonDecode(e) as Map<String, dynamic>).toList();

    showModalBottomSheet(
      // ignore: use_build_context_synchronously
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(25))),
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text("Quiz History - سجل النتائج", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.teal)),
            const Divider(),
            Expanded(
              child: history.isEmpty 
                ? const Center(child: Text("No history found yet."))
                : ListView.builder(
                    itemCount: history.length,
                    itemBuilder: (context, index) {
                      final item = history.reversed.toList()[index];
                      return Card(
                        margin: const EdgeInsets.only(bottom: 10),
                        child: ListTile(
                          leading: const Icon(Icons.check_circle_outline, color: Colors.teal),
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
  // ---------------------------

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() async {
    await _flutterTts.setLanguage("en-US");
    await _flutterTts.setSpeechRate(0.5);
  }

  Future<void> _speak(String text) async {
    await _flutterTts.stop(); 
    await _flutterTts.speak(text);
  }

  void _speakQuestion() {
    _speak(_questions[_currentQuestionIndex]['q']);
  }

  void _checkAnswer(int index) {
    if (_isAnswered) return;
    setState(() {
      _selectedOptionIndex = index;
      _isAnswered = true;
      if (index == _questions[_currentQuestionIndex]['correct']) {
        _correctAnswers++;
        _speak("Correct");
      } else {
        _wrongAnswers++;
        _speak("Wrong answer");
      }
    });
  }

  void _nextQuestion() {
    if (_currentQuestionIndex < _questions.length - 1) {
      setState(() {
        _currentQuestionIndex++;
        _selectedOptionIndex = null;
        _isAnswered = false;
      });
    } else {
      _saveResult(); // حفظ النتيجة عند الانتهاء
      _showFinalResult();
    }
  }

  void _showFinalResult() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text("Quiz Finished! 🏆", textAlign: TextAlign.center),
        content: Text("Score: $_correctAnswers / ${_questions.length}", 
              textAlign: TextAlign.center, style: const TextStyle(fontSize: 20)),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text("Close"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    var currentQ = _questions[_currentQuestionIndex];
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text("Knowledge Quiz"),
        backgroundColor: Colors.teal,
        centerTitle: true,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: _showHistory, // زر عرض القائمة المنسدلة للتاريخ
          )
        ],
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              color: Colors.teal,
              borderRadius: BorderRadius.only(bottomLeft: Radius.circular(30), bottomRight: Radius.circular(30)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildStatBox("Questions", "${_currentQuestionIndex + 1}/${_questions.length}", Colors.white),
                _buildStatBox("Correct", "$_correctAnswers", Colors.greenAccent),
                _buildStatBox("Wrong", "$_wrongAnswers", Colors.orangeAccent),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(25),
              child: Column(
                children: [
                  GestureDetector(
                    onTap: _speakQuestion,
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
                      ),
                      child: Column(
                        children: [
                          const Icon(Icons.volume_up, color: Colors.teal, size: 30),
                          const SizedBox(height: 10),
                          const Text("Tap to Listen", style: TextStyle(color: Colors.teal, fontSize: 12, fontWeight: FontWeight.bold)),
                          const SizedBox(height: 10),
                          Text(
                            currentQ['q'],
                            textAlign: TextAlign.center,
                            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.blueGrey),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
                  ...List.generate(currentQ['options'].length, (index) {
                    return _buildOption(index, currentQ['options'][index], currentQ['correct']);
                  }),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: _isAnswered ? _nextQuestion : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  disabledBackgroundColor: Colors.grey.shade300,
                ),
                child: Text(
                  _currentQuestionIndex == _questions.length - 1 ? "Show Results" : "Next Question",
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatBox(String label, String value, Color color) {
    return Column(
      children: [
        Text(label, style: const TextStyle(color: Colors.white70, fontSize: 12)),
        const SizedBox(height: 4),
        Text(value, style: TextStyle(color: color, fontSize: 18, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildOption(int index, String text, int correctIndex) {
    Color cardColor = Colors.white;
    Color textColor = Colors.black87;
    IconData? icon;

    if (_isAnswered) {
      if (index == correctIndex) {
        cardColor = Colors.green.shade100;
        textColor = Colors.green.shade800;
        icon = Icons.check_circle;
      } else if (_selectedOptionIndex == index) {
        cardColor = Colors.red.shade100;
        textColor = Colors.red.shade800;
        icon = Icons.cancel;
      }
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: InkWell(
        onTap: () => _checkAnswer(index),
        borderRadius: BorderRadius.circular(15),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
          decoration: BoxDecoration(
            color: cardColor,
            borderRadius: BorderRadius.circular(15),
            border: Border.all(
              color: _isAnswered && index == correctIndex ? Colors.green : Colors.transparent,
              width: 2,
            ),
            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 5)],
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              Text(
                text, 
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: textColor)
              ),
              if (icon != null) 
                Align(
                  alignment: Alignment.centerRight,
                  child: Icon(icon, color: textColor),
                ),
            ],
          ),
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