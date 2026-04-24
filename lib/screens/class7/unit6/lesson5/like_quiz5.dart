import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:shared_preferences/shared_preferences.dart'; // مكتبة التخزين
import 'dart:convert'; // للتعامل مع البيانات
import 'package:intl/intl.dart'; // لتنسيق التاريخ

class LikeQuiz5 extends StatefulWidget {
  const LikeQuiz5({super.key});

  @override
  State<LikeQuiz5> createState() => _LikeQuiz5State();
}

class _LikeQuiz5State extends State<LikeQuiz5> {
  final FlutterTts _flutterTts = FlutterTts();
  int _currentQuestionIndex = 0;
  int _correctAnswers = 0;
  int _wrongAnswers = 0;
  int? _selectedAnswerIndex;
  bool _isAnswered = false;
  bool _isFinished = false;

  final List<Map<String, dynamic>> _questions = [
    {"question": "Ali likes ..... football.", "options": ["play", "playing", "plays", "played"], "answer": 1, "hint": "بعد like نستخدم ing"},
    {"question": "Salwa ..... watching TV.", "options": ["like", "likes", "don't like", "liking"], "answer": 1, "hint": "المفرد يأخذ s"},
    {"question": "I don't like ..... the car.", "options": ["wash", "washing", "washes", "washed"], "answer": 1, "hint": "النفي لا يغير قاعدة ing"},
    {"question": "Choose the correct spelling: sit + ing", "options": ["siting", "sitting", "sitted", "sits"], "answer": 1, "hint": "ضاعف الحرف الأخير"},
    {"question": "Choose the correct spelling: have + ing", "options": ["haveing", "having", "havving", "haves"], "answer": 1, "hint": "احذف حرف e"},
    {"question": "Fuad ..... like shopping.", "options": ["don't", "doesn't", "isn't", "not"], "answer": 1, "hint": "نفي المفرد هو doesn't"},
    {"question": "They like ...... to music.", "options": ["listen", "listens", "listening", "listened"], "answer": 2, "hint": "الاستماع للموسيقى"},
    {"question": "What is the meaning of 'Shopping'?", "options": ["السباحة", "التسوق", "الطبخ", "الجري"], "answer": 1, "hint": "شراء الأشياء"},
    {"question": "We like ...... photos.", "options": ["take", "taking", "takes", "took"], "answer": 1, "hint": "التقاط الصور"},
    {"question": "Choose the correct sentence:", "options": ["He likes swiming.", "He likes swimming.", "He like swimming.", "He likes swim."], "answer": 1, "hint": "قواعد الإملاء و s المفرد"},
    {"question": "I like ....... at home.", "options": ["help", "helps", "helping", "helped"], "answer": 2, "hint": "المساعدة في المنزل"},
    {"question": "She ....... like cooking.", "options": ["don't", "doesn't", "not", "isn't"], "answer": 1, "hint": "نفي للمفرد المؤنث"},
    {"question": "The boy likes ..... his bike.", "options": ["ride", "riding", "rides", "rididng"], "answer": 1, "hint": "ركوب الدراجة"},
    {"question": "They ..... like running.", "options": ["don't", "doesn't", "not", "no"], "answer": 0, "hint": "نفي الجمع"},
    {"question": "What is the meaning of 'Washing the car'?", "options": ["قيادة", "غسل السيارة", "تصليح", "شراء"], "answer": 1, "hint": "نظافة السيارة"},
    {"question": "Correct the verb: (run + ing)", "options": ["runing", "running", "runes", "runs"], "answer": 1, "hint": "تضعيف حرف n"},
    {"question": "Do you like ..... books?", "options": ["read", "reading", "reads", "readed"], "answer": 1, "hint": "القراءة"},
    {"question": "Salwa and Ali ..... playing.", "options": ["like", "likes", "liking", "is like"], "answer": 0, "hint": "الفاعل جمع"},
    {"question": "I like ..... fun.", "options": ["have", "having", "has", "haves"], "answer": 1, "hint": "الاستماع"},
    {"question": "He ..... reading.", "options": ["don't like", "doesn't like", "doesn't likes", "not like"], "answer": 1, "hint": "نفي المفرد الصحيح"},
  ];

  // --- دوال الحفظ وعرض السجل ---
  Future<void> _saveQuizResult() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> history = prefs.getStringList('LikeQuiz5_History') ?? [];
    
    Map<String, dynamic> result = {
      'score': _correctAnswers,
      'total': _questions.length,
      'date': DateFormat('yyyy/MM/dd - hh:mm a').format(DateTime.now()),
    };
    
