import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:shared_preferences/shared_preferences.dart'; // تأكد من إضافة المكتبة في pubspec.yaml

class ColoursQuizScreen extends StatefulWidget {
  const ColoursQuizScreen({super.key});

  @override
  State<ColoursQuizScreen> createState() => _ColoursQuizScreenState();
}

class _ColoursQuizScreenState extends State<ColoursQuizScreen> {
  final FlutterTts _tts = FlutterTts();
  int _score = 0;
  final Map<String, bool> _answeredQuestions = {};
  List<String> _scoreHistory = []; // قائمة تخزين السجل

  @override
  void initState() {
    super.initState();
    _initTts();
    _loadScoreHistory(); // تحميل السجل عند فتح الصفحة
  }

  // --- دالات حفظ واسترجاع الدرجات محلياً ---
  Future<void> _loadScoreHistory() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      // مفتاح خاص باختبار الألوان ليكون مستقلاً عن غيره
      _scoreHistory = prefs.getStringList('colours_quiz_history') ?? [];
    });
  }

  Future<void> _saveScoreToHistory() async {
    final prefs = await SharedPreferences.getInstance();
    String timestamp = "${DateTime.now().day}/${DateTime.now().month} ${DateTime.now().hour}:${DateTime.now().minute}";
    String record = "Score: $_score/15 ($timestamp)";
    
    _scoreHistory.insert(0, record); // إضافة النتيجة الجديدة في الأعلى
    if (_scoreHistory.length > 10) _scoreHistory = _scoreHistory.sublist(0, 10); // الاحتفاظ بآخر 10 فقط
    
    await prefs.setStringList('colours_quiz_history', _scoreHistory);
    setState(() {});
  }

  Future<void> _clearHistory() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('colours_quiz_history');
    setState(() => _scoreHistory = []);
  }

  void _initTts() async {
    await _tts.setLanguage("en-US");
    await _tts.setSpeechRate(0.4);
    _speak("Welcome to the Colours Quiz! Answer 15 questions.");
  }

  void _speak(String text) async {
    await _tts.stop();
    await _tts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Colours Quiz", style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
        actions: [
          // زر القائمة المنسدلة للسجل (History)
          PopupMenuButton<String>(
            icon: const Icon(Icons.history_rounded, color: Colors.blueAccent),
            onSelected: (val) {
              if (val == 'clear') _clearHistory();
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
                ..._scoreHistory.map((s) => PopupMenuItem(enabled: false, child: Text(s, style: const TextStyle(fontSize: 13)))),
                const PopupMenuDivider(),
                const PopupMenuItem(value: 'clear', child: Text("Clear History", style: TextStyle(color: Colors.redAccent))),
              ];
            },
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Chip(label: Text("Score: $_score/15", style: const TextStyle(fontWeight: FontWeight.bold))),
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _sectionHeader("1. Choose the Correct Colour (5 pts)"),
            _buildChoiceQuestion("q1", "What colour is the Sun?", ["Yellow", "Red", "Blue"], "Yellow", "☀️"),
            _buildChoiceQuestion("q2", "What colour is the Apple?", ["Green", "Red", "Purple"], "Red", "🍎"),
            _buildChoiceQuestion("q3", "What colour is the Sky?", ["Blue", "Black", "Pink"], "Blue", "☁️"),
            _buildChoiceQuestion("q4", "What colour is the Milk?", ["White", "Yellow", "Brown"], "White", "🥛"),
            _buildChoiceQuestion("q5", "What colour is the Grass?", ["Blue", "Green", "Red"], "Green", "🌿"),

            const Divider(height: 40),

            _sectionHeader("2. Yes or No (5 pts)"),
            _buildYesNoQuestion("q6", "The banana is Blue.", false, "🍌"),
            _buildYesNoQuestion("q7", "The cat is Black.", true, "🐈"),
            _buildYesNoQuestion("q8", "The grapes are Purple.", true, "🍇"),
            _buildYesNoQuestion("q9", "The elephant is Pink.", false, "🐘"),
            _buildYesNoQuestion("q10", "The orange is Orange.", true, "🍊"),

            const Divider(height: 40),

            _sectionHeader("3. Match Word to Colour (5 pts)"),
            const Text("Click the word that matches the colour box:", style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 15),
            _buildMatchingRow("q11", Colors.red, "Red", "m_red"),
            _buildMatchingRow("q12", Colors.blue, "Blue", "m_blue"),
            _buildMatchingRow("q13", Colors.green, "Green", "m_green"),
            _buildMatchingRow("q14", Colors.yellow, "Yellow", "m_yellow"),
            _buildMatchingRow("q15", Colors.brown, "Brown", "m_brown"),

            const SizedBox(height: 40),
            Center(
              child: ElevatedButton(
                onPressed: () {
                  _saveScoreToHistory(); // حفظ الدرجة عند الضغط على إنهاء
                  _showFinalResult();
                },
                style: ElevatedButton.styleFrom(backgroundColor: Colors.blueAccent, padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15)),
                child: const Text("Finish Quiz", style: TextStyle(fontSize: 18, color: Colors.white)),
              ),
            ),
            const SizedBox(height: 50),
          ],
        ),
      ),
    );
  }

  Widget _sectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Text(title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.blueAccent)),
    );
  }

  Widget _buildChoiceQuestion(String id, String question, List<String> options, String correct, String icon) {
    bool isAnswered = _answeredQuestions.containsKey(id);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ListTile(
          leading: Text(icon, style: const TextStyle(fontSize: 24)),
          title: Text(question, style: const TextStyle(fontWeight: FontWeight.w500)),
          onTap: () => _speak(question),
        ),
        Wrap(
          spacing: 10,
          children: options.map((opt) {
            bool isCorrectOpt = opt == correct;
            return ChoiceChip(
              label: Text(opt),
              selected: false,
              onSelected: isAnswered ? null : (selected) {
                if (isCorrectOpt) {
                  setState(() => _score++);
                  _speak("Correct! $opt");
                } else {
                  _speak("Wrong, try again");
                }
                setState(() => _answeredQuestions[id] = true);
              },
            );
          }).toList(),
        ),
        const SizedBox(height: 10),
      ],
    );
  }

  Widget _buildYesNoQuestion(String id, String question, bool correctAnswer, String icon) {
    bool isAnswered = _answeredQuestions.containsKey(id);
    return ListTile(
      leading: Text(icon, style: const TextStyle(fontSize: 24)),
      title: Text(question),
      onTap: () => _speak(question),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            icon: const Icon(Icons.check_circle, color: Colors.green),
            onPressed: isAnswered ? null : () {
              if (correctAnswer == true) setState(() => _score++);
              _speak(correctAnswer == true ? "Yes, correct" : "No, wrong");
              setState(() => _answeredQuestions[id] = true);
            },
          ),
          IconButton(
            icon: const Icon(Icons.cancel, color: Colors.red),
            onPressed: isAnswered ? null : () {
              if (correctAnswer == false) setState(() => _score++);
              _speak(correctAnswer == false ? "Yes, correct" : "No, wrong");
              setState(() => _answeredQuestions[id] = true);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildMatchingRow(String id, Color color, String word, String key) {
    bool isAnswered = _answeredQuestions.containsKey(id);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          Container(width: 40, height: 40, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(8), border: Border.all(color: Colors.grey.shade300))),
          const SizedBox(width: 20),
          Expanded(
            child: OutlinedButton(
              onPressed: isAnswered ? null : () {
                setState(() {
                  _score++;
                  _answeredQuestions[id] = true;
                });
                _speak(word);
              },
              child: Text(word),
            ),
          )
        ],
      ),
    );
  }

  void _showFinalResult() {
    _speak("Finish! Your score is $_score out of 15");
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text("Quiz Result 🎉"),
        content: Text("You got $_score / 15\n\nResult has been saved to history.", style: const TextStyle(fontSize: 18), textAlign: TextAlign.center),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Close")),
        ],
      ),
    );
  }
}