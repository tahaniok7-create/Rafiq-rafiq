import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:shared_preferences/shared_preferences.dart'; // مكتبة التخزين
import 'dart:convert'; // للتعامل مع البيانات JSON
import 'package:intl/intl.dart'; // لتنسيق الوقت والتاريخ

class HassanQuiz3 extends StatefulWidget {
  const HassanQuiz3({super.key});

  @override
  State<HassanQuiz3> createState() => _HassanQuiz3State();
}

class _HassanQuiz3State extends State<HassanQuiz3> {
  final FlutterTts _flutterTts = FlutterTts();
  int _currentIndex = 0;
  int _score = 0;
  int _wrongAnswers = 0;
  bool _isFinished = false;
  String? _selectedOption;
  bool _isAnswered = false;

  final List<Map<String, dynamic>> _questions = [
    {"question": "Which word starts with 'tr'?", "options": ["Train", "Dress", "Blue", "Sheep"], "answer": "Train"},
    {"question": "What is the meaning of 'Tree'?", "options": ["قطار", "شجرة", "شاحنة", "بنطال"], "answer": "شجرة"},
    {"question": "Complete the word: _ _ ess (Something girls wear)", "options": ["tr", "bl", "dr", "sh"], "answer": "dr"},
    {"question": "Does 'Drink' start with 'dr'?", "options": ["True", "False"], "answer": "True"},
    {"question": "Which color starts with 'bl'?", "options": ["Brown", "Green", "Black", "Purple"], "answer": "Black"},
    {"question": "What is a 'Blanket'?", "options": ["بطانية", "مكعب", "زر", "صدفة"], "answer": "بطانية"},
    {"question": "We eat this for breakfast: _ _ ead", "options": ["tr", "br", "bu", "sh"], "answer": "br"},
    {"question": "'Bridge' means 'جسر' in Arabic.", "options": ["True", "False"], "answer": "True"},
    {"question": "I wear a white _ _ irt to school.", "options": ["sh", "ch", "th", "ph"], "answer": "sh"},
    {"question": "Which animal starts with 'sh'?", "options": ["Bus", "Sheep", "Truck", "Drum"], "answer": "Sheep"},
    {"question": "The students go to school by _ _ s.", "options": ["bu", "tr", "dr", "bl"], "answer": "bu"},
    {"question": "What is the meaning of 'Butter'?", "options": ["خبز", "زبدة", "زر", "شجيرة"], "answer": "زبدة"},
    {"question": "Is 'Trousers' plural or singular?", "options": ["Plural (جمع)", "Singular (مفرد)"], "answer": "Plural (جمع)"},
    {"question": "Choose the correctly spelled word:", "options": ["Brush", "Brsh", "Brosh", "Brushh"], "answer": "Brush"},
    {"question": "'Bright' means 'لامع'.", "options": ["True", "False"], "answer": "True"},
    {"question": "Which word is an action (verb)?", "options": ["Draw", "Blue", "Bus", "Shell"], "answer": "Draw"},
    {"question": "Complete: A 'Shop' is a place where we _ _ _ _ .", "options": ["Sleep", "Buy", "Draw", "Eat"], "answer": "Buy"},
    {"question": "Which word starts with 'bu'?", "options": ["Busy", "Bread", "Blue", "Back"], "answer": "Busy"},
    {"question": "A 'Truck' is bigger than a car.", "options": ["True", "False"], "answer": "True"},
    {"question": "Final word: What is a 'Button'?", "options": ["زر", "قميص", "حذاء", "متجر"], "answer": "زر"},
  ];

  // --- دوال حفظ وعرض السجل ---
  Future<void> _saveQuizResult() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> history = prefs.getStringList('HassanQuiz3_History') ?? [];
    
    Map<String, dynamic> result = {
      'score': _score,
      'total': _questions.length,
      'date': DateFormat('yyyy/MM/dd - hh:mm a').format(DateTime.now()),
    };
    
