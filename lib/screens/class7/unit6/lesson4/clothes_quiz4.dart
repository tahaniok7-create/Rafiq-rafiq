import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:shared_preferences/shared_preferences.dart'; // مكتبة التخزين
import 'dart:convert'; // للتعامل مع JSON
import 'package:intl/intl.dart'; // لتنسيق الوقت
import 'dart:async';

class ClothesQuiz4 extends StatefulWidget {
  const ClothesQuiz4({super.key});

  @override
  State<ClothesQuiz4> createState() => _ClothesQuiz4State();
}

class _ClothesQuiz4State extends State<ClothesQuiz4> {
  final FlutterTts _flutterTts = FlutterTts();
  int _currentQuestionIndex = 0;
  int _correctAnswers = 0;
  int _wrongAnswers = 0;
  bool _isAnswered = false;
  int? _selectedOptionIndex;

  // قائمة الأسئلة
  final List<Map<String, dynamic>> _questions = [
    {"emoji": "👕", "en": "T-shirt", "options": ["T-shirt", "Coat", "Dress", "Shorts"]},
    {"emoji": "👖", "en": "Trousers", "options": ["Socks", "Trousers", "Cap", "Gloves"]},
    {"emoji": "👗", "en": "Dress", "options": ["Skirt", "Suit", "Dress", "Belt"]},
    {"emoji": "🧥", "en": "Coat", "options": ["Vest", "Coat", "Shirt", "Pyjamas"]},
    {"emoji": "🩳", "en": "Shorts", "options": ["Shorts", "Jeans", "Scarf", "Boots"]},
    {"emoji": "👟", "en": "Shoes", "options": ["Slippers", "Sandals", "Shoes", "Heels"]},
    {"emoji": "🧢", "en": "Cap", "options": ["Sun hat", "Beanie", "Cap", "Helmet"]},
    {"emoji": "🧣", "en": "Scarf", "options": ["Tie", "Scarf", "Belt", "Gloves"]},
    {"emoji": "🧤", "en": "Gloves", "options": ["Socks", "Mittens", "Gloves", "Watch"]},
    {"emoji": "👔", "en": "Tie", "options": ["Shirt", "Tie", "Blazer", "Suit"]},
    {"emoji": "👞", "en": "Shoes", "options": ["Boots", "Shoes", "Flip-flops", "Slippers"]},
    {"emoji": "👓", "en": "Glasses", "options": ["Watch", "Ring", "Glasses", "Necklace"]},
    {"emoji": "👜", "en": "Handbag", "options": ["Backpack", "Wallet", "Handbag", "Suitcase"]},
    {"emoji": "⌚", "en": "Watch", "options": ["Bracelet", "Watch", "Ring", "Earrings"]},
    {"emoji": "🧦", "en": "Socks", "options": ["Socks", "Gloves", "Shoes", "Boots"]},
    {"emoji": "👘", "en": "Kimono", "options": ["Dress", "Kimono", "Shirt", "Skirt"]},
    {"emoji": "👡", "en": "Sandals", "options": ["Heels", "Sandals", "Boots", "Slippers"]},
    {"emoji": "👒", "en": "Sun hat", "options": ["Cap", "Beanie", "Sun hat", "Tiara"]},
    {"emoji": "🧥", "en": "Jacket", "options": ["Jacket", "Vest", "T-shirt", "Sweater"]},
    {"emoji": "💼", "en": "Briefcase", "options": ["Wallet", "Bag", "Briefcase", "Backpack"]},
  ];

  // --- دوال التخزين والسجل ---
  Future<void> _saveResult() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> history = prefs.getStringList('ClothesQuiz4_History') ?? [];
    
    Map<String, dynamic> result = {
      'score': _correctAnswers,
      'total': _questions.length,
      'date': DateFormat('yyyy/MM/dd - hh:mm a').format(DateTime.now()),
    };
    