    history.add(jsonEncode(result));
    await prefs.setStringList('LikeQuiz5_History', history);
  }

  void _showHistoryBottomSheet() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> historyJson = prefs.getStringList('LikeQuiz5_History') ?? [];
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
            const Text("Quiz 5 History", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF6C5CE7))),
            const Divider(),
            Expanded(
              child: history.isEmpty 
                ? const Center(child: Text("No records found"))
                : ListView.builder(
                    itemCount: history.length,
                    itemBuilder: (context, index) {
                      final item = history.reversed.toList()[index];
                      return Card(
                        child: ListTile(
                          leading: const Icon(Icons.stars, color: Colors.orange),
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

  void _handleAnswer(int index) {
    if (_isAnswered) return;
    setState(() {
      _selectedAnswerIndex = index;
      _isAnswered = true;
      if (index == _questions[_currentQuestionIndex]['answer']) {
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
        _selectedAnswerIndex = null;
        _isAnswered = false;
      });
    } else {
      _saveQuizResult(); // حفظ النتيجة عند الانتهاء
      setState(() => _isFinished = true);
    }
  }

  void _restartQuiz() {
    setState(() {
      _currentQuestionIndex = 0;
      _correctAnswers = 0;
      _wrongAnswers = 0;
      _selectedAnswerIndex = null;
      _isAnswered = false;
      _isFinished = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),
      appBar: AppBar(
        title: const Text("Unit 6 Test", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF6C5CE7),
        centerTitle: true,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.history, color: Colors.white),
            onPressed: _showHistoryBottomSheet, // الزر المنسدل للسجل
          )
        ],
      ),
      body: _isFinished ? _buildResultScreen() : _buildQuizScreen(),
    );
  }

  Widget _buildQuizScreen() {
    final question = _questions[_currentQuestionIndex];
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 15),
          decoration: const BoxDecoration(
            color: Color(0xFF6C5CE7),
            borderRadius: BorderRadius.only(bottomLeft: Radius.circular(30), bottomRight: Radius.circular(30)),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildStatCard("Question", "${_currentQuestionIndex + 1}/${_questions.length}", Colors.white24),
              _buildStatCard("Correct", "$_correctAnswers", Colors.greenAccent.withOpacity(0.3)),
              _buildStatCard("Wrong", "$_wrongAnswers", Colors.redAccent.withOpacity(0.3)),
            ],
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Card(
                  elevation: 5,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        Text(question['question'], textAlign: TextAlign.center, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 10),
                        IconButton(
                          icon: const Icon(Icons.volume_up, color: Color(0xFF6C5CE7), size: 30),
                          onPressed: () => _flutterTts.speak(question['question']),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 25),
                ...List.generate(question['options'].length, (index) => _buildOptionButton(index, question)),
              ],
            ),
          ),
        ),
        if (_isAnswered)
          Padding(
            padding: const EdgeInsets.all(20),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF6C5CE7),
                minimumSize: const Size(double.infinity, 55),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              ),
              onPressed: _nextQuestion,
              child: Text(
                _currentQuestionIndex == _questions.length - 1 ? "Show Results" : "Next Question",
                style: const TextStyle(fontSize: 18, color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildOptionButton(int index, Map<String, dynamic> question) {
    Color cardColor = Colors.white;
    Color borderColor = Colors.grey.shade300;
    IconData? icon;

    if (_isAnswered) {
      if (index == question['answer']) {
        cardColor = Colors.green.shade50;
        borderColor = Colors.green;
        icon = Icons.check_circle;
      } else if (index == _selectedAnswerIndex) {
        cardColor = Colors.red.shade50;
        borderColor = Colors.red;
        icon = Icons.cancel;
      }
    }

    return GestureDetector(
      onTap: () => _handleAnswer(index),
      child: Container(
        margin: const EdgeInsets.only(bottom: 15),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: borderColor, width: 2),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(question['options'][index], style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),
            if (icon != null) Icon(icon, color: borderColor),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(String label, String value, Color bgColor) {
    return Container(
      width: 100,
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(color: bgColor, borderRadius: BorderRadius.circular(15)),
      child: Column(
        children: [
          Text(label, style: const TextStyle(color: Colors.white70, fontSize: 12)),
          Text(value, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildResultScreen() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.emoji_events, size: 100, color: Colors.orange),
            const SizedBox(height: 20),
            const Text("Quiz Completed!", style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildStatCard("Correct", "$_correctAnswers", Colors.green),
                const SizedBox(width: 15),
                _buildStatCard("Wrong", "$_wrongAnswers", Colors.red),
              ],
            ),
            const SizedBox(height: 40),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF6C5CE7),
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
              ),
              onPressed: _restartQuiz,
              icon: const Icon(Icons.replay, color: Colors.white),
              label: const Text("Restart Quiz", style: TextStyle(fontSize: 18, color: Colors.white)),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Back to Menu", style: TextStyle(color: Colors.blueGrey, fontSize: 16)),
            ),
          ],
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