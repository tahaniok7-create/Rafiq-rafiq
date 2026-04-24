// quiz4_postcard.dart

import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> with SingleTickerProviderStateMixin {
  final FlutterTts _flutterTts = FlutterTts();
  int _currentIndex = 0;
  int _correctAnswers = 0;
  int _wrongAnswers = 0; // تم استخدامه الآن في الواجهة
  bool _isAnswered = false;
  int? _selectedOptionIndex;

  late AnimationController _animController;

  final List<Map<String, dynamic>> _questions = [
    {
      'question': 'Where was Amna on holiday?',
      'options': ['Paris', 'London', 'Sana\'a', 'Rome'],
      'correct': 1,
    },
    {
      'question': 'Who did Amna write the postcard to?',
      'options': ['Mrs. White', 'Jane', 'Mariam', 'Her Mother'],
      'correct': 2,
    },
    {
      'question': 'What did Amna buy for the birds?',
      'options': ['Cakes', 'Seeds', 'Bread', 'Water'],
      'correct': 2,
    },
    {
      'question': 'Where did they sit when they were tired?',
      'options': ['On the boat', 'On the grass', 'In the shop', 'On the chair'],
      'correct': 1,
    },
    {
      'question': 'Why did Mrs. White go to get money?',
      'options': ['She lost it', 'She didn\'t have any', 'To buy coffee', 'For the bus'],
      'correct': 1,
    },
    {
      'question': 'How old is Jane today?',
      'options': ['Two', 'Three', 'Four', 'Five'],
      'correct': 2,
    },
    {
      'question': 'What did Mrs. White buy to make sandwiches?',
      'options': ['Bread and meat', 'Eggs and tomatoes', 'Cheese and milk', 'Cakes'],
      'correct': 1,
    },
    {
      'question': 'What did she find as a present at the end?',
      'options': ['Toys', 'A big book and paints', 'Clothes', 'A doll'],
      'correct': 1,
    },
    {
      'question': 'What is the opposite of "Cheap"?',
      'options': ['Boring', 'Fantastic', 'Expensive', 'Easy'],
      'correct': 2,
    },
    {
      'question': 'What is the opposite of "Bought"?',
      'options': ['Found', 'Sold', 'Lost', 'Took'],
      'correct': 1,
    },
    {
      'question': 'A place where bread and cakes are made is a...',
      'options': ['Pharmacy', 'Market', 'Museum', 'Bakery'],
      'correct': 3,
    },
    {
      'question': 'The official home of a king or queen is a...',
      'options': ['Palace', 'Boutique', 'Park', 'Hotel'],
      'correct': 0,
    },
    {
      'question': 'Mrs. White was thirsty, ___ she had a cup of coffee.',
      'options': ['but', 'or', 'so', 'and'],
      'correct': 2,
    },
    {
      'question': 'He wanted to buy a present, ___ he didn\'t have any money.',
      'options': ['so', 'but', 'or', 'and'],
      'correct': 1,
    },
    {
      'question': 'Would you like a cup of tea ___ a cup of coffee?',
      'options': ['or', 'but', 'so', 'and'],
      'correct': 0,
    },
    {
      'question': 'She had eggs ___ cheese for breakfast.',
      'options': ['or', 'so', 'but', 'and'],
      'correct': 3,
    },
    {
      'question': 'What is the past tense of "Go"?',
      'options': ['Goed', 'Went', 'Gone', 'Goes'],
      'correct': 1,
    },
    {
      'question': 'What is the past tense of "See"?',
      'options': ['Saw', 'Seen', 'Seed', 'Saws'],
      'correct': 0,
    },
    {
      'question': 'What is the opposite of "Start"?',
      'options': ['Begin', 'Finish', 'First', 'Last'],
      'correct': 1,
    },
    {
      'question': 'A shop where you buy medicine is a...',
      'options': ['Boutique', 'Bakery', 'Pharmacy', 'Market'],
      'correct': 2,
    },
  ];

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _initTts();
  }

  @override
  void dispose() {
    _animController.dispose();
    _flutterTts.stop();
    super.dispose();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.4);
    _speakQuestion();
  }

  Future<void> _speakQuestion() async {
    await _flutterTts.speak(_questions[_currentIndex]['question']);
  }

  void _handleAnswer(int selectedIndex) {
    if (_isAnswered) return;

    setState(() {
      _isAnswered = true;
      _selectedOptionIndex = selectedIndex;
      if (selectedIndex == _questions[_currentIndex]['correct']) {
        _correctAnswers++;
        _animController.forward(from: 0);
      } else {
        _wrongAnswers++;
      }
    });
  }

  void _nextQuestion() {
    if (_currentIndex < _questions.length - 1) {
      setState(() {
        _currentIndex++;
        _isAnswered = false;
        _selectedOptionIndex = null;
      });
      _speakQuestion();
    } else {
      _showResultDialog();
    }
  }

  void _showResultDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            gradient: LinearGradient(
              colors: [Colors.white, Colors.teal.shade50],
              begin: Alignment.topCenter, end: Alignment.bottomCenter,
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text("🎊 Quiz Results 🎊", 
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.teal)),
              const SizedBox(height: 25),
              Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: 130, height: 130,
                    child: CircularProgressIndicator(
                      value: _correctAnswers / _questions.length,
                      strokeWidth: 10,
                      backgroundColor: Colors.grey.shade200,
                      color: Colors.green,
                    ),
                  ),
                  Text("${((_correctAnswers / _questions.length) * 100).toInt()}%", 
                    style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
                ],
              ),
              const SizedBox(height: 25),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildSummaryItem("Correct", "$_correctAnswers", Colors.green),
                  _buildSummaryItem("Wrong", "$_wrongAnswers", Colors.red),
                ],
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                  elevation: 5,
                ),
                onPressed: () {
                  Navigator.of(context).pop();
                  setState(() {
                    _currentIndex = 0;
                    _correctAnswers = 0;
                    _wrongAnswers = 0;
                    _isAnswered = false;
                    _selectedOptionIndex = null;
                  });
                  _speakQuestion();
                },
                child: const Text("Try Again", style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSummaryItem(String label, String value, Color color) {
    return Column(
      children: [
        Text(value, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: color)),
        Text(label, style: TextStyle(color: Colors.grey.shade600, fontSize: 13, fontWeight: FontWeight.w500)),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    var q = _questions[_currentIndex];

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: const Text("Unit 1 Mastery Quiz", style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 0.5)),
        backgroundColor: Colors.teal[800],
        foregroundColor: Colors.white,
        centerTitle: true,
        elevation: 0,
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(bottom: Radius.circular(25))),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: [
            // Score Board المطور (استخدام الـ 3 متغيرات هنا)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
              child: Row(
                children: [
                  Expanded(child: _buildCreativeStat("Correct", "$_correctAnswers", Colors.green, Icons.check_circle_outline)),
                  const SizedBox(width: 8),
                  Expanded(child: _buildCreativeStat("Wrong", "$_wrongAnswers", Colors.red, Icons.highlight_off)),
                  const SizedBox(width: 8),
                  Expanded(child: _buildCreativeStat("Progress", "${_currentIndex + 1}/${_questions.length}", Colors.blue, Icons.speed)),
                ],
              ),
            ),
            
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: LinearProgressIndicator(
                  value: (_currentIndex + 1) / _questions.length,
                  backgroundColor: Colors.teal.withOpacity(0.1),
                  color: Colors.teal,
                  minHeight: 10,
                ),
              ),
            ),

            Container(
              margin: const EdgeInsets.all(20),
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(35),
                boxShadow: [
                  BoxShadow(color: Colors.teal.withOpacity(0.06), blurRadius: 30, offset: const Offset(0, 10))
                ],
              ),
              child: Column(
                children: [
                  Container(
                    decoration: BoxDecoration(color: Colors.teal.withOpacity(0.1), shape: BoxShape.circle),
                    child: IconButton(
                      icon: const Icon(Icons.volume_up_rounded, color: Colors.teal, size: 28),
                      onPressed: _speakQuestion,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    q['question'],
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: Color(0xFF1E293B), height: 1.4),
                  ),
                  const SizedBox(height: 30),
                  ...List.generate(4, (index) {
                    return _buildOption(index, q['options'][index], q['correct']);
                  }),
                ],
              ),
            ),

            if (_isAnswered)
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 40),
                child: TweenAnimationBuilder(
                  duration: const Duration(milliseconds: 400),
                  tween: Tween<double>(begin: 0, end: 1),
                  builder: (context, double val, child) => Transform.scale(
                    scale: val,
                    child: Opacity(opacity: val, child: child),
                  ),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.teal[800],
                      minimumSize: const Size(double.infinity, 65),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                      elevation: 8,
                      shadowColor: Colors.teal.withOpacity(0.4),
                    ),
                    onPressed: _nextQuestion,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(_currentIndex == _questions.length - 1 ? "FINISH QUIZ" : "NEXT QUESTION", 
                          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white, letterSpacing: 1.2)),
                        const SizedBox(width: 12),
                        const Icon(Icons.arrow_forward_rounded, color: Colors.white),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildCreativeStat(String label, String value, Color color, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.05),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: color.withOpacity(0.1)),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 18),
          const SizedBox(height: 4),
          Text(value, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: color)),
          Text(label, style: TextStyle(fontSize: 10, color: Colors.grey.shade600, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  Widget _buildOption(int index, String text, int correctIndex) {
    bool isCorrect = index == correctIndex;
    bool isSelected = index == _selectedOptionIndex;
    
    Color cardColor = Colors.white;
    Color borderColor = Colors.grey.shade200;
    
    if (_isAnswered) {
      if (isCorrect) {
        cardColor = const Color(0xFFF0FDF4);
        borderColor = Colors.green.shade400;
      } else if (isSelected) {
        cardColor = const Color(0xFFFEF2F2);
        borderColor = Colors.red.shade400;
      }
    }

    return GestureDetector(
      onTap: () => _handleAnswer(index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        margin: const EdgeInsets.only(bottom: 15),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: borderColor, width: 2),
        ),
        child: Row(
          children: [
            Container(
              width: 32, height: 32,
              decoration: BoxDecoration(
                color: _isAnswered && isCorrect ? Colors.green : (_isAnswered && isSelected ? Colors.red : Colors.teal.shade50),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  String.fromCharCode(65 + index),
                  style: TextStyle(
                    color: _isAnswered && (isCorrect || isSelected) ? Colors.white : Colors.teal.shade700,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Text(text, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: Color(0xFF334155))),
            ),
            if (_isAnswered && isCorrect) const Icon(Icons.check_circle_rounded, color: Colors.green, size: 22),
            if (_isAnswered && isSelected && !isCorrect) const Icon(Icons.cancel_rounded, color: Colors.red, size: 22),
          ],
        ),
      ),
    );
  }
}