import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'dart:math';
import 'package:shared_preferences/shared_preferences.dart'; // تأكد من وجود المكتبة

class NumbersQuizScreen extends StatefulWidget {
  const NumbersQuizScreen({super.key});

  @override
  State<NumbersQuizScreen> createState() => _NumbersQuizScreenState();
}

class _NumbersQuizScreenState extends State<NumbersQuizScreen> {
  final FlutterTts _tts = FlutterTts();
  int _questionIndex = 1;
  int _correctAnswers = 0;
  int _wrongAnswers = 0;
  late int _targetNumber;
  late List<int> _options;
  List<String> _scoreHistory = []; // قائمة لتخزين السجل محلياً

  @override
  void initState() {
    super.initState();
    _generateQuestion();
    _loadScoreHistory(); // تحميل السجل عند البدء
  }

  // --- دالات التعامل مع الذاكرة ---
  Future<void> _loadScoreHistory() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _scoreHistory = prefs.getStringList('numbers_quiz_history') ?? [];
    });
  }

  Future<void> _saveScoreToHistory() async {
    final prefs = await SharedPreferences.getInstance();
    String timestamp = "${DateTime.now().day}/${DateTime.now().month} ${DateTime.now().hour}:${DateTime.now().minute}";
    String record = "Score: $_correctAnswers/10 ($timestamp)";
    
    _scoreHistory.insert(0, record); // إضافة النتيجة الجديدة في البداية
    if (_scoreHistory.length > 10) _scoreHistory = _scoreHistory.sublist(0, 10); // حفظ آخر 10 فقط
    
    await prefs.setStringList('numbers_quiz_history', _scoreHistory);
    setState(() {});
  }

  Future<void> _clearHistory() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('numbers_quiz_history');
    setState(() => _scoreHistory = []);
  }

  // --- منطق الاختبار ---
  void _generateQuestion() {
    setState(() {
      _targetNumber = Random().nextInt(10) + 1;
      _options = [_targetNumber];
      while (_options.length < 4) {
        int randomNum = Random().nextInt(10) + 1;
        if (!_options.contains(randomNum)) _options.add(randomNum);
      }
      _options.shuffle();
    });
    _tts.speak("Count the dots and choose the correct number");
  }

  void _checkAnswer(int selected) {
    bool isCorrect = selected == _targetNumber;
    if (isCorrect) {
      _correctAnswers++;
      _tts.speak("Excellent!");
    } else {
      _wrongAnswers++;
      _tts.speak("Try again");
    }
    _showResultEffect(isCorrect);
  }

  void _showResultEffect(bool isCorrect) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => Center(
        child: Icon(
          isCorrect ? Icons.star_rounded : Icons.sentiment_dissatisfied_rounded,
          color: isCorrect ? Colors.amber : Colors.grey,
          size: 120,
        ),
      ),
    );

    Future.delayed(const Duration(milliseconds: 1000), () {
      // ignore: use_build_context_synchronously
      Navigator.pop(context);
      if (_questionIndex < 10) {
        setState(() { _questionIndex++; _generateQuestion(); });
      } else {
        _saveScoreToHistory(); // حفظ النتيجة عند الانتهاء
        _showFinalReport();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: Text("Number Quiz - $_questionIndex/10"),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
        actions: [
          // زر القائمة المنسدلة للسجل
          PopupMenuButton<String>(
            icon: const Icon(Icons.history_rounded, color: Colors.white),
            onSelected: (value) {
              if (value == 'clear') _clearHistory();
            },
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            itemBuilder: (context) {
              if (_scoreHistory.isEmpty) {
                return [const PopupMenuItem(enabled: false, child: Text("No records yet 📭"))];
              }
              return [
                const PopupMenuItem(
                  enabled: false,
                  child: Text("Recent Scores 🏆", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blueAccent)),
                ),
                const PopupMenuDivider(),
                ..._scoreHistory.map((item) => PopupMenuItem(
                  enabled: false,
                  child: Text(item, style: const TextStyle(fontSize: 13)),
                )),
                const PopupMenuDivider(),
                const PopupMenuItem(
                  value: 'clear',
                  child: Text("Clear History", style: TextStyle(color: Colors.redAccent)),
                ),
              ];
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text("How many dots?", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 10)],
              ),
              child: Wrap(
                spacing: 15, runSpacing: 15,
                alignment: WrapAlignment.center,
                children: List.generate(_targetNumber, (index) => 
                  const Icon(Icons.circle, size: 35, color: Colors.blueAccent)
                ),
              ),
            ),
            const SizedBox(height: 40),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, crossAxisSpacing: 15, mainAxisSpacing: 15, childAspectRatio: 1.5,
              ),
              itemCount: 4,
              itemBuilder: (context, index) => ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.blueAccent,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                ),
                onPressed: () => _checkAnswer(_options[index]),
                child: Text(_options[index].toString(), style: const TextStyle(fontSize: 30, fontWeight: FontWeight.w900)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showFinalReport() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text("Done! 🎉", textAlign: TextAlign.center),
        content: Text("Correct: $_correctAnswers\nWrong: $_wrongAnswers\n\nScore saved to history."),
        actions: [
          TextButton(
            onPressed: () => Navigator.popUntil(context, (route) => route.isFirst),
            child: const Text("Home"),
          )
        ],
      ),
    );
  }
}