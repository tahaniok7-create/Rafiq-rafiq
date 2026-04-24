import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:intl/intl.dart';

class AnimalsQuiz4 extends StatefulWidget {
  const AnimalsQuiz4({super.key});

  @override
  State<AnimalsQuiz4> createState() => _AnimalsQuiz4State();
}

class _AnimalsQuiz4State extends State<AnimalsQuiz4> {
  final FlutterTts flutterTts = FlutterTts();
  final Color primaryColor = const Color(0xFF2E7D32); // اللون الأخضر الخاص بالهوية
  
  int _currentQuestionIndex = 0;
  int _score = 0;
  int _wrongAnswers = 0;
  bool _isAnswered = false;
  int? _selectedOptionIndex;
  List<String> _quizHistory = [];

  // قائمة الـ 20 سؤالاً المستوحاة من الدرس والمفردات
  final List<Map<String, dynamic>> _questions = [
    {"q": "Which animal is known as the 'King of the Jungle'?", "a": "Lion", "options": ["Tiger", "Lion", "Gorilla", "Wolf"]},
    {"q": "Which reptile has a long body and no legs?", "a": "Snake", "options": ["Crocodile", "Snake", "Lizard", "Turtle"]},
    {"q": "What is the tallest animal on Earth?", "a": "Giraffe", "options": ["Elephant", "Giraffe", "Camel", "Ostrich"]},
    {"q": "Which bird is the largest in the world but cannot fly?", "a": "Ostrich", "options": ["Eagle", "Ostrich", "Duck", "Goose"]},
    {"q": "Which animal is called the 'Ship of the Desert'?", "a": "Camel", "options": ["Horse", "Donkey", "Camel", "Elephant"]},
    {"q": "Which mammal is the only one that can truly fly?", "a": "Bat", "options": ["Owl", "Bat", "Falcon", "Eagle"]},
    {"q": "Which animal has a very long trunk and big ears?", "a": "Elephant", "options": ["Hippo", "Elephant", "Rhino", "Giraffe"]},
    {"q": "Which clever hunter hunts in groups called 'packs'?", "a": "Wolf", "options": ["Lion", "Tiger", "Wolf", "Cat"]},
    {"q": "What is the fastest bird of prey with sharp eyes?", "a": "Falcon", "options": ["Owl", "Duck", "Falcon", "Goose"]},
    {"q": "Which animal has orange fur with black stripes?", "a": "Tiger", "options": ["Lion", "Tiger", "Leopard", "Zebra"]},
    {"q": "Which water bird has a flat orange beak and webbed feet?", "a": "Duck", "options": ["Swan", "Duck", "Goose", "Falcon"]},
    {"q": "Which reptile has powerful jaws and lives in rivers?", "a": "Crocodile", "options": ["Snake", "Crocodile", "Turtle", "Frog"]},
    {"q": "Which bird hunts at night and has very large eyes?", "a": "Owl", "options": ["Eagle", "Bat", "Owl", "Ostrich"]},
    {"q": "Which ape is very powerful with thick black hair?", "a": "Gorilla", "options": ["Monkey", "Gorilla", "Chimpanzee", "Baboon"]},
    {"q": "Which small pet has soft fur and sharp claws?", "a": "Cat", "options": ["Dog", "Cat", "Rabbit", "Hamster"]},
    {"q": "Which animal has a long tail for balancing and is active?", "a": "Monkey", "options": ["Monkey", "Cat", "Wolf", "Deer"]},
    {"q": "Which animal has branching antlers and thin legs?", "a": "Deer", "options": ["Goat", "Cow", "Deer", "Camel"]},
    {"q": "Which water bird looks like a big duck with a long neck?", "a": "Goose", "options": ["Swan", "Goose", "Duck", "Ostrich"]},
    {"q": "What does a Lion eat?", "a": "Meat", "options": ["Grass", "Fruits", "Meat", "Seeds"]},
    {"q": "Where do Camels live?", "a": "Desert", "options": ["Forest", "Desert", "Ocean", "Ice"]},
  ];

  @override
  void initState() {
    super.initState();
    _initTts();
    _loadHistory();
    _speakQuestion();
  }

  void _initTts() {
    flutterTts.setLanguage("en-US");
    flutterTts.setSpeechRate(0.4);
  }

  Future<void> _speakQuestion() async {
    await flutterTts.speak(_questions[_currentQuestionIndex]['q']);
  }

