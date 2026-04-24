import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:shared_preferences/shared_preferences.dart'; // ✅ إضافة مكتبة التخزين

class VerbMasterQuizPage extends StatefulWidget {
  final Color themeColor;
  const VerbMasterQuizPage({super.key, this.themeColor = Colors.deepPurple});

  @override
  State<VerbMasterQuizPage> createState() => _VerbMasterQuizPageState();
}

class _VerbMasterQuizPageState extends State<VerbMasterQuizPage> {
  final FlutterTts flutterTts = FlutterTts();
  int currentQuestionIndex = 0;
  int correctAnswers = 0;
  int wrongAnswers = 0;
  String? selectedOption;
  bool isAnswered = false;
  List<String> _scoreHistory = []; // ✅ قائمة لتخزين السجل

  final List<Map<String, dynamic>> questions = [
    {'q': 'What is the V2 (Past) of "Go"?', 'opts': ['Gone', 'Went', 'Goes'], 'a': 'Went'},
    {'q': 'Choose the Transport word:', 'opts': ['Father', 'Bus', 'Sister'], 'a': 'Bus'},
    {'q': 'What is the V3 of "See"?', 'opts': ['Saw', 'Seen', 'Seeing'], 'a': 'Seen'},
    {'q': 'Write the number "Eleven" in digits:', 'opts': ['11', '12', '10'], 'a': '11'},
    {'q': '"Mother" belongs to which category?', 'opts': ['Transport', 'Colors', 'Family'], 'a': 'Family'},
    {'q': 'What is the V2 of "Eat"?', 'opts': ['Eaten', 'Eats', 'Ate'], 'a': 'Ate'},
    {'q': 'Which color is the result of mixing Blue and Red?', 'opts': ['Purple', 'Green', 'Yellow'], 'a': 'Purple'},
    {'q': 'What is the V3 of "Write"?', 'opts': ['Wrote', 'Written', 'Writes'], 'a': 'Written'},
    {'q': 'Choose the correct spelling:', 'opts': ['Bicycle', 'Bycicle', 'Bicycal'], 'a': 'Bicycle'},
    {'q': 'What is the V2 of "Drink"?', 'opts': ['Drunk', 'Drinks', 'Drank'], 'a': 'Drank'},
    {'q': 'The word "Plane" is a form of:', 'opts': ['Family', 'Transport', 'Verb'], 'a': 'Transport'},
    {'q': 'What is the V1 of "Slept"?', 'opts': ['Sleep', 'Sleeps', 'Sleeping'], 'a': 'Sleep'},
    {'q': 'Which number comes after "Fourteen"?', 'opts': ['Thirteen', 'Fifteen', 'Sixteen'], 'a': 'Fifteen'},
    {'q': 'What is the V3 of "Do"?', 'opts': ['Did', 'Done', 'Does'], 'a': 'Done'},
    {'q': 'Choose the Family member:', 'opts': ['Boat', 'Brother', 'Car'], 'a': 'Brother'},
    {'q': 'What is the V2 of "Speak"?', 'opts': ['Spoke', 'Spoken', 'Speaks'], 'a': 'Spoke'},
    {'q': 'What color is the sky on a clear day?', 'opts': ['Red', 'Blue', 'Black'], 'a': 'Blue'},
    {'q': 'What is the V3 of "Break"?', 'opts': ['Broke', 'Broken', 'Breaks'], 'a': 'Broken'},
    {'q': 'How many is "Seven + Three"?', 'opts': ['Nine', 'Ten', 'Eleven'], 'a': 'Ten'},
    {'q': 'What is the V1 of "Came"?', 'opts': ['Come', 'Coming', 'Comes'], 'a': 'Come'},
  ];

  @override
  void initState() {
    super.initState();
    flutterTts.setLanguage("en-US");
    flutterTts.setSpeechRate(0.4);
    _loadScoreHistory(); // ✅ تحميل السجل عند البدء
  }

