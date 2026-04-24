import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:async';
import 'dart:convert'; // ضروري لتحويل البيانات

class StreetQuiz7 extends StatefulWidget {
  const StreetQuiz7({super.key});

  @override
  State<StreetQuiz7> createState() => _StreetQuiz7State();
}

class Question {
  final String text;
  final List<String> options;
  final int correctAnswerIndex;
  Question(this.text, this.options, this.correctAnswerIndex);
}

class _StreetQuiz7State extends State<StreetQuiz7> {
  final FlutterTts _flutterTts = FlutterTts();
  int _currentQuestionIndex = 0;
  int _correctAnswers = 0;
  int _wrongAnswers = 0;
  int? _selectedAnswerIndex;
  bool _isAnswered = false;
  int _bestScore = 0;

  final List<Question> _questions = [
    Question("What is the boy doing in front of the Post Office?", ["Buying bread", "Posting a letter", "Eating an apple"], 1),
    Question("Where are the two women talking?", ["On the first floor", "In the bank", "On the street"], 0),
    Question("What is the first day of the week?", ["Sunday", "Monday", "Saturday"], 2),
    Question("Wednesday is the ..... day of the week.", ["fourth", "fifth", "third"], 1),
    Question("Where can Tim buy orange juice?", ["At the bakery", "At the supermarket", "At the bank"], 1),
    Question("Where is the supermarket located?", ["Next to the bookshop", "Behind the bakery", "Inside the bank"], 0),
    Question("What is the boy in the bakery wearing?", ["A white shirt", "A jacket", "Blue trousers"], 1),
    Question("Where is Hassan's house?", ["Next to the bank", "Behind the bakery", "On the first floor"], 1),
    Question("Who lives in the house next to the bookshop?", ["Fuad", "Amna", "Salwa"], 0),
    Question("Salwa's flat is ..... Amna's flat.", ["next to", "under", "behind"], 1),
    Question("What are the two men in front of the restaurant doing?", ["Drinking tea", "Eating pizza", "Reading books"], 0),
    Question("The two girls in front of the bakery are eating ......", ["Bread", "Apples", "Bananas"], 1),
    Question("Where is the man sitting in front of the bank?", ["On the floor", "On a chair", "On the stairs"], 1),
    Question("Which day comes after Monday?", ["Tuesday", "Wednesday", "Sunday"], 0),
    Question("What is the seventh day of the week?", ["Thursday", "Friday", "Saturday"], 1),
    Question("In the street, the boy is wearing blue ......", ["Shirts", "Trousers", "Jackets"], 1),
    Question("The word 'Street' starts with the letters ......", ["fl", "str", "fr"], 1),
    Question("Where is the boy buying bread?", ["In the supermarket", "In the bakery", "In the post office"], 1),
    Question("Amna lives on the ..... floor.", ["First", "Second", "Third"], 1),
    Question("Does Saleh speak English?", ["No, he doesn't", "Yes, he does", "He is Tim"], 1),
  ];