    history.add(jsonEncode(result));
    await prefs.setStringList('HassanQuiz3_History', history);
  }

  void _showHistoryBottomSheet() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> historyJson = prefs.getStringList('HassanQuiz3_History') ?? [];
    List<Map<String, dynamic>> history = historyJson
        .map((e) => jsonDecode(e) as Map<String, dynamic>)
        .toList();

    showModalBottomSheet(
      // ignore: use_build_context_synchronously
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(25))),
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text("Hassan's Quiz History", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFFFF7675))),
            const Divider(),
            Expanded(
              child: history.isEmpty 
                ? const Center(child: Text("No records yet!"))
                : ListView.builder(
                    itemCount: history.length,
                    itemBuilder: (context, index) {
                      final item = history.reversed.toList()[index];
                      return Card(
                        child: ListTile(
                          leading: const Icon(Icons.star, color: Colors.orange),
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
    _flutterTts.setLanguage("en-US");
  }

  void _handleOptionTap(String option) {
    if (_isAnswered) return;
    setState(() {
      _selectedOption = option;
      _isAnswered = true;
      if (option == _questions[_currentIndex]['answer']) {
        _score++;
      } else {
        _wrongAnswers++;
      }
    });
  }

  void _nextQuestion() {
    if (_currentIndex < _questions.length - 1) {
      setState(() {
        _currentIndex++;
        _selectedOption = null;
        _isAnswered = false;
      });
    } else {
      _saveQuizResult(); // حفظ النتيجة عند الانتهاء
      setState(() {
        _isFinished = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FC),
      appBar: AppBar(
        title: const Text("Hassan's Quiz", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFFFF7675),
        centerTitle: true,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: _showHistoryBottomSheet, // فتح السجل
          )
        ],
      ),
      body: SafeArea(
        child: _isFinished ? _buildResult() : _buildQuiz(),
      ),
    );
  }

  Widget _buildQuiz() {
    var currentQuestion = _questions[_currentIndex];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _infoCard("Total", "${_questions.length}", Colors.blue),
              _infoCard("Correct", "$_score", Colors.green),
              _infoCard("Wrong", "$_wrongAnswers", Colors.red),
            ],
          ),
          const SizedBox(height: 15),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: (_currentIndex + 1) / _questions.length,
              minHeight: 8,
              backgroundColor: Colors.grey[200],
              color: const Color(0xFFFF7675),
            ),
          ),
          const Spacer(),
          GestureDetector(
            onTap: () => _flutterTts.speak(currentQuestion['question']),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
              ),
              child: Column(
                children: [
                  Text("Question ${_currentIndex + 1}",
                    style: TextStyle(color: Colors.grey[400], fontWeight: FontWeight.bold, fontSize: 14)),
                  const SizedBox(height: 8),
                  Text(currentQuestion['question'],
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 5),
                  const Icon(Icons.volume_up, color: Color(0xFFFF7675), size: 24),
                ],
              ),
            ),
          ),
          const Spacer(),
          ...currentQuestion['options'].map((option) {
            bool isCorrect = option == currentQuestion['answer'];
            bool isSelected = option == _selectedOption;
            Color buttonColor = Colors.white;
            if (_isAnswered) {
              if (isCorrect) buttonColor = Colors.green.shade100;
              if (isSelected && !isCorrect) buttonColor = Colors.red.shade100;
            }
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: buttonColor,
                    foregroundColor: Colors.black87,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                      side: BorderSide(
                        color: _isAnswered && isCorrect ? Colors.green : (_isAnswered && isSelected ? Colors.red : Colors.grey.shade200),
                        width: 1.5),
                    ),
                  ),
                  onPressed: () => _handleOptionTap(option),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(option, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
                      if (_isAnswered && isCorrect) const Icon(Icons.check_circle, color: Colors.green, size: 20),
                      if (_isAnswered && isSelected && !isCorrect) const Icon(Icons.cancel, color: Colors.red, size: 20),
                    ],
                  ),
                ),
              ),
            );
          }).toList(),
          const SizedBox(height: 10),
          SizedBox(
            height: 55,
            child: _isAnswered 
              ? ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2D3436),
                    minimumSize: const Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  onPressed: _nextQuestion,
                  child: Text(
                    _currentIndex < _questions.length - 1 ? "Next Question →" : "Show Results",
                    style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                )
              : const SizedBox(),
          ),
        ],
      ),
    );
  }

  Widget _infoCard(String label, String value, Color color) {
    return Container(
      width: 90,
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Column(
        children: [
          Text(label, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 11)),
          Text(value, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 16)),
        ],
      ),
    );
  }

  Widget _buildResult() {
    return Center(
      child: SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.all(25),
          margin: const EdgeInsets.all(25),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(25),
            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 15)],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.emoji_events_rounded, color: Colors.orange, size: 70),
              const SizedBox(height: 15),
              const Text("Excellent!", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              const Text("You finished the quiz", style: TextStyle(color: Colors.grey)),
              const Divider(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _resultStat("Correct", "$_score", Colors.green),
                  _resultStat("Wrong", "$_wrongAnswers", Colors.red),
                ],
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFF7675),
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () {
                  setState(() {
                    _currentIndex = 0;
                    _score = 0;
                    _wrongAnswers = 0;
                    _isFinished = false;
                    _isAnswered = false;
                    _selectedOption = null;
                  });
                },
                child: const Text("Restart Quiz", style: TextStyle(fontSize: 16, color: Colors.white, fontWeight: FontWeight.bold)),
              ),
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Back to Unit Menu", style: TextStyle(color: Colors.grey)),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _resultStat(String label, String value, Color color) {
    return Column(
      children: [
        Text(label, style: const TextStyle(fontSize: 14, color: Colors.grey)),
        Text(value, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: color)),
      ],
    );
  }

  @override
  void dispose() {
    _flutterTts.stop();
    super.dispose();
  }
}