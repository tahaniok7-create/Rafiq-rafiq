import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:shared_preferences/shared_preferences.dart'; // ✅ إضافة مكتبة التخزين

class ILikeQuiz1 extends StatefulWidget {
  const ILikeQuiz1({super.key});

  @override
  State<ILikeQuiz1> createState() => _ILikeQuiz1State();
}

class _ILikeQuiz1State extends State<ILikeQuiz1> {
  final FlutterTts _tts = FlutterTts();
  int _currentIndex = 0;
  int _score = 0;
  int _wrong = 0;
  bool _isAnswered = false;
  String? _selectedOption;
  List<String> _scoreHistory = []; // ✅ قائمة لتخزين السجل محلياً

  final List<Map<String, dynamic>> _questions = [
    // ... (نفس قائمة الأسئلة الخاصة بك دون تغيير)
    {"type": "tf", "q": "Apples are red or green. 🍎", "ans": "True"},
    {"type": "tf", "q": "Bananas are blue. 🍌", "ans": "False"},
    {"type": "tf", "q": "Milk comes from cows. 🥛", "ans": "True"},
    {"type": "tf", "q": "Pizza is a sweet fruit. 🍕", "ans": "False"},
    {"type": "tf", "q": "Dates grow on palm trees. 🌴", "ans": "True"},
    {"type": "tf", "q": "Fish live in the water. 🐟", "ans": "True"},
    {"type": "tf", "q": "Cakes are healthy vegetables. 🍰", "ans": "False"},
    {"type": "tf", "q": "Ice cream is very cold. 🍦", "ans": "True"},
    {"type": "tf", "q": "Carrots are good for eyes. 🥕", "ans": "True"},
    {"type": "tf", "q": "Bread is made from flour. 🍞", "ans": "True"},
    {"type": "mcq", "q": "I like ____. (Yellow fruit)", "ops": ["Bananas", "Onion", "Meat"], "ans": "Bananas"},
    {"type": "mcq", "q": "Which one is a drink? 🥤", "ops": ["Rice", "Juice", "Bread"], "ans": "Juice"},
    {"type": "mcq", "q": "A ____ is a very sweet treat.", "ops": ["Garlic", "Donut", "Pepper"], "ans": "Donut"},
    {"type": "mcq", "q": "Monkeys love eating ____.", "ops": ["Apples", "Bananas", "Cheese"], "ans": "Bananas"},
    {"type": "mcq", "q": "Which one is a nut? 🥜", "ops": ["Almond", "Egg", "Rice"], "ans": "Almond"},
    {"type": "mcq", "q": "What is the color of a Strawberry? 🍓", "ops": ["Blue", "Red", "Green"], "ans": "Red"},
    {"type": "mcq", "q": "Where is the burger? 🍔", "ops": ["Vegetables", "Sweets", "Food"], "ans": "Food"},
    {"type": "mcq", "q": "Rabbits like to eat ____.", "ops": ["Carrots", "Cake", "Chocolate"], "ans": "Carrots"},
    {"type": "mcq", "q": "Which one is a green vegetable?", "ops": ["Cherry", "Broccoli", "Mango"], "ans": "Broccoli"},
    {"type": "mcq", "q": "I like ____ on my pasta.", "ops": ["Cheese", "Candy", "Sugar"], "ans": "Cheese"},
    {"type": "fill", "q": "Complete: _pples", "ops": ["A", "E", "O"], "ans": "A"},
    {"type": "fill", "q": "Complete: B_nanas", "ops": ["a", "u", "i"], "ans": "a"},
    {"type": "fill", "q": "Complete: C_kes", "ops": ["a", "o", "e"], "ans": "a"},
    {"type": "fill", "q": "Complete: D_tes", "ops": ["a", "u", "i"], "ans": "a"},
    {"type": "fill", "q": "Complete: M_lk", "ops": ["i", "e", "a"], "ans": "i"},
    {"type": "fill", "q": "Complete: P_zza", "ops": ["i", "u", "e"], "ans": "i"},
    {"type": "fill", "q": "Complete: E_gs", "ops": ["g", "f", "k"], "ans": "g"},
    {"type": "fill", "q": "Complete: F_sh", "ops": ["i", "o", "a"], "ans": "i"},
    {"type": "fill", "q": "Complete: Or_nge", "ops": ["a", "e", "u"], "ans": "a"},
    {"type": "fill", "q": "Complete: Wat_r", "ops": ["e", "o", "u"], "ans": "e"},
  ];

  @override
  void initState() {
    super.initState();
    _initTts();
    _loadScoreHistory(); // ✅ تحميل السجل عند فتح الصفحة
  }