  // ✅ دالة تحميل البيانات من ذاكرة الجهاز
  Future<void> _loadScoreHistory() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _scoreHistory = prefs.getStringList('verb_master_history') ?? [];
    });
  }

  // ✅ دالة حفظ النتيجة الجديدة بشكل مستقل
  Future<void> _saveScore() async {
    final prefs = await SharedPreferences.getInstance();
    String time = "${DateTime.now().day}/${DateTime.now().month} ${DateTime.now().hour}:${DateTime.now().minute}";
    String entry = "Score: $correctAnswers/${questions.length} ($time)";
    
    _scoreHistory.insert(0, entry); // إضافة النتيجة الجديدة في الأعلى
    if (_scoreHistory.length > 10) _scoreHistory.removeLast(); // الاحتفاظ بآخر 10 نتائج فقط
    
    await prefs.setStringList('verb_master_history', _scoreHistory);
    setState(() {});
  }

  void _checkAnswer(String option) {
    if (isAnswered) return;
    setState(() {
      selectedOption = option;
      isAnswered = true;
      if (option == questions[currentQuestionIndex]['a']) {
        correctAnswers++;
      } else {
        wrongAnswers++;
      }
    });
    _speak(option == questions[currentQuestionIndex]['a'] ? "Correct!" : "Wrong answer");
  }

  void _nextQuestion() {
    setState(() {
      if (currentQuestionIndex < questions.length - 1) {
        currentQuestionIndex++;
        selectedOption = null;
        isAnswered = false;
      } else {
        _saveScore(); // ✅ حفظ الدرجة عند إنهاء الاختبار
        _showResultDialog();
      }
    });
  }

  Future<void> _speak(String text) async {
    await flutterTts.stop();
    await flutterTts.speak(text);
  }

  void _showResultDialog() {
    bool isPerfect = correctAnswers == questions.length;
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (isPerfect) ...[
              const Icon(Icons.emoji_events, color: Colors.amber, size: 100),
              const Text("🏆 EXCELLENT! 🏆", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.orange)),
              const Text("You are a Verb Master!", style: TextStyle(fontSize: 16)),
            ] else ...[
              const Icon(Icons.stars, color: Colors.blue, size: 80),
              const Text("Quiz Completed!", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            ],
            const SizedBox(height: 25),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _resultStat("Correct", "$correctAnswers", Colors.green),
                _resultStat("Wrong", "$wrongAnswers", Colors.red),
              ],
            ),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: widget.themeColor, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))),
                onPressed: () {
                  Navigator.pop(context);
                  setState(() {
                    currentQuestionIndex = 0;
                    correctAnswers = 0;
                    wrongAnswers = 0;
                    isAnswered = false;
                  });
                },
                child: const Text("Restart Quiz", style: TextStyle(color: Colors.white)),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _resultStat(String label, String value, Color color) {
    return Column(
      children: [
        Text(label, style: const TextStyle(fontSize: 14, color: Colors.grey)),
        Text(value, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: color)),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    var q = questions[currentQuestionIndex];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Verb Master Quiz", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: widget.themeColor,
        centerTitle: true,
        elevation: 0,
        actions: [
          // ✅ إضافة قائمة منسدلة لعرض السجل
          PopupMenuButton<String>(
            icon: const Icon(Icons.history, color: Colors.white),
            onSelected: (value) {},
            itemBuilder: (context) {
              if (_scoreHistory.isEmpty) {
                return [const PopupMenuItem(enabled: false, child: Text("No scores yet"))];
              }
              return _scoreHistory.map((score) {
                return PopupMenuItem(value: score, child: Text(score, style: const TextStyle(fontSize: 13)));
              }).toList();
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _scoreBox("Q: ${currentQuestionIndex + 1}/${questions.length}", Colors.blue),
                _scoreBox("✅ $correctAnswers", Colors.green),
                _scoreBox("❌ $wrongAnswers", Colors.red),
              ],
            ),
            const SizedBox(height: 25),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: [widget.themeColor, widget.themeColor.withOpacity(0.7)]),
                borderRadius: BorderRadius.circular(25),
                boxShadow: [BoxShadow(color: widget.themeColor.withOpacity(0.3), blurRadius: 10, offset: const Offset(0, 5))],
              ),
              child: Column(
                children: [
                  IconButton(
                    icon: const Icon(Icons.volume_up, color: Colors.white, size: 35),
                    onPressed: () => _speak(q['q']),
                  ),
                  Text(
                    q['q'],
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 35),
            ...List.generate(q['opts'].length, (index) {
              String option = q['opts'][index];
              bool isCorrectOpt = option == q['a'];
              Color borderColor = Colors.grey.shade300;
              Color bgColor = Colors.white;

              if (isAnswered) {
                if (isCorrectOpt) {
                  borderColor = Colors.green;
                  bgColor = Colors.green.shade50;
                } else if (selectedOption == option) {
                  borderColor = Colors.red;
                  bgColor = Colors.red.shade50;
                }
              }

              return Padding(
                padding: const EdgeInsets.only(bottom: 18),
                child: InkWell(
                  onTap: () => _checkAnswer(option),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    width: double.infinity,
                    height: 65,
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    decoration: BoxDecoration(
                      color: bgColor,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: borderColor, width: 2.5),
                    ),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Text(
                          option,
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
                        ),
                        if (isAnswered)
                          Positioned(
                            right: 0,
                            child: isCorrectOpt 
                              ? const Icon(Icons.check_circle, color: Colors.green, size: 28)
                              : (selectedOption == option ? const Icon(Icons.cancel, color: Colors.red, size: 28) : const SizedBox()),
                          ),
                      ],
                    ),
                  ),
                ),
              );
            }),
            const SizedBox(height: 10),
            if (isAnswered)
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: widget.themeColor,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                    elevation: 5,
                  ),
                  onPressed: _nextQuestion,
                  child: Text(
                    currentQuestionIndex == questions.length - 1 ? "FINISH" : "NEXT QUESTION",
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _scoreBox(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color, width: 1.5),
      ),
      child: Text(text, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 16)),
    );
  }

  @override
  void dispose() {
    flutterTts.stop();
    super.dispose();
  }
}