  @override
  void initState() {
    super.initState();
    _initTts();
    _loadData();
    _speakQuestion();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.45);
  }

  Future<void> _loadData() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() => _bestScore = prefs.getInt('best_score_street') ?? 0);
  }

  // ✅ حفظ النتيجة الحالية في سجل المحاولات
  Future<void> _saveToHistory() async {
    final prefs = await SharedPreferences.getInstance();
    
    // 1. تحديث الدرجة القصوى
    if (_correctAnswers > _bestScore) {
      await prefs.setInt('best_score_street', _correctAnswers);
      setState(() => _bestScore = _correctAnswers);
    }

    // 2. إضافة المحاولة للسجل (History)
    List<String> history = prefs.getStringList('street_quiz_history') ?? [];
    Map<String, dynamic> session = {
      'score': _correctAnswers,
      'total': _questions.length,
      'date': DateTime.now().toString().substring(0, 16), // تخزين التاريخ والوقت
    };
    history.add(jsonEncode(session));
    await prefs.setStringList('street_quiz_history', history);
  }

  // ✅ عرض سجل الدرجات في نافذة منبثقة
  void _showHistoryDialog() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> historyRaw = prefs.getStringList('street_quiz_history') ?? [];
    List<Map<String, dynamic>> history = historyRaw.map((e) => jsonDecode(e) as Map<String, dynamic>).toList().reversed.toList();

    showDialog(
      // ignore: use_build_context_synchronously
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("My Scores History 📝"),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        content: SizedBox(
          width: double.maxFinite,
          child: history.isEmpty 
            ? const Text("No attempts yet.") 
            : ListView.builder(
                shrinkWrap: true,
                itemCount: history.length,
                itemBuilder: (context, index) {
                  var item = history[index];
                  return ListTile(
                    leading: CircleAvatar(backgroundColor: Colors.indigo, child: Text("${item['score']}", style: const TextStyle(color: Colors.white))),
                    title: Text("Score: ${item['score']} / ${item['total']}"),
                    subtitle: Text("${item['date']}"),
                  );
                },
              ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Close")),
          TextButton(
            onPressed: () async {
              await prefs.remove('street_quiz_history');
              // ignore: use_build_context_synchronously
              Navigator.pop(context);
              // ignore: use_build_context_synchronously
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("History cleared!")));
            }, 
            child: const Text("Clear History", style: TextStyle(color: Colors.red))
          ),
        ],
      ),
    );
  }

  void _speakQuestion() => _flutterTts.speak(_questions[_currentQuestionIndex].text);

  void _handleAnswer(int index) {
    if (_isAnswered) return;
    setState(() {
      _selectedAnswerIndex = index;
      _isAnswered = true;
      if (index == _questions[_currentQuestionIndex].correctAnswerIndex) {
        _correctAnswers++;
        _flutterTts.speak("Correct");
      } else {
        _wrongAnswers++;
        _flutterTts.speak("Wrong");
      }
    });

    Timer(const Duration(seconds: 2), () {
      if (_currentQuestionIndex < _questions.length - 1) {
        setState(() {
          _currentQuestionIndex++;
          _selectedAnswerIndex = null;
          _isAnswered = false;
        });
        _speakQuestion();
      } else {
        _saveToHistory(); // ✅ حفظ عند النهاية
        _showResultDialog();
      }
    });
  }

  void _showResultDialog() {
    bool perfect = _correctAnswers == _questions.length;
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(perfect ? "🏆" : "🏅", style: const TextStyle(fontSize: 70)),
            const SizedBox(height: 15),
            const Text("Quiz Finished!", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            Text("Correct: $_correctAnswers | Wrong: $_wrongAnswers", style: const TextStyle(fontSize: 16)),
            const Divider(),
            Text("Best Score: $_bestScore", style: const TextStyle(color: Colors.indigo, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () { Navigator.pop(context); _showHistoryDialog(); }, 
              icon: const Icon(Icons.history), 
              label: const Text("Show My History"),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                TextButton(onPressed: () { Navigator.pop(context); _reset(); }, child: const Text("Retry")),
                ElevatedButton(onPressed: () { Navigator.pop(context); Navigator.pop(context); }, style: ElevatedButton.styleFrom(backgroundColor: Colors.red), child: const Text("Exit", style: TextStyle(color: Colors.white))),
              ],
            )
          ],
        ),
      ),
    );
  }

  void _reset() {
    setState(() { _currentQuestionIndex = 0; _correctAnswers = 0; _wrongAnswers = 0; _isAnswered = false; _selectedAnswerIndex = null; });
    _speakQuestion();
  }

  @override
  void dispose() { _flutterTts.stop(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    var q = _questions[_currentQuestionIndex];
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("Street Unit Quiz"), 
        backgroundColor: Colors.indigo,
        actions: [
          IconButton(onPressed: _showHistoryDialog, icon: const Icon(Icons.history, color: Colors.white)) // ✅ زر السجل في الهيدر
        ],
      ),
      body: Column(
        children: [
          _buildScoreBoard(),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  _buildQuestionCard(q.text),
                  const SizedBox(height: 20),
                  ...List.generate(q.options.length, (i) => _buildOption(i, q.options[i], q.correctAnswerIndex)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // باقي عناصر الـ UI (نفس الكود السابق)
  Widget _buildScoreBoard() {
    return Container(
      padding: const EdgeInsets.all(15),
      margin: const EdgeInsets.all(15),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15), boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4)]),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _scoreItem("Q", "${_currentQuestionIndex + 1}/20", Colors.blue),
          _scoreItem("Correct", "$_correctAnswers", Colors.green),
          _scoreItem("Wrong", "$_wrongAnswers", Colors.red),
        ],
      ),
    );
  }

  Widget _scoreItem(String label, String val, Color col) => Column(children: [Text(label, style: const TextStyle(fontSize: 12)), Text(val, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: col))]);

  Widget _buildQuestionCard(String text) => Container(
    width: double.infinity, padding: const EdgeInsets.all(25),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.indigo.shade100)),
    child: InkWell(onTap: _speakQuestion, child: Text(text, textAlign: TextAlign.center, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.indigo))),
  );

  Widget _buildOption(int index, String text, int correctIndex) {
    Color bColor = Colors.white;
    if (_isAnswered) {
      if (index == correctIndex) {
        bColor = Colors.green.shade100;
      // ignore: curly_braces_in_flow_control_structures
      } else if (_selectedAnswerIndex == index) bColor = Colors.red.shade100;
    }
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: InkWell(
        onTap: () => _handleAnswer(index),
        child: Container(
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(color: bColor, borderRadius: BorderRadius.circular(12), border: Border.all(color: _isAnswered && index == correctIndex ? Colors.green : Colors.grey[300]!)),
          child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(text, style: const TextStyle(fontSize: 16)), if (_isAnswered && index == correctIndex) const Icon(Icons.check, color: Colors.green)]),
        ),
      ),
    );
  }
}