  // ✅ تحميل الدرجات المخزنة
  Future<void> _loadScoreHistory() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _scoreHistory = prefs.getStringList('ilike_quiz_history') ?? [];
    });
  }

  // ✅ حفظ الدرجة الجديدة
  Future<void> _saveScore(int score) async {
    final prefs = await SharedPreferences.getInstance();
    String record = "Score: $score/${_questions.length} - ${DateTime.now().day}/${DateTime.now().month}";
    _scoreHistory.insert(0, record); // إضافة الأحدث في البداية
    await prefs.setStringList('ilike_quiz_history', _scoreHistory);
  }

  void _initTts() async {
    await _tts.setLanguage("en-US");
    await _tts.setSpeechRate(0.4);
    _speakText(_questions[_currentIndex]['q']);
  }

  Future<void> _speakText(String text) async {
    await _tts.stop();
    await _tts.speak(text);
  }

  void _handleAnswer(String selected) {
    if (_isAnswered) {
      _speakText(selected);
      return;
    }

    setState(() {
      _isAnswered = true;
      _selectedOption = selected;
      if (selected == _questions[_currentIndex]['ans']) {
        _score++;
        _speakText("Correct! $selected");
      } else {
        _wrong++;
        _speakText("Oops! $selected is wrong. The answer is ${_questions[_currentIndex]['ans']}");
      }
    });
  }

  void _nextQuestion() {
    if (_currentIndex < _questions.length - 1) {
      setState(() {
        _currentIndex++;
        _isAnswered = false;
        _selectedOption = null;
        _speakText(_questions[_currentIndex]['q']);
      });
    } else {
      _saveScore(_score); // ✅ حفظ الدرجة عند الانتهاء
      _showResult();
    }
  }

  void _showResult() {
    _speakText("Congratulations! Your score is $_score");
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
        title: const Text("Great Job! 🎉", textAlign: TextAlign.center),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text("Score: $_score / ${_questions.length}", 
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.blueAccent)),
          ],
        ),
        actions: [
          Center(
            child: ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                setState(() {
                  _currentIndex = 0;
                  _score = 0;
                  _wrong = 0;
                  _isAnswered = false;
                  _speakText(_questions[_currentIndex]['q']);
                });
              },
              child: const Text("Restart Quiz"),
            ),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    var q = _questions[_currentIndex];

    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FC),
      appBar: AppBar(
        title: const Text("I Like Quiz 🏆"),
        centerTitle: true,
        backgroundColor: Colors.orangeAccent,
        actions: [
          // ✅ الزر المطلوب: قائمة منسدلة لعرض الدرجات
          PopupMenuButton<String>(
            icon: const Icon(Icons.history_rounded, color: Colors.white),
            tooltip: "Score History",
            onSelected: (value) {},
            itemBuilder: (BuildContext context) {
              if (_scoreHistory.isEmpty) {
                return [
                  const PopupMenuItem(child: Text("No records yet 📝")),
                ];
              }
              return _scoreHistory.map((String record) {
                return PopupMenuItem<String>(
                  value: record,
                  child: Row(
                    children: [
                      const Icon(Icons.star, color: Colors.orange, size: 18),
                      const SizedBox(width: 10),
                      Text(record, style: const TextStyle(fontSize: 13)),
                    ],
                  ),
                );
              }).toList();
            },
          ),
        ],
      ),
      body: Column(
        children: [
          _buildDashboard(),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  GestureDetector(
                    onTap: () => _speakText(q['q']),
                    child: _buildQuestionCard(q['q']),
                  ),
                  const SizedBox(height: 30),
                  if (q['type'] == 'tf') _buildTFButtons(q['ans']),
                  if (q['type'] == 'mcq' || q['type'] == 'fill') 
                    ...((q['ops'] as List<String>).map((opt) => _buildOptionButton(opt, q['ans']))),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: _isAnswered 
          ? Padding(
              padding: const EdgeInsets.all(20),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                  minimumSize: const Size(double.infinity, 60),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                ),
                onPressed: _nextQuestion,
                child: const Text("Next Question ➡️", style: TextStyle(color: Colors.white, fontSize: 18)),
              ),
            )
          : const SizedBox(height: 80),
    );
  }

  // --- دوال بناء الواجهة (نفس كودك السابق تماماً) ---
  Widget _buildDashboard() {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: const BoxDecoration(
        color: Colors.orangeAccent,
        borderRadius: BorderRadius.only(bottomLeft: Radius.circular(30), bottomRight: Radius.circular(30)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _statBox("Correct", "$_score", Colors.greenAccent),
          _statBox("Question", "${_currentIndex + 1}/30", Colors.white),
          _statBox("Wrong", "$_wrong", Colors.red.shade100),
        ],
      ),
    );
  }

  Widget _statBox(String label, String value, Color color) {
    return Column(
      children: [
        Text(label, style: const TextStyle(color: Colors.white70, fontSize: 12)),
        Text(value, style: TextStyle(color: color, fontSize: 18, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildQuestionCard(String question) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
      ),
      child: Stack(
        alignment: Alignment.topRight,
        children: [
          const Icon(Icons.volume_up, color: Colors.orangeAccent, size: 20),
          Center(
            child: Text(
              question,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.blueGrey),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTFButtons(String correctAns) {
    return Row(
      children: [
        Expanded(child: _buildOptionButton("True", correctAns)),
        const SizedBox(width: 15),
        Expanded(child: _buildOptionButton("False", correctAns)),
      ],
    );
  }

  Widget _buildOptionButton(String option, String correctAns) {
    bool isCorrect = option == correctAns;
    bool isSelected = _selectedOption == option;

    Color btnColor = Colors.white;
    if (_isAnswered) {
      if (isCorrect) {
        btnColor = Colors.green.shade100;
      // ignore: curly_braces_in_flow_control_structures
      } else if (isSelected) btnColor = Colors.red.shade100;
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: SizedBox(
        width: double.infinity,
        height: 60,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: btnColor,
            elevation: 2,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            side: BorderSide(
              color: _isAnswered && isCorrect ? Colors.green : Colors.grey.shade300,
              width: 2,
            ),
          ),
          onPressed: () => _handleAnswer(option),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(option, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87)),
              const SizedBox(width: 10),
              const Icon(Icons.volume_up, size: 16, color: Colors.grey),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _tts.stop();
    super.dispose();
  }
}