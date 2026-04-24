import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'dart:async';
import 'package:shared_preferences/shared_preferences.dart'; // تأكد من إضافة هذه المكتبة في pubspec.yaml
import 'dart:convert';
import 'package:intl/intl.dart';

class WayQuiz1 extends StatefulWidget {
  const WayQuiz1({super.key});

  @override
  State<WayQuiz1> createState() => _WayQuiz1State();
}

class _WayQuiz1State extends State<WayQuiz1> {
  final FlutterTts _flutterTts = FlutterTts();
  int currentStage = 1;
  int currentMcqIndex = 0;
  int currentSpellingIndex = 0;
  
  // نظام الإحصائيات
  int correctAnswers = 0;
  int wrongAnswers = 0;

  List<String> userLetters = [];
  List<String> shuffledDays = [];

  final List<String> daysOrdered = ["Saturday", "Sunday", "Monday", "Tuesday", "Wednesday", "Thursday", "Friday"];

  final List<Map<String, dynamic>> mcqQuestions = [
    {"q": "How many days are in a week?", "a": "7", "options": ["5", "6", "7", "8"]},
    {"q": "How many days are in a month?", "a": "30 or 31", "options": ["20", "30 or 31", "40", "15"]},
    {"q": "How many days in March?", "a": "31", "options": ["28", "30", "31", "29"]},
    {"q": "How many days in a year?", "a": "365", "options": ["300", "350", "365", "400"]},
    {"q": "How many days in October?", "a": "31", "options": ["30", "31", "28", "29"]},
    {"q": "How many days in February?", "a": "28/29", "options": ["30", "31", "28/29", "25"]},
    {"q": "How many months in a year?", "a": "12", "options": ["10", "11", "12", "13"]},
    {"q": "What is the first month?", "a": "January", "options": ["March", "January", "May", "June"]},
    {"q": "What is the last month?", "a": "December", "options": ["October", "November", "December", "January"]},
    {"q": "Which month has 28 days?", "a": "February", "options": ["April", "June", "February", "August"]},
  ];

  final List<Map<String, String>> spellingWords = [
    {"word": "SATURDAY", "shuffled": "URDASATY"},
    {"word": "MONDAY", "shuffled": "DNAMOY"},
    {"word": "FRIDAY", "shuffled": "YADIRF"},
  ];

  @override
  void initState() {
    super.initState();
    shuffledDays = List.from(daysOrdered)..shuffle();
  }

  // --- دالة حفظ الدرجات ---
  Future<void> _saveFinalScore() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> history = prefs.getStringList('way_quiz1_history') ?? [];
    
    Map<String, dynamic> scoreData = {
      "date": DateFormat('yyyy/MM/dd - kk:mm').format(DateTime.now()),
      "correct": correctAnswers,
      "wrong": wrongAnswers,
    };
    
