import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:intl/intl.dart'; // الاستيراد الصحيح للمكتبة

class RestaurantQuiz4 extends StatefulWidget {
  const RestaurantQuiz4({super.key});

  @override
  State<RestaurantQuiz4> createState() => _RestaurantQuiz4State();
}

class _RestaurantQuiz4State extends State<RestaurantQuiz4> {
  final FlutterTts _flutterTts = FlutterTts();
  int _currentIndex = 0;
  int _score = 0;
  int _wrongAnswers = 0;
  bool _isAnswered = false;
  int? _selectedAnswerIndex;
  List<String> _history = [];

  // بنك الأسئلة الـ 20
  final List<Map<String, dynamic>> _questions = [
    {"q": "How do you say 'مندي لحم' in English?", "opt": ["Lamb Mandi", "Beef Lasagna", "Chicken Madhbi"], "ans": 0},
    {"q": "What is 'Qishr Coffee'?", "opt": ["قهوة سعودية", "قهوة قشر", "كابوتشينو"], "ans": 1},
    {"q": "Choose the English for 'كشري مصري':", "opt": ["Egyptian Koshary", "Pesto Penne", "Fatta"], "ans": 0},
    {"q": "In Italy, 'Classic Tiramisu' means:", "opt": ["بانا كوتا", "تيراميسو كلاسيكي", "جيلاتو فانيليا"], "ans": 1},
    {"q": "Translate: 'Lamb Kabsa'", "opt": ["كبسة لحم", "مندي دجاج", "ستيك"], "ans": 0},
    {"q": "What is 'Sugarcane Juice'?", "opt": ["عصير برتقال", "عصير قصب", "عصير رمان"], "ans": 1},
    {"q": "Meaning of 'Sabaian Cake':", "opt": ["بنت الصحن", "خلية نحل", "معصوب"], "ans": 0},
    {"q": "Translate: 'Beef Lasagna'", "opt": ["لازانيا لحم", "بيتزا مارغريتا", "رافيولي"], "ans": 0},
    {"q": "What is 'Laban Drink'?", "opt": ["عصير فواكه", "لبن بارد", "ماء معدني"], "ans": 1},
    {"q": "Translate: 'Apple Pie'", "opt": ["تارت التوت", "فطيرة تفاح", "تشيز كيك"], "ans": 1},
    {"q": "How to say 'فحسة لحم'?", "opt": ["Meat Fahsa", "Lamb Mandi", "Meat Jareesh"], "ans": 0},
    {"q": "Translate: 'Mineral Water'", "opt": ["ماء غازي", "مياه معدنية", "عصير عنب"], "ans": 1},
    {"q": "What is 'Umm Ali Pudding'?", "opt": ["أرز باللبن", "أم علي", "مهلبية"], "ans": 1},
    {"q": "Translate: 'Chicken Madhbi'", "opt": ["مظبي دجاج", "دجاج ألفريدو", "حمام محشي"], "ans": 0},
    {"q": "Meaning of 'Lemonade':", "opt": ["ليموناضة", "صودا", "سيدر"], "ans": 0},
    {"q": "Translate: 'Stuffed Dates'", "opt": ["تمر محشي", "معمول", "كليجا"], "ans": 0},
    {"q": "What is 'Spaghetti Carbonara'?", "opt": ["سباغيتي كاربونارا", "بيني بيستو", "ماكرونة"], "ans": 0},
    {"q": "Translate: 'Baklava'", "opt": ["بقلاوة", "بسبوسة", "كنافة"], "ans": 0},
    {"q": "Meaning of 'Club Sandwich':", "opt": ["كلوب ساندوتش", "هوت دوغ", "برجر"], "ans": 0},
    {"q": "Translate: 'Iced Espresso'", "opt": ["إسبريسو مثلج", "قهوة تركي", "شاي مثلج"], "ans": 0},
  ];