    history.add(jsonEncode(result));
    await prefs.setStringList('ClothesQuiz4_History', history);
  }

  void _showHistorySheet() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> historyJson = prefs.getStringList('ClothesQuiz4_History') ?? [];
    List<Map<String, dynamic>> history = historyJson
        .map((e) => jsonDecode(e) as Map<String, dynamic>)
        .toList();

    showModalBottomSheet(
      // ignore: use_build_context_synchronously
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text(
              "Clothes Quiz History", 
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF6C5CE7)),
            ),
            const Divider(),
            Expanded(
              child: history.isEmpty 
                ? const Center(child: Text("No scores recorded yet."))
                : ListView.builder(
                    itemCount: history.length,
                    itemBuilder: (context, index) {
                      final item = history.reversed.toList()[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(vertical: 5),
                        child: ListTile(
                          leading: const Icon(Icons.check_circle, color: Colors.green),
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
    _questions.shuffle();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.5);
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
      if (_questions[_currentQuestionIndex]['options'][index] == _questions[_currentQuestionIndex]['en']) {
        _correctAnswers++;
        _speak("Excellent! ${_questions[_currentQuestionIndex]['en']}");
      } else {
        _wrongAnswers++;
        _speak("Try again! It is a ${_questions[_currentQuestionIndex]['en']}");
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
      _saveResult(); // حفظ النتيجة عند بلوغ النهاية
      _showResultDialog();
    }
  }

  void _showResultDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text("Quiz Finished! 🎉", textAlign: TextAlign.center),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text("Correct: $_correctAnswers ✅", style: const TextStyle(color: Colors.green, fontSize: 18)),
            Text("Wrong: $_wrongAnswers ❌", style: const TextStyle(color: Colors.red, fontSize: 18)),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text("Back to Menu"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    var currentQuestion = _questions[_currentQuestionIndex];

    return Scaffold(
      backgroundColor: const Color(0xFFF0F2F5),
      appBar: AppBar(
        title: Text("Question ${_currentQuestionIndex + 1} / 20", style: const TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFFFF7675),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.history_rounded),
            onPressed: _showHistorySheet, // زر عرض السجل المنسدل
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildScoreBox("Correct", _correctAnswers, Colors.green),
                _buildScoreBox("Wrong", _wrongAnswers, Colors.red),
              ],
            ),
            const SizedBox(height: 30),
            
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 15)],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    GestureDetector(
                      onTap: () => _speak("What is this?"),
                      child: Text(currentQuestion['emoji'], style: const TextStyle(fontSize: 100)),
                    ),
                    const SizedBox(height: 10),
                    const Text("What is this?", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 30),
            
            GridView.builder(
              shrinkWrap: true,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 2.5,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
              itemCount: 4,
              itemBuilder: (context, index) {
                String option = currentQuestion['options'][index];
                bool isCorrect = option == currentQuestion['en'];
                
                Color btnColor = Colors.white;
                if (_isAnswered) {
                  if (isCorrect) {
                    btnColor = Colors.green.shade400;
                  // ignore: curly_braces_in_flow_control_structures
                  } else if (_selectedOptionIndex == index) btnColor = Colors.red.shade400;
                }

                return ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: btnColor,
                    foregroundColor: _isAnswered && (isCorrect || _selectedOptionIndex == index) ? Colors.white : Colors.black87,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                    elevation: 2,
                  ),
                  onPressed: () => _checkAnswer(index),
                  child: Text(option, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                );
              },
            ),
            
            const SizedBox(height: 25),
            
            if (_isAnswered)
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton.icon(
                  onPressed: _nextQuestion,
                  icon: const Icon(Icons.arrow_forward_rounded),
                  label: const Text("Next Question", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF6C5CE7),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildScoreBox(String label, int score, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: color.withOpacity(0.5)),
      ),
      child: Text("$label: $score", style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 16)),
    );
  }

  @override
  void dispose() {
    _flutterTts.stop();
    super.dispose();
  }
}