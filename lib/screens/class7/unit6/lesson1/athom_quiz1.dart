import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:shared_preferences/shared_preferences.dart'; // مكتبة التخزين
import 'dart:convert'; // للتعامل مع البيانات
import 'package:intl/intl.dart'; // لتنسيق الوقت والتاريخ

class AtHomeQuiz1 extends StatefulWidget {
  const AtHomeQuiz1({super.key});

  @override
  State<AtHomeQuiz1> createState() => _AtHomeQuiz1State();
}

class _AtHomeQuiz1State extends State<AtHomeQuiz1> {
  final FlutterTts _flutterTts = FlutterTts();
  int _currentQuestionIndex = 0;
  int _correctAnswers = 0;
  int _wrongAnswers = 0;
  int? _selectedOptionIndex;
  bool _isAnswered = false;

  final List<Map<String, dynamic>> _questions = [
    {"q": "Ali is ...... a book now.", "options": ["reading", "read", "reads", "red"], "correct": 0},
    {"q": "What is she doing? She is ...... TV.", "options": ["watch", "watching", "watches", "watched"], "correct": 1},
    {"q": "Amna and Ali ...... playing football.", "options": ["is", "am", "are", "be"], "correct": 2},
    {"q": "I am ...... my homework.", "options": ["do", "doing", "does", "did"], "correct": 1},
    {"q": "Look! The cat is ...... on the chair.", "options": ["sleeping", "sleeps", "sleep", "slept"], "correct": 0},
    {"q": "We are ...... dinner in the kitchen.", "options": ["cook", "cooking", "cooks", "cooked"], "correct": 1},
    {"q": "They ...... running in the park.", "options": ["is", "are", "am", "was"], "correct": 1},
    {"q": "My mom is ...... the house.", "options": ["cleaning", "clean", "cleans", "cleaned"], "correct": 0},
    {"q": "Is he ...... a car?", "options": ["drive", "driving", "drives", "driver"], "correct": 1},
    {"q": "I am ...... juice.", "options": ["drink", "drinks", "drinking", "drank"], "correct": 2},
    {"q": "Listen! She is ...... a song.", "options": ["sing", "singing", "sings", "sang"], "correct": 1},
    {"q": "Are you ...... English now?", "options": ["studying", "study", "studies", "studied"], "correct": 0},
    {"q": "The birds are ...... in the sky.", "options": ["fly", "flying", "flies", "flew"], "correct": 1},
    {"q": "He is ...... on the bed.", "options": ["sitting", "sit", "sits", "sat"], "correct": 0},
    {"q": "What are they ......?", "options": ["eat", "eating", "eats", "ate"], "correct": 1},
    {"q": "She ...... walking to school.", "options": ["am", "are", "is", "be"], "correct": 2},
    {"q": "The baby is ...... now.", "options": ["crying", "cry", "cries", "cried"], "correct": 0},
    {"q": "We are ...... a new game.", "options": ["play", "playing", "plays", "played"], "correct": 1},
    {"q": "My dad is ...... his car.", "options": ["wash", "washing", "washes", "washed"], "correct": 1},
    {"q": "They are ...... to music.", "options": ["listen", "listens", "listening", "listened"], "correct": 2},
  ];

  // --- دوال التخزين والسجل ---
  Future<void> _saveScore() async {
    final prefs = await SharedPreferences.getInstance();
    // مفتاح فريد لـ AtHomeQuiz1 لضمان استقلالية النتائج
    List<String> history = prefs.getStringList('AtHomeQuiz1_History') ?? [];
    
    Map<String, dynamic> result = {
      'score': _correctAnswers,
      'total': _questions.length,
      'date': DateFormat('yyyy/MM/dd - hh:mm a').format(DateTime.now()),
    };
    
    history.add(jsonEncode(result));
    await prefs.setStringList('AtHomeQuiz1_History', history);
  }

  void _showHistorySheet() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> historyJson = prefs.getStringList('AtHomeQuiz1_History') ?? [];
    List<Map<String, dynamic>> history = historyJson.map((e) => jsonDecode(e) as Map<String, dynamic>).toList();