    history.insert(0, jsonEncode(scoreData));
    await prefs.setStringList('way_quiz1_history', history);
  }

  // --- دالة عرض الدرجات السابقة ---
  void _showHistory() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> history = prefs.getStringList('way_quiz1_history') ?? [];
    
    showModalBottomSheet(
      // ignore: use_build_context_synchronously
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(25))),
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text("Score History سجل الدرجات", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const Divider(),
            Expanded(
              child: history.isEmpty 
                ? const Center(child: Text("No records found"))
                : ListView.builder(
                    itemCount: history.length,
                    itemBuilder: (context, index) {
                      Map<String, dynamic> data = jsonDecode(history[index]);
                      return ListTile(
                        leading: const Icon(Icons.stars, color: Colors.orange),
                        title: Text("Correct: ${data['correct']} | Wrong: ${data['wrong']}"),
                        subtitle: Text(data['date']),
                      );
                    },
                  ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _speak(String text) async {
    await _flutterTts.setLanguage("en-US");
    await _flutterTts.setPitch(1.1);
    await _flutterTts.speak(text);
  }

  void _nextStage() {
    setState(() {
      if (currentStage < 3) currentStage++;
    });
    _speak("Excellent! Moving to stage $currentStage");
    
    if (currentStage == 2) {
      Future.delayed(const Duration(milliseconds: 500), () => _speak(mcqQuestions[0]['q']));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: Text("Quiz Master - Stage $currentStage", style: const TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: _getStageColor(),
        centerTitle: true,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.history_rounded),
            onPressed: _showHistory, // زر عرض الدرجات السابقة
          )
        ],
      ),
      body: Column(
        children: [
          _buildScoreBoard(),
          LinearProgressIndicator(
            value: currentStage / 3,
            backgroundColor: Colors.grey.shade200,
            color: _getStageColor(),
            minHeight: 8,
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: _buildCurrentStage(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildScoreBoard() {
    return Container(
      margin: const EdgeInsets.all(15),
      padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _scoreItem("Correct", correctAnswers.toString(), Colors.green),
          Container(width: 1, height: 30, color: Colors.grey.shade200),
          _scoreItem("Wrong", wrongAnswers.toString(), Colors.red),
          Container(width: 1, height: 30, color: Colors.grey.shade200),
          _scoreItem("Progress", "${((currentMcqIndex + 1) / 10 * 100).toInt()}%", Colors.blue),
        ],
      ),
    );
  }

  Widget _scoreItem(String label, String value, Color color) {
    return Column(
      children: [
        Text(value, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: color)),
        Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
      ],
    );
  }

  Color _getStageColor() {
    if (currentStage == 1) return Colors.blueAccent;
    if (currentStage == 2) return Colors.orangeAccent;
    return Colors.purpleAccent;
  }

  Widget _buildCurrentStage() {
    if (currentStage == 1) return _stageOrdering();
    if (currentStage == 2) return _stageMCQ();
    return _stageSpelling();
  }

  Widget _stageOrdering() {
    return Column(
      children: [
        const Text("Arrange the Days", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        const SizedBox(height: 20),
        ReorderableListView(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          onReorder: (oldIdx, newIdx) {
            setState(() {
              if (newIdx > oldIdx) newIdx -= 1;
              final item = shuffledDays.removeAt(oldIdx);
              shuffledDays.insert(newIdx, item);
            });
          },
          children: shuffledDays.map((day) => Card(
            key: ValueKey(day),
            elevation: 2,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              leading: const Icon(Icons.drag_handle, color: Colors.blueAccent),
              title: Text(day, style: const TextStyle(fontWeight: FontWeight.w600)),
            ),
          )).toList(),
        ),
        const SizedBox(height: 30),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blueAccent, 
            padding: const EdgeInsets.symmetric(horizontal: 60, vertical: 15),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30))
          ),
          onPressed: () {
            if (shuffledDays[0] == "Saturday") {
              _nextStage();
            } else {
              _speak("Remember, our week starts with Saturday!");
            }
          },
          child: const Text("Check Order", style: TextStyle(color: Colors.white, fontSize: 16)),
        )
      ],
    );
  }

  Widget _stageMCQ() {
    var question = mcqQuestions[currentMcqIndex];
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(color: Colors.orange.withOpacity(0.1), borderRadius: BorderRadius.circular(20)),
          child: Column(
            children: [
              IconButton(
                icon: const Icon(Icons.volume_up, color: Colors.orange, size: 30),
                onPressed: () => _speak(question['q']),
              ),
              Text(question['q'], style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold), textAlign: TextAlign.center),
            ],
          ),
        ),
        const SizedBox(height: 30),
        ...question['options'].map<Widget>((opt) => Padding(
          padding: const EdgeInsets.only(bottom: 15),
          child: InkWell(
            onTap: () {
              if (opt == question['a']) {
                setState(() => correctAnswers++);
                _speak("Correct answer!");
                if (currentMcqIndex < mcqQuestions.length - 1) {
                  setState(() => currentMcqIndex++);
                  Future.delayed(const Duration(milliseconds: 600), () => _speak(mcqQuestions[currentMcqIndex]['q']));
                } else {
                  _nextStage();
                }
              } else {
                setState(() => wrongAnswers++);
                _speak("Wrong, try again!");
              }
            },
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: Colors.orangeAccent.withOpacity(0.3)),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 5)],
              ),
              child: Text(opt, style: const TextStyle(fontSize: 18), textAlign: TextAlign.center),
            ),
          ),
        )).toList(),
      ],
    );
  }

  Widget _stageSpelling() {
    var data = spellingWords[currentSpellingIndex];
    return Column(
      children: [
        const Text("Stage 3: Spelling Time", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        IconButton(icon: const Icon(Icons.psychology, color: Colors.purple), onPressed: () => _speak("Spell the word ${data['word']}")),
        const SizedBox(height: 30),
        Container(
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15), border: Border.all(color: Colors.purple.shade100)),
          child: Text(userLetters.join(""), style: const TextStyle(fontSize: 35, fontWeight: FontWeight.bold, color: Colors.purple, letterSpacing: 5)),
        ),
        const SizedBox(height: 40),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: data['shuffled']!.split('').map((char) => ActionChip(
            backgroundColor: Colors.purple.shade50,
            label: Text(char, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            onPressed: () {
              setState(() => userLetters.add(char));
              _speak(char);
              if (userLetters.join("") == data['word']) {
                setState(() => correctAnswers++);
                _speak("Great spelling!");
                Timer(const Duration(seconds: 1), () {
                  if (currentSpellingIndex < spellingWords.length - 1) {
                    setState(() {
                      currentSpellingIndex++;
                      userLetters.clear();
                    });
                  } else {
                    _saveFinalScore(); // حفظ النتيجة عند الاكتمال
                    _showFinalDialog();
                  }
                });
              } else if (userLetters.length >= data['word']!.length) {
                 setState(() => wrongAnswers++);
                 _speak("Wrong spelling, try again");
                 setState(() => userLetters.clear());
              }
            },
          )).toList(),
        ),
        const SizedBox(height: 30),
        TextButton.icon(onPressed: () => setState(() => userLetters.clear()), icon: const Icon(Icons.refresh, color: Colors.red), label: const Text("Reset Letters", style: TextStyle(color: Colors.red))),
      ],
    );
  }

  void _showFinalDialog() {
    _speak("You are a hero! You finished the quiz with $correctAnswers correct answers!");
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text("🎉 MISSION COMPLETE 🎉", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.green)),
            const SizedBox(height: 20),
            _scoreItem("Total Correct", correctAnswers.toString(), Colors.green),
            const SizedBox(height: 10),
            _scoreItem("Total Wrong", wrongAnswers.toString(), Colors.red),
            const SizedBox(height: 20),
            const Text("Your score has been saved to history!", textAlign: TextAlign.center, style: TextStyle(color: Colors.grey)),
          ],
        ),
        actions: [
          Center(
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.green, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20))),
              onPressed: () {
                Navigator.pop(ctx);
                Navigator.pop(context);
              }, 
              child: const Text("I'm a Pro!", style: TextStyle(color: Colors.white)),
            ),
          ),
        ],
      ),
    );
  }
}