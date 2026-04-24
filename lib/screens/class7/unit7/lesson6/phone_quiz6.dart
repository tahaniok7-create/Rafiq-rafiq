import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:async';

class PhoneQuiz6 extends StatefulWidget {
  const PhoneQuiz6({super.key});

  @override
  State<PhoneQuiz6> createState() => _PhoneQuiz6State();
}

class Question {
  final String text;
  final List<String> options;
  final int correctAnswerIndex;
  Question(this.text, this.options, this.correctAnswerIndex);
}

class _PhoneQuiz6State extends State<PhoneQuiz6> {
  final FlutterTts _flutterTts = FlutterTts();
  int _currentQuestionIndex = 0;
  int _correctAnswers = 0;
  int _wrongAnswers = 0;
  int? _selectedAnswerIndex;
  bool _isAnswered = false;
  int _bestScore = 0;
  List<String> _scoreHistory = []; // ✅ قائمة لتخزين سجل الدرجات لهذا الاختبار

  final List<Question> _questions = [
    Question("Who is watching TV in the lesson?", ["Tom", "Mr White", "Anne"], 1),
    Question("Why can't Tom answer the phone?", ["He is sleeping", "He is washing his hair", "He is doing homework"], 1),
    Question("What are Anne and Kim doing?", ["Cooking", "Watching TV", "Doing homework"], 2),
    Question("Who finally answers the telephone?", ["Tom", "Mrs White", "Mr White"], 1),
    Question("In the homework, what is Sam doing in picture 1-B?", ["Buying bread", "Buying meat", "Buying bananas"], 0),
    Question("In picture 2-B, Sam is brushing his ......", ["Hair", "Face", "Teeth"], 2),
    Question("Where is Sam sitting in picture 3-B?", ["On the sofa", "On the rug", "On the chair"], 1),
    Question("What is Sam doing in picture 4-A?", ["Reading", "Singing", "Watching TV"], 2),
    Question("In picture 5-B, Sam is playing ......", ["Tennis", "Football", "Basketball"], 1),
    Question("What is Sam doing in picture 6-A?", ["Riding a bicycle", "Talking to a man", "Sleeping"], 0),
    Question("In the vocabulary, where is the phone ringing?", ["In the park", "In the restaurant", "In the car"], 1),
    Question("What is Dad eating in the restaurant?", ["Pasta", "Pizza", "Salad"], 1),
    Question("Where did the student lose his phone?", ["Under the sofa", "In the bag", "At school"], 0),
    Question("Is Sara helping her mother in the kitchen?", ["Yes, she is", "No, she isn't", "She is at school"], 0),
    Question("Where should you turn off your phone?", ["At home", "At school", "In the garden"], 1),
    Question("In the song, what sound does the phone make?", ["Ringing", "Singing", "Talking"], 0),
    Question("Sam is swimming in the ..... in picture 5-C.", ["Pool", "Sea", "River"], 1),
    Question("In picture 6-C, who is Sam talking to?", ["His mother", "A man", "His sister"], 1),
    Question("What is Sam doing in picture 4-B?", ["Sleeping", "Singing a song", "Watching TV"], 1),
    Question("Does the new phone have a great camera?", ["Yes, it does", "No, it doesn't", "It has no camera"], 0),
  ];