  @override
  void initState() {
    super.initState();
    _loadHistory();
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.4);
  }

  // تحميل درجات الطالب السابقة
  Future<void> _loadHistory() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _history = prefs.getStringList('quiz_history') ?? [];
    });
  }

  // حفظ الدرجة الجديدة
  Future<void> _saveScore() async {
    final prefs = await SharedPreferences.getInstance();
    String formattedDate = DateFormat('yyyy/MM/dd - hh:mm a').format(DateTime.now());
    _history.insert(0, "Score: $_score/20 | $formattedDate"); // إضافة النتيجة في البداية
    await prefs.setStringList('quiz_history', _history);
  }

  void _answerQuestion(int selectedIndex) {
    if (_isAnswered) return;
    setState(() {
      _isAnswered = true;
      _selectedAnswerIndex = selectedIndex;
      if (selectedIndex == _questions[_currentIndex]['ans']) {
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
        _isAnswered = false;
        _selectedAnswerIndex = null;
      });
    } else {
      _saveScore();
      _showResultDialog();
    }
  }

  void _showResultDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text("Quiz Results 🏆", textAlign: TextAlign.center),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text("Correct: $_score ✅", style: const TextStyle(fontSize: 18, color: Colors.green, fontWeight: FontWeight.bold)),
            Text("Wrong: $_wrongAnswers ❌", style: const TextStyle(fontSize: 18, color: Colors.red, fontWeight: FontWeight.bold)),
            const Divider(height: 30),
            Text("Level: ${(_score / 20 * 100).toInt()}%", style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900)),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("View Score"),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                _currentIndex = 0; _score = 0; _wrongAnswers = 0; _isAnswered = false;
              });
            },
            child: const Text("Try Again"),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    var currentQ = _questions[_currentIndex];

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: const Text("Final Assessment", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF0F172A),
        centerTitle: true,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.analytics_outlined, color: Colors.amber, size: 28),
            onPressed: _showHistorySheet,
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              // لوحة عدادات الطالب
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _statCard("Correct", _score.toString(), Colors.green),
                  _statCard("Question", "${_currentIndex + 1}/20", Colors.indigo),
                  _statCard("Wrong", _wrongAnswers.toString(), Colors.red),
                ],
              ),
              const SizedBox(height: 25),
              // بطاقة السؤال التفاعلية
              GestureDetector(
                onTap: () => _flutterTts.speak(currentQ['q']),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(colors: [Color(0xFF1E293B), Color(0xFF334155)]),
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 15, offset: const Offset(0, 8))],
                  ),
                  child: Column(
                    children: [
                      const Icon(Icons.volume_up_rounded, color: Colors.amber, size: 40),
                      const SizedBox(height: 15),
                      Text(
                        currentQ['q'],
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 10),
                      const Text("(Tap to Listen)", style: TextStyle(color: Colors.white70, fontSize: 12)),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 30),
              // قائمة الخيارات
              ...List.generate(3, (index) {
                return _buildOption(index, currentQ['opt'][index], currentQ['ans']);
              }),
              const SizedBox(height: 20),
              // زر الانتقال
              if (_isAnswered)
                SizedBox(
                  width: double.infinity,
                  height: 60,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFF59E0B),
                      foregroundColor: Colors.black,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                      elevation: 5,
                    ),
                    onPressed: _nextQuestion,
                    child: Text(
                      _currentIndex == 19 ? "Finish Quiz" : "Next Question ⮕",
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _statCard(String label, String value, Color color) {
    return Container(
      width: 100,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.2)),
        boxShadow: [BoxShadow(color: color.withOpacity(0.05), blurRadius: 10)],
      ),
      child: Column(
        children: [
          Text(label, style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
        ],
      ),
    );
  }

  Widget _buildOption(int index, String text, int correctIndex) {
    bool isSelected = _selectedAnswerIndex == index;
    bool isCorrect = index == correctIndex;
    
    Color boxColor = Colors.white;
    Color textColor = Colors.black87;
    Color borderColor = Colors.grey.shade200;

    if (_isAnswered) {
      if (isCorrect) {
        boxColor = Colors.green.shade50;
        borderColor = Colors.green;
        textColor = Colors.green.shade900;
      } else if (isSelected) {
        boxColor = Colors.red.shade50;
        borderColor = Colors.red;
        textColor = Colors.red.shade900;
      }
    }

    return GestureDetector(
      onTap: () => _answerQuestion(index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        margin: const EdgeInsets.only(bottom: 15),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        decoration: BoxDecoration(
          color: boxColor,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: borderColor, width: 2),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(child: Text(text, style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600, color: textColor))),
            if (_isAnswered && isCorrect) const Icon(Icons.check_circle_rounded, color: Colors.green),
            if (_isAnswered && isSelected && !isCorrect) const Icon(Icons.cancel_rounded, color: Colors.red),
          ],
        ),
      ),
    );
  }

  void _showHistorySheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (ctx) => Container(
        padding: const EdgeInsets.all(25),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
        ),
        child: Column(
          children: [
            Container(width: 50, height: 5, decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(10))),
            const SizedBox(height: 20),
            const Text("Performance Tracking 📈", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 15),
            Expanded(
              child: _history.isEmpty
                  ? const Center(child: Text("Start your first quiz to see scores!"))
                  : ListView.builder(
                      itemCount: _history.length,
                      itemBuilder: (c, i) => Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade50,
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(color: Colors.grey.shade200),
                        ),
                        child: ListTile(
                          leading: const CircleAvatar(backgroundColor: Colors.indigo, child: Icon(Icons.history, color: Colors.white, size: 20)),
                          title: Text(_history[i].split('|')[0], style: const TextStyle(fontWeight: FontWeight.bold)),
                          subtitle: Text(_history[i].split('|')[1], style: const TextStyle(fontSize: 12)),
                        ),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}