    showModalBottomSheet(
      // ignore: use_build_context_synchronously
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text("Quiz History - سجل الدرجات", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFFFF7675))),
            const Divider(),
            Expanded(
              child: history.isEmpty 
                ? const Center(child: Text("لا توجد نتائج مسجلة بعد"))
                : ListView.builder(
                    itemCount: history.length,
                    itemBuilder: (context, index) {
                      final item = history.reversed.toList()[index];
                      return ListTile(
                        leading: const Icon(Icons.emoji_events_rounded, color: Colors.amber),
                        title: Text("الدرجة: ${item['score']} / ${item['total']}"),
                        subtitle: Text(item['date']),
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
    _speak(_questions[_currentQuestionIndex]['q']);
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.5);
    _flutterTts.setPitch(1.0);
  }

  Future<void> _speak(String text) async {
    await _flutterTts.stop(); 
    await _flutterTts.speak(text);
  }

  void _handleAnswer(int index) {
    if (_isAnswered) return;
    setState(() {
      _selectedOptionIndex = index;
      _isAnswered = true;
      if (index == _questions[_currentQuestionIndex]['correct']) {
        _correctAnswers++;
      } else {
        _wrongAnswers++;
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
      _speak(_questions[_currentQuestionIndex]['q']);
    } else {
      _saveScore(); // حفظ النتيجة عند الانتهاء
      _showResultDialog();
    }
  }

  void _showResultDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text("Quiz Completed! 🎉", textAlign: TextAlign.center),
        content: Text("Correct: $_correctAnswers\nWrong: $_wrongAnswers", 
          textAlign: TextAlign.center, style: const TextStyle(fontSize: 18)),
        actions: [
          TextButton(
            onPressed: () {
              _flutterTts.stop();
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text("Back to Menu", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    var currentQ = _questions[_currentQuestionIndex];

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),
      appBar: AppBar(
        title: const Text("Knowledge Quiz", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: const Color(0xFFFF7675),
        centerTitle: true,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.history_rounded, color: Colors.white),
            onPressed: _showHistorySheet, // زر السجل
          )
        ],
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white),
          onPressed: () {
            _flutterTts.stop();
            Navigator.pop(context);
          },
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildScoreBox("Correct", _correctAnswers, Colors.green),
                _buildScoreBox("${_currentQuestionIndex + 1}/${_questions.length}", null, Colors.blueGrey),
                _buildScoreBox("Wrong", _wrongAnswers, Colors.red),
              ],
            ),
            const SizedBox(height: 25),
            Material(
              color: Colors.white,
              borderRadius: BorderRadius.circular(25),
              elevation: 2,
              child: InkWell(
                onTap: () => _speak(currentQ['q']),
                borderRadius: BorderRadius.circular(25),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(30),
                  child: Column(
                    children: [
                      const Icon(Icons.volume_up_rounded, color: Color(0xFFFF7675), size: 35),
                      const SizedBox(height: 15),
                      Text(
                        currentQ['q'],
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF2D3436)),
                      ),
                      const SizedBox(height: 10),
                      Text("اضغط هنا للاستماع للسؤال", style: TextStyle(color: Colors.grey.shade400, fontSize: 12)),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 30),
            ...List.generate(4, (index) {
              return _buildOption(index, currentQ['options'][index], currentQ['correct']);
            }),
            const SizedBox(height: 25),
            if (_isAnswered)
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: _nextQuestion,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFF7675),
                    elevation: 5,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  ),
                  child: Text(
                    _currentQuestionIndex < _questions.length - 1 ? "Next Question" : "Show Results",
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildScoreBox(String label, int? value, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Text(
        value != null ? "$label: $value" : label,
        style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 14),
      ),
    );
  }

  Widget _buildOption(int index, String text, int correctIndex) {
    Color cardColor = Colors.white;
    Color borderColor = Colors.grey.shade200;
    Color textColor = const Color(0xFF2D3436);
    IconData? icon;

    if (_isAnswered) {
      if (index == correctIndex) {
        cardColor = Colors.green.shade50;
        borderColor = Colors.green;
        textColor = Colors.green.shade900;
        icon = Icons.check_circle_rounded;
      } else if (_selectedOptionIndex == index) {
        cardColor = Colors.red.shade50;
        borderColor = Colors.red;
        textColor = Colors.red.shade900;
        icon = Icons.cancel_rounded;
      }
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: InkWell(
        onTap: () {
          _handleAnswer(index);
          _speak(text);
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
          decoration: BoxDecoration(
            color: cardColor,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: borderColor, width: 2),
            boxShadow: [
              if (!_isAnswered) const BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2))
            ],
          ),
          child: Row(
            children: [
              CircleAvatar(
                radius: 14,
                backgroundColor: _isAnswered && index == correctIndex ? Colors.green : Colors.grey.shade100,
                child: Text("${index + 1}", style: TextStyle(fontSize: 12, color: _isAnswered && index == correctIndex ? Colors.white : Colors.black54)),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Text(text, style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600, color: textColor)),
              ),
              if (icon != null) Icon(icon, color: borderColor),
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