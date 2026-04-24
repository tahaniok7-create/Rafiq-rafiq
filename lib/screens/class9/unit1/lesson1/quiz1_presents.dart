import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'dart:math';
import 'package:shared_preferences/shared_preferences.dart'; // ✅ إضافة مكتبة التخزين

class Quiz1Presents extends StatefulWidget {
  const Quiz1Presents({super.key});

  @override
  State<Quiz1Presents> createState() => _Quiz1PresentsState();
}

class _Quiz1PresentsState extends State<Quiz1Presents> {
  final FlutterTts _flutterTts = FlutterTts();
  
  int _currentQuestionIndex = 0;
  int _score = 0;
  int _wrongAnswers = 0;
  bool _isAnswered = false;
  int? _selectedAnswerIndex;
  String _feedbackMessage = "";
  Color _feedbackColor = Colors.transparent;
  List<String> _scoreHistory = []; // ✅ قائمة السجل

  @override
  void initState() {
    super.initState();
    _setupTts();
    _loadHistory(); // ✅ تحميل السجل عند فتح الصفحة
  }

  // ✅ دالة تحميل البيانات من الذاكرة
  Future<void> _loadHistory() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _scoreHistory = prefs.getStringList('quiz1_history') ?? [];
    });
  }

  // ✅ دالة حفظ النتيجة في السجل
  Future<void> _saveScore() async {
    final prefs = await SharedPreferences.getInstance();
    String date = "${DateTime.now().day}/${DateTime.now().month} ${DateTime.now().hour}:${DateTime.now().minute}";
    String record = "Score: $_score/${_questions.length} ($date)";
    _scoreHistory.insert(0, record); // إضافة الأحدث في البداية
    if (_scoreHistory.length > 15) _scoreHistory.removeLast(); // حفظ آخر 15 نتيجة
    await prefs.setStringList('quiz1_history', _scoreHistory);
    setState(() {});
  }

  Future<void> _setupTts() async {
    await _flutterTts.setLanguage("en-US");
    await _flutterTts.setSpeechRate(0.5); 
  }

  Future<void> _speakQuestion() async {
    await _flutterTts.stop(); 
    await _flutterTts.speak(_questions[_currentQuestionIndex]['question']);
  }

  Future<void> _speakFeedback(String message) async {
    await _flutterTts.stop();
    await _flutterTts.speak(message);
  }

  @override
  void dispose() {
    _flutterTts.stop();
    super.dispose();
  }

  final List<Map<String, dynamic>> _questions = [
    {"question": "What is the correct plural of 'Watch'?", "options": ["Watchs", "Watches", "Watchies", "Watch"], "correct": 1, "fact": "Nouns ending in 'ch' need 'es' for plural! ⌚"},
    {"question": "My sister ....... a beautiful necklace.", "options": ["want", "wants", "wanting", "wantes"], "correct": 1, "fact": "With (He, She, It), we add 's' to the verb. ✨"},
    {"question": "Which of these is worn on the finger?", "options": ["Bracelet", "Necklace", "Ring", "Earrings"], "correct": 2, "fact": "A ring is the perfect gift for a finger! 💍"},
    {"question": "They ....... to buy a gift for their mother.", "options": ["likes", "like", "liking", "to like"], "correct": 1, "fact": "With (I, You, We, They), we use the base verb. 🎁"},
    {"question": "What is the plural of 'Box'?", "options": ["Boxs", "Boxies", "Boxes", "Box"], "correct": 2, "fact": "Nouns ending in 'x' take 'es' in plural. 📦"},
    {"question": "Does he ....... a new camera?", "options": ["has", "have", "having", "haves"], "correct": 1, "fact": "After 'Does', we use the infinitive 'have'. 📷"},
    {"question": "We use a ....... to tell the time.", "options": ["Wallet", "Watch", "Perfume", "Scarf"], "correct": 1, "fact": "A watch helps you stay on time! ⌚"},
    {"question": "She ....... her teeth every morning.", "options": ["brush", "brushes", "brushing", "brushess"], "correct": 1, "fact": "Verbs ending in 'sh' take 'es' with 'She'. 🪥"},
    {"question": "What is the plural of 'Boy'?", "options": ["Boies", "Boys", "Boyes", "Boy"], "correct": 1, "fact": "If a vowel comes before 'y', just add 's'. 👦"},
    {"question": "I ....... chocolate for my birthday.", "options": ["gets", "get", "getting", "getes"], "correct": 1, "fact": "With 'I', we don't add 's' to the verb. 🍫"},
    {"question": "A ....... is a gift you wear around your neck.", "options": ["Ring", "Bracelet", "Necklace", "Belt"], "correct": 2, "fact": "Necklaces are beautiful jewelry! ✨"},
    {"question": "The baby ....... when he is hungry.", "options": ["cry", "crys", "cries", "crying"], "correct": 2, "fact": "Change 'y' to 'ies' if a consonant comes before it. 👶"},
    {"question": "Do you ....... any presents?", "options": ["wants", "want", "wanting", "wantes"], "correct": 1, "fact": "After 'Do', the verb stays in its base form. 🎁"},
    {"question": "My father ....... the newspaper every day.", "options": ["read", "reads", "reading", "reades"], "correct": 1, "fact": "Singular subjects need 's' in the verb. 📰"},
    {"question": "What is the plural of 'Glass'?", "options": ["Glass", "Glasss", "Glasses", "Glassies"], "correct": 2, "fact": "Nouns ending in 'ss' take 'es'. 🥛"},
    {"question": "She ....... her grandmother every Friday.", "options": ["visit", "visits", "visiting", "visites"], "correct": 1, "fact": "Present Simple shows regular habits. 👵"},
    {"question": "A ....... is used to keep money and cards.", "options": ["Bag", "Wallet", "Box", "Pocket"], "correct": 1, "fact": "A wallet is a very practical gift! 💳"},
    {"question": "It ....... a lot in winter.", "options": ["rain", "rains", "raining", "raines"], "correct": 1, "fact": "With 'It', we add 's' to the verb. 🌧️"},
    {"question": "What is the plural of 'Key'?", "options": ["Kies", "Keyes", "Keys", "Key"], "correct": 2, "fact": "Vowel + 'y' = just add 's'. 🔑"},
    {"question": "We ....... happy when we get presents.", "options": ["is", "am", "are", "be"], "correct": 2, "fact": "We use 'are' with 'We' in the present. 😊"}
  ];

  void _checkAnswer(int index) async {
    if (_isAnswered) return;
    final List<String> positiveFeedbacks = ["Excellent!", "Brilliant!", "Amazing!", "Creative!", "Fantastic!"];
    String messageToSpeak = "";
    setState(() {
      _isAnswered = true;
      _selectedAnswerIndex = index;
      if (index == _questions[_currentQuestionIndex]['correct']) {
        _score++;
        messageToSpeak = positiveFeedbacks[Random().nextInt(positiveFeedbacks.length)];
        _feedbackMessage = messageToSpeak;
        _feedbackColor = Colors.green;
      } else {
        _wrongAnswers++;
        messageToSpeak = "Oops! Look at the tip.";
        _feedbackMessage = messageToSpeak;
        _feedbackColor = Colors.redAccent;
      }
    });
    await _flutterTts.stop();
    await Future.delayed(const Duration(milliseconds: 100)); 
    await _flutterTts.speak(messageToSpeak);
  }

  void _nextQuestion() {
    setState(() {
      if (_currentQuestionIndex < _questions.length - 1) {
        _currentQuestionIndex++;
        _isAnswered = false;
        _selectedAnswerIndex = null;
        _feedbackMessage = "";
      } else {
        _saveScore(); // ✅ حفظ النتيجة عند الانتهاء
        _showResultSummary();
      }
    });
  }

  void _showResultSummary() {
    _speakFeedback("Quiz finished! Your score is $_score out of ${_questions.length}");
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(30))),
      builder: (context) => Container(
        padding: const EdgeInsets.all(30),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text("🎉 Finished!", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Text("Correct: $_score / ${_questions.length}", style: const TextStyle(fontSize: 20, color: Colors.green)),
            Text("Wrong Answers: $_wrongAnswers", style: const TextStyle(fontSize: 18, color: Colors.red)), 
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Close"),
            )
          ],
        ),
      ),
    );
  }

  Widget _miniStatCard(String label, String value, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: color.withOpacity(0.5)),
      ),
      child: Column(
        children: [
          Text(label, style: TextStyle(fontSize: 12, color: color, fontWeight: FontWeight.bold)),
          Text(value, style: TextStyle(fontSize: 18, color: color, fontWeight: FontWeight.w900)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final currentQuestion = _questions[_currentQuestionIndex];

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text("Live Quiz: Unit 1", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.deepPurple,
        centerTitle: true,
        actions: [
          // ✅ إضافة القائمة المنسدلة لعرض السجل
          PopupMenuButton<String>(
            icon: const Icon(Icons.history, color: Colors.white),
            tooltip: "Records",
            onSelected: (val) {},
            itemBuilder: (context) {
              if (_scoreHistory.isEmpty) {
                return [const PopupMenuItem(enabled: false, child: Text("No records yet"))];
              }
              return _scoreHistory.map((String record) {
                return PopupMenuItem<String>(value: record, child: Text(record, style: const TextStyle(fontSize: 13)));
              }).toList();
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _miniStatCard("Score", "$_score", Colors.green),
                  _miniStatCard("Question", "${_currentQuestionIndex + 1}/${_questions.length}", Colors.blue),
                  _miniStatCard("Mistakes", "$_wrongAnswers", Colors.red),
                ],
              ),
              const SizedBox(height: 20),
              GestureDetector(
                onTap: _speakQuestion,
                child: Card(
                  elevation: 8,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                  child: Padding(
                    padding: const EdgeInsets.all(25.0),
                    child: Column(
                      children: [
                        const Icon(Icons.volume_up, size: 30, color: Colors.deepPurple),
                        const SizedBox(height: 10),
                        Text(
                          currentQuestion['question'],
                          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 10),
                        const Text("Tap to listen 🎧", style: TextStyle(color: Colors.grey)),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 25),
              ...List.generate(currentQuestion['options'].length, (index) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.all(15),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                        backgroundColor: _isAnswered 
                            ? (index == currentQuestion['correct'] ? Colors.green : (_selectedAnswerIndex == index ? Colors.red : Colors.white))
                            : Colors.white,
                      ),
                      onPressed: () => _checkAnswer(index),
                      child: Text(currentQuestion['options'][index], style: const TextStyle(color: Colors.black, fontSize: 18)),
                    ),
                  ),
                );
              }),
              if (_isAnswered) ...[
                const SizedBox(height: 20),
                Text(_feedbackMessage, style: TextStyle(fontSize: 22, color: _feedbackColor, fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.amber.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: Colors.amber),
                  ),
                  child: Text(
                    "💡 ${currentQuestion['fact']}",
                    style: const TextStyle(fontSize: 16, fontStyle: FontStyle.italic, color: Colors.black87),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                  ),
                  onPressed: _nextQuestion, 
                  child: const Text("Next Question ➔", style: TextStyle(fontSize: 18, color: Colors.white)),
                ),
              ]
            ],
          ),
        ),
      ),
    );
  }
}