  Future<void> _loadHistory() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _quizHistory = prefs.getStringList('quiz_scores') ?? [];
    });
  }

  Future<void> _saveScore() async {
    final prefs = await SharedPreferences.getInstance();
    String date = DateFormat('yyyy-MM-dd HH:mm').format(DateTime.now());
    String entry = "Date: $date | Score: $_score/20";
    _quizHistory.insert(0, entry);
    await prefs.setStringList('quiz_scores', _quizHistory);
  }

  void _handleAnswer(int index) {
    if (_isAnswered) return;
    setState(() {
      _isAnswered = true;
      _selectedOptionIndex = index;
      if (_questions[_currentQuestionIndex]['options'][index] == _questions[_currentQuestionIndex]['a']) {
        _score++;
        flutterTts.speak("Correct");
      } else {
        _wrongAnswers++;
        flutterTts.speak("Wrong answer");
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
      _speakQuestion();
    } else {
      _saveScore();
      _showResultDialog();
    }
  }

  void _resetQuiz() {
    setState(() {
      _currentQuestionIndex = 0;
      _score = 0;
      _wrongAnswers = 0;
      _isAnswered = false;
      _selectedOptionIndex = null;
    });
    Navigator.of(context).pop();
    _speakQuestion();
  }

  @override
  Widget build(BuildContext context) {
    double progress = (_currentQuestionIndex + 1) / _questions.length;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: const Text("Animals Challenge", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: primaryColor,
        centerTitle: true,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.history, color: Colors.white),
            onPressed: _showHistoryDialog,
          )
        ],
      ),
      body: Column(
        children: [
          // لوحة المعلومات العلوية
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: const BorderRadius.vertical(bottom: Radius.circular(30)),
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _infoBadge("Correct: $_score", Colors.green),
                    _infoBadge("Wrong: $_wrongAnswers", Colors.red),
                    _infoBadge("Q: ${_currentQuestionIndex + 1}/20", Colors.blue),
                  ],
                ),
                const SizedBox(height: 15),
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(
                    value: progress, 
                    backgroundColor: Colors.grey[200], 
                    color: primaryColor, 
                    minHeight: 10,
                  ),
                ),
              ],
            ),
          ),
          
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  // بطاقة السؤال
                  GestureDetector(
                    onTap: _speakQuestion,
                    child: Card(
                      elevation: 8,
                      shadowColor: Colors.black26,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                      child: Container(
                        padding: const EdgeInsets.all(25),
                        width: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(25),
                          gradient: LinearGradient(
                            colors: [Colors.white, Colors.green.shade50],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                        ),
                        child: Column(
                          children: [
                            const Icon(Icons.volume_up_rounded, color: Colors.orange, size: 35),
                            const SizedBox(height: 15),
                            Text(
                              _questions[_currentQuestionIndex]['q'],
                              textAlign: TextAlign.center,
                              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF2D3436), height: 1.4),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
                  
                  // خيارات الإجابة
                  ...List.generate(4, (index) {
                    String optionText = _questions[_currentQuestionIndex]['options'][index];
                    bool isCorrect = optionText == _questions[_currentQuestionIndex]['a'];
                    
                    Color cardColor = Colors.white;
                    Color borderColor = Colors.grey.shade300;

                    if (_isAnswered) {
                      if (isCorrect) {
                        cardColor = Colors.green.shade50;
                        borderColor = Colors.green;
                      } else if (_selectedOptionIndex == index) {
                        cardColor = Colors.red.shade50;
                        borderColor = Colors.red;
                      }
                    }

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: InkWell(
                        onTap: () => _handleAnswer(index),
                        borderRadius: BorderRadius.circular(15),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 400),
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
                          decoration: BoxDecoration(
                            color: cardColor,
                            borderRadius: BorderRadius.circular(15),
                            border: Border.all(color: borderColor, width: 2),
                            boxShadow: [
                              if (!_isAnswered) BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 5, offset: const Offset(0, 2))
                            ],
                          ),
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(color: primaryColor.withOpacity(0.1), shape: BoxShape.circle),
                                child: Text("${index + 1}", style: TextStyle(color: primaryColor, fontWeight: FontWeight.bold)),
                              ),
                              const SizedBox(width: 15),
                              Expanded(child: Text(optionText, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600))),
                              if (_isAnswered && isCorrect) const Icon(Icons.check_circle, color: Colors.green),
                              if (_isAnswered && _selectedOptionIndex == index && !isCorrect) const Icon(Icons.cancel, color: Colors.red),
                            ],
                          ),
                        ),
                      ),
                    );
                  }),
                ],
              ),
            ),
          ),
          
          // زر الانتقال للسؤال التالي
          if (_isAnswered)
            Padding(
              padding: const EdgeInsets.all(20),
              child: ElevatedButton.icon(
                onPressed: _nextQuestion,
                icon: const Icon(Icons.arrow_forward_rounded),
                label: Text(
                  _currentQuestionIndex == _questions.length - 1 ? "Finish Quiz" : "Next Question",
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 60),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                  elevation: 5,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _infoBadge(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(color: color.withOpacity(0.12), borderRadius: BorderRadius.circular(12)),
      child: Text(text, style: TextStyle(color: color, fontWeight: FontWeight.w800, fontSize: 14)),
    );
  }

  void _showResultDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
        title: const Text("Quiz Results", textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.bold)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.stars_rounded, color: Colors.orange, size: 80),
            const SizedBox(height: 20),
            Text("Score: $_score / 20", style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Colors.green)),
            const SizedBox(height: 10),
            Text("Great Job! Keep learning.", textAlign: TextAlign.center, style: TextStyle(color: Colors.grey.shade600)),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                OutlinedButton(
                  onPressed: _resetQuiz,
                  style: OutlinedButton.styleFrom(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
                  child: const Text("Retry"),
                ),
                ElevatedButton(
                  onPressed: () { 
                    Navigator.of(context).pop(); // إغلاق الديالوج
                    Navigator.of(context).pop(); // العودة لصفحة المنيو
                  },
                  style: ElevatedButton.styleFrom(backgroundColor: primaryColor, foregroundColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
                  child: const Text("Main Menu"),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }

  void _showHistoryDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Row(
          children: [
            Icon(Icons.insights_rounded, color: Colors.blue),
            SizedBox(width: 10),
            Text("My Progress"),
          ],
        ),
        content: SizedBox(
          width: double.maxFinite,
          child: _quizHistory.isEmpty
              ? const Padding(
                  padding: EdgeInsets.symmetric(vertical: 20),
                  child: Text("No records yet. Finish your first quiz!", textAlign: TextAlign.center),
                )
              : ListView.separated(
                  shrinkWrap: true,
                  itemCount: _quizHistory.length,
                  separatorBuilder: (ctx, i) => const Divider(),
                  itemBuilder: (context, index) {
                    return ListTile(
                      leading: const Icon(Icons.check_circle_rounded, color: Colors.green, size: 20),
                      title: Text(_quizHistory[index], style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
                      contentPadding: EdgeInsets.zero,
                    );
                  },
                ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Dismiss")),
        ],
      ),
    );
  }
}