  @override
  void initState() {
    super.initState();
    _initTts();
    _loadData(); // تحميل أفضل نتيجة والسجل
    _speakQuestion();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.45);
  }

  // ✅ تحميل البيانات المحفوظة لهذا الاختبار حصراً
  Future<void> _loadData() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _bestScore = prefs.getInt('best_score_phone') ?? 0;
      _scoreHistory = prefs.getStringList('score_history_phone') ?? [];
    });
  }

  // ✅ حفظ النتيجة الحالية في السجل وتحديث أفضل درجة
  Future<void> _saveScore() async {
    final prefs = await SharedPreferences.getInstance();
    
    // 1. تحديث أفضل نتيجة
    if (_correctAnswers > _bestScore) {
      await prefs.setInt('best_score_phone', _correctAnswers);
      setState(() => _bestScore = _correctAnswers);
    }

    // 2. إضافة النتيجة الحالية للسجل مع التاريخ والوقت
    String timestamp = "${DateTime.now().day}/${DateTime.now().month} - ${DateTime.now().hour}:${DateTime.now().minute.toString().padLeft(2, '0')}";
    _scoreHistory.insert(0, "Score: $_correctAnswers/20 ($timestamp)");
    
    // الاحتفاظ بآخر 10 محاولات فقط
    if (_scoreHistory.length > 10) _scoreHistory.removeLast();
    
    await prefs.setStringList('score_history_phone', _scoreHistory);
    setState(() {});
  }

  // ✅ نافذة عرض سجل الدرجات
  void _showHistoryDialog() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(25))),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text("My Progress - سجل درجاتي", 
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.indigo)),
              const Divider(),
              _scoreHistory.isEmpty 
                ? const Padding(padding: EdgeInsets.all(20), child: Text("No scores saved yet!"))
                : Flexible(
                    child: ListView.builder(
                      shrinkWrap: true,
                      itemCount: _scoreHistory.length,
                      itemBuilder: (context, index) {
                        return ListTile(
                          leading: const Icon(Icons.stars, color: Colors.amber),
                          title: Text(_scoreHistory[index]),
                          trailing: const Icon(Icons.arrow_right, color: Colors.grey),
                        );
                      },
                    ),
                  ),
            ],
          ),
        );
      },
    );
  }

  void _speakQuestion() {
    _flutterTts.speak(_questions[_currentQuestionIndex].text);
  }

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
        _saveScore(); // حفظ الدرجة عند انتهاء الاختبار
        _showResultDialog();
      }
    });
  }

  void _showResultDialog() {
    bool isWinner = _correctAnswers == _questions.length;
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(isWinner ? "🏆" : "🏅", style: const TextStyle(fontSize: 80)),
            const SizedBox(height: 20),
            Text(isWinner ? "Fantastic! You are a Hero!" : "Good Job!",
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Text("Correct: $_correctAnswers", style: const TextStyle(color: Colors.green, fontSize: 18, fontWeight: FontWeight.bold)),
            Text("Wrong: $_wrongAnswers", style: const TextStyle(color: Colors.red, fontSize: 18)),
            const Divider(),
            Text("Best Score: $_bestScore", style: const TextStyle(color: Colors.indigo)),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () { Navigator.pop(context); _resetQuiz(); },
                  child: const Text("Retry"),
                ),
                ElevatedButton(
                  onPressed: () { Navigator.pop(context); Navigator.pop(context); },
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                  child: const Text("Exit", style: TextStyle(color: Colors.white)),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }

  void _resetQuiz() {
    setState(() {
      _currentQuestionIndex = 0;
      _correctAnswers = 0;
      _wrongAnswers = 0;
      _selectedAnswerIndex = null;
      _isAnswered = false;
    });
    _speakQuestion();
  }

  @override
  void dispose() {
    _flutterTts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var currentQ = _questions[_currentQuestionIndex];

    return Scaffold(
      backgroundColor: const Color(0xFFF3F6FF),
      appBar: AppBar(
        title: const Text("Phone & Activities Quiz"),
        centerTitle: true,
        backgroundColor: Colors.indigo,
        elevation: 0,
        actions: [
          // ✅ زر "سجل درجاتي" في أعلى الصفحة
          IconButton(
            icon: const Icon(Icons.history_edu_rounded, color: Colors.white, size: 28),
            onPressed: _showHistoryDialog,
            tooltip: "Saved Scores",
          )
        ],
      ),
      body: Column(
        children: [
          _buildTopPanel(),
          
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  _buildQuestionCard(currentQ.text),
                  const SizedBox(height: 30),
                  ...List.generate(currentQ.options.length, (index) {
                    return _buildOptionButton(index, currentQ.options[index], currentQ.correctAnswerIndex);
                  }),
                ],
              ),
            ),
          ),
          
          Container(
            padding: const EdgeInsets.all(15),
            color: Colors.white,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.emoji_events, color: Colors.amber, size: 20),
                const SizedBox(width: 10),
                Text("Best Score: $_bestScore", style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.indigo)),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildTopPanel() {
    return Container(
      margin: const EdgeInsets.all(15),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 5)],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _statBox("Question", "${_currentQuestionIndex + 1}/20", Colors.blue),
          _statBox("Correct", "$_correctAnswers", Colors.green),
          _statBox("Wrong", "$_wrongAnswers", Colors.red),
        ],
      ),
    );
  }

  Widget _statBox(String label, String value, Color color) {
    return Column(
      children: [
        Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
        Text(value, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: color)),
      ],
    );
  }

  Widget _buildQuestionCard(String text) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.indigo.shade100),
      ),
      child: GestureDetector(
        onTap: _speakQuestion,
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.indigo),
        ),
      ),
    );
  }

  Widget _buildOptionButton(int index, String text, int correctIndex) {
    Color btnColor = Colors.white;
    if (_isAnswered) {
      if (index == correctIndex) {
        btnColor = Colors.green.shade100;
      } else if (_selectedAnswerIndex == index) {
        btnColor = Colors.red.shade100;
      }
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: InkWell(
        onTap: () => _handleAnswer(index),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 20),
          decoration: BoxDecoration(
            color: btnColor,
            borderRadius: BorderRadius.circular(15),
            border: Border.all(
              color: _isAnswered && index == correctIndex ? Colors.green : Colors.grey.shade300,
              width: 2,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(text, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),
              if (_isAnswered && index == correctIndex) const Icon(Icons.check_circle, color: Colors.green),
              if (_isAnswered && _selectedAnswerIndex == index && index != correctIndex) const Icon(Icons.cancel, color: Colors.red),
            ],
          ),
        ),
      ),
    );
  }
}