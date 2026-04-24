import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:shared_preferences/shared_preferences.dart'; // ✅ مكتبة التخزين المحلي

class Unit2TestScreen extends StatefulWidget {
  const Unit2TestScreen({super.key});

  @override
  State<Unit2TestScreen> createState() => _Unit2TestScreenState();
}

class _Unit2TestScreenState extends State<Unit2TestScreen> {
  final FlutterTts flutterTts = FlutterTts();
  int currentQuestionIndex = 0;
  int score = 0;
  int wrongAnswers = 0;
  String currentlySpeakingWord = "";
  bool showResult = false;
  String? selectedOption;
  List<String> history = []; // ✅ قائمة لتخزين السجل مؤقتاً

  final List<Map<String, dynamic>> questions = [
    {"question": "How do we say hi?", "options": ["Hello", "Goodbye", "Morning", "Teacher"], "correct": "Hello"},
    {"question": "When the sun rises, we say...", "options": ["Good morning", "Good night", "Afternoon", "Evening"], "correct": "Good morning"},
    {"question": "Leaving a friend?", "options": ["Hello", "Good morning", "Goodbye", "Hi"], "correct": "Goodbye"},
    {"question": "Short for Goodbye is...", "options": ["Hi", "Hello", "Teacher", "'Bye"], "correct": "'Bye"},
    {"question": "Who is this person?", "options": ["Tom", "Anna", "Teacher", "Ali"], "correct": "Teacher"},
    {"question": "In the evening we say...", "options": ["Morning", "Good evening", "Night", "Hi"], "correct": "Good evening"},
    {"question": "What is her name?", "options": ["Tom", "Teacher", "Anna", "Ali"], "correct": "Anna"},
    {"question": "What is his name?", "options": ["Tom", "Anna", "Sara", "Ali"], "correct": "Tom"},
    {"question": "After 12:00 PM we say...", "options": ["Night", "Good morning", "Good afternoon", "Evening"], "correct": "Good afternoon"},
    {"question": "Is he a teacher?", "options": ["Yes", "No", "Hello", "Bye"], "correct": "Yes"},
    {"question": "Friendly greeting:", "options": ["Hi", "Bye", "Teacher", "Night"], "correct": "Hi"},
    {"question": "When it's dark outside...", "options": ["Good morning", "Hello", "Good evening", "Hi"], "correct": "Good evening"},
    {"question": "Before sleep we say...", "options": ["Hello", "Good night", "Hi", "Morning"], "correct": "Good night"},
    {"question": "Going home?", "options": ["Hello", "Goodbye", "Hi", "Morning"], "correct": "Goodbye"},
    {"question": "Who helps you learn?", "options": ["Cat", "Sun", "Teacher", "Apple"], "correct": "Teacher"},
  ];

  @override
  void initState() {
    super.initState();
    _setupTts();
    _loadHistory(); // ✅ تحميل السجل عند فتح الصفحة
  }

  // ✅ وظيفة تحميل السجل من ذاكرة الهاتف
  Future<void> _loadHistory() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      history = prefs.getStringList('unit2_greeting_history') ?? [];
    });
  }

  // ✅ وظيفة حفظ الدرجة الجديدة
  Future<void> _saveScore(int finalScore) async {
    final prefs = await SharedPreferences.getInstance();
    String timestamp = DateTime.now().toString().substring(0, 16); // تاريخ ووقت المحاولة
    history.insert(0, "Score: $finalScore/15 | Date: $timestamp"); // إضافة الجديد في البداية
    await prefs.setStringList('unit2_greeting_history', history);
  }

  Future<void> _setupTts() async {
    await flutterTts.setLanguage("en-US");
    await flutterTts.setSpeechRate(0.4);
    await flutterTts.setPitch(1.3);

    flutterTts.setProgressHandler((text, start, end, word) {
      if (mounted) setState(() => currentlySpeakingWord = word.replaceAll(RegExp(r'[^\w]'), '').toLowerCase());
    });
    flutterTts.setCompletionHandler(() {
      if (mounted) setState(() => currentlySpeakingWord = "");
    });
  }

  Future<void> _speak(String text) async {
    await flutterTts.stop();
    await flutterTts.speak(text);
  }

  void _handleAnswer(String selected) async {
    if (selectedOption != null) return; 

    setState(() => selectedOption = selected);
    bool isCorrect = selected == questions[currentQuestionIndex]["correct"];

    if (isCorrect) {
      score++;
      _speak("Great!");
    } else {
      wrongAnswers++;
      _speak("Oh no!");
    }

    Future.delayed(const Duration(milliseconds: 1500), () {
      if (mounted) {
        if (currentQuestionIndex < questions.length - 1) {
          setState(() {
            currentQuestionIndex++;
            selectedOption = null;
          });
        } else {
          _saveScore(score); // ✅ حفظ الدرجة عند الانتهاء
          setState(() => showResult = true);
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF9C4),
      body: SafeArea(
        child: Column(
          children: [
            _buildTopBar(),
            Expanded(
              child: Center(
                child: Container(
                  width: double.infinity,
                  constraints: BoxConstraints(
                    maxHeight: MediaQuery.of(context).size.height * 0.85,
                  ),
                  margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(40),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.orange.withValues(alpha: 0.1),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      )
                    ],
                    border: Border.all(color: Colors.white, width: 6),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(34),
                    child: showResult ? _buildKidResult() : _buildKidQuiz(),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopBar() {
    return Padding(
      padding: const EdgeInsets.all(15.0),
      child: Row(
        children: [
          Material(
            elevation: 4,
            shape: const CircleBorder(),
            clipBehavior: Clip.antiAlias,
            child: CircleAvatar(
              backgroundColor: Colors.white,
              child: IconButton(
                icon: const Icon(Icons.close, color: Colors.red),
                onPressed: () => Navigator.pop(context),
              ),
            ),
          ),
          const Spacer(),
          _statusChip("🎯", "$score", Colors.green),
          const SizedBox(width: 10),
          _statusChip("📝", "${currentQuestionIndex + 1}/15", Colors.orange),
        ],
      ),
    );
  }

  Widget _buildKidQuiz() {
    var q = questions[currentQuestionIndex];
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        GestureDetector(
          onTap: () => _speak(q["question"]),
          child: Container(
            padding: const EdgeInsets.all(20),
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.orange.withValues(alpha: 0.1),
              borderRadius: const BorderRadius.vertical(top: Radius.circular(34)),
            ),
            child: Column(
              children: [
                const Icon(Icons.volume_up_rounded, color: Colors.orange, size: 50),
                const SizedBox(height: 10),
                const Text("Tap to listen! 👂", 
                  style: TextStyle(fontSize: 16, color: Colors.orangeAccent, fontWeight: FontWeight.bold)),
                const SizedBox(height: 15),
                _buildAnimatedText(q["question"]),
              ],
            ),
          ),
        ),
        const Spacer(),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Column(
            children: q["options"].map<Widget>((opt) => _buildKidOption(opt)).toList(),
          ),
        ),
        const Spacer(),
      ],
    );
  }

  Widget _buildKidOption(String text) {
    bool isSelected = selectedOption == text;
    bool isCorrect = text == questions[currentQuestionIndex]["correct"];
    
    Color btnColor = const Color(0xFF64B5F6);
    if (isSelected) btnColor = isCorrect ? Colors.green : Colors.red;

    return GestureDetector(
      onTap: selectedOption == null ? () => _handleAnswer(text) : null,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.symmetric(vertical: 18),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: btnColor,
          borderRadius: BorderRadius.circular(25),
          boxShadow: [
            BoxShadow(color: btnColor.withValues(alpha: 0.1), blurRadius: 8, offset: const Offset(0, 4))
          ],
        ),
        child: Text(
          text,
          style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  Widget _buildKidResult() {
    return SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(height: 20),
          const Text("🏆", style: TextStyle(fontSize: 80)),
          const Text("FANTASTIC!", 
            style: TextStyle(fontSize: 32, fontWeight: FontWeight.w900, color: Colors.orange)),
          Text("Current Score: $score / 15", style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          const Divider(height: 40, thickness: 2, indent: 40, endIndent: 40),
          
          // ✅ عرض سجل المحاولات السابقة
          const Text("📜 Your Previous Attempts:", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 10),
          Container(
            height: 150,
            margin: const EdgeInsets.symmetric(horizontal: 20),
            decoration: BoxDecoration(
              color: Colors.grey.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: history.isEmpty 
              ? const Center(child: Text("No history yet"))
              : ListView.builder(
                  padding: const EdgeInsets.all(10),
                  itemCount: history.length,
                  itemBuilder: (context, index) => Text(history[index], textAlign: TextAlign.center, style: const TextStyle(fontSize: 14)),
                ),
          ),
          
          const SizedBox(height: 20),
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
              decoration: BoxDecoration(
                color: Colors.green,
                borderRadius: BorderRadius.circular(50),
                border: Border.all(color: Colors.white, width: 4),
              ),
              child: const Text("FINISH 🌈", 
                style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _statusChip(String emoji, String val, Color col) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [BoxShadow(color: col.withValues(alpha: 0.1), blurRadius: 4)],
      ),
      child: Text("$emoji $val", 
        style: TextStyle(fontWeight: FontWeight.bold, color: col, fontSize: 16)),
    );
  }

  Widget _buildAnimatedText(String text) {
    List<String> words = text.split(" ");
    return Wrap(
      alignment: WrapAlignment.center,
      children: words.map((word) {
        bool isCurrent = currentlySpeakingWord == word.replaceAll(RegExp(r'[^\w]'), '').toLowerCase();
        return Text(
          "$word ",
          style: TextStyle(
            fontSize: 28, 
            fontWeight: FontWeight.bold, 
            color: isCurrent ? Colors.pinkAccent : Colors.black87,
            decoration: isCurrent ? TextDecoration.underline : TextDecoration.none,
          ),
        );
      }).toList(),
    );
  }
}