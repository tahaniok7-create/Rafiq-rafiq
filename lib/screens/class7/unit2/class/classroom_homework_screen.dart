import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class ClassroomHomeworkScreen extends StatefulWidget {
  const ClassroomHomeworkScreen({super.key});

  @override
  State<ClassroomHomeworkScreen> createState() => _ClassroomHomeworkScreenState();
}

class _ClassroomHomeworkScreenState extends State<ClassroomHomeworkScreen> {
  final FlutterTts _tts = FlutterTts();
  
  Map<int, String> answers = {1: "", 2: "", 3: ""};
  int? activeQuestion; 
  bool isTitleReading = false; 
  String? lastSelectedBox; 

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() async {
    await _tts.setLanguage("en-US");
    await _tts.setSpeechRate(0.4); 
  }

  void _speakTitle() async {
    setState(() => isTitleReading = true);
    await _tts.stop();
    await _tts.speak("Look, read and write");
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) setState(() => isTitleReading = false);
    });
  }

  void _speakQuestion(String text, int questionId) async {
    setState(() => activeQuestion = questionId);
    await _tts.stop();
    await _tts.speak(text);
  }

  // دالة التحقق المعدلة لنطق الإجابة وتحديث النص
  void _handleOptionClick(String option) async {
    if (activeQuestion == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Tap a question first! (1, 2, or 3)")),
      );
      return;
    }

    bool isCorrect = false;
    String fullSentence = "";

    // منطق التحقق وتجهيز الجملة الكاملة للنطق
    if (activeQuestion == 1 && option == "on the table") {
      isCorrect = true;
      fullSentence = "The bag is on the table";
    } else if (activeQuestion == 2 && option == "in the bag") {
      isCorrect = true;
      fullSentence = "The plane is in the bag";
    } else if (activeQuestion == 3 && option == "under the table") {
      isCorrect = true;
      fullSentence = "The car is under the table";
    }

    if (isCorrect) {
      setState(() {
        lastSelectedBox = option;
        answers[activeQuestion!] = option;
      });

      // نطق الإجابة كاملة
      await _tts.stop();
      await _tts.speak(fullSentence);
    } else {
      // نطق كلمة "Try again" إذا كانت الإجابة خاطئة لهذا السؤال
      await _tts.stop();
      await _tts.speak("Try again");
    }

    Future.delayed(const Duration(milliseconds: 500), () {
      if (mounted) setState(() => lastSelectedBox = null);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Homework: Where is it?"),
        backgroundColor: Colors.teal,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            GestureDetector(
              onTap: _speakTitle,
              child: Center(
                child: Text(
                  "Look, read and write.",
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: isTitleReading ? Colors.red : Colors.black,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),

            _buildIllustration(),

            const SizedBox(height: 25),

            // خيارات الإجابة
            Wrap(
              spacing: 12,
              runSpacing: 10,
              alignment: WrapAlignment.center,
              children: [
                _buildOptionBox("under the table"),
                _buildOptionBox("in the bag"),
                _buildOptionBox("on the table"),
              ],
            ),

            const SizedBox(height: 30),

            // قائمة الأسئلة
            _buildQuestionItem(1, "Where is the bag?", "The bag is"),
            _buildQuestionItem(2, "Where is the plane?", "The plane is"),
            _buildQuestionItem(3, "Where is the car?", "The car is"),
          ],
        ),
      ),
    );
  }

  Widget _buildIllustration() {
    return Container(
      height: 200,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.grey[50],
        border: Border.all(color: Colors.teal.withValues(alpha: 0.1), width: 2),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(bottom: 50, child: Icon(Icons.table_bar, size: 120, color: Colors.brown[400])),
          Positioned(top: 35, child: Icon(Icons.shopping_bag, size: 45, color: Colors.orange[900])),
          Positioned(top: 48, child: Icon(Icons.airplanemode_active, size: 22, color: Colors.blue[800])),
          Positioned(bottom: 10, child: Icon(Icons.directions_car, size: 55, color: Colors.red[700])),
        ],
      ),
    );
  }

  Widget _buildOptionBox(String text) {
    bool isSelected = lastSelectedBox == text;
    return GestureDetector(
      onTap: () => _handleOptionClick(text),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? Colors.green : Colors.white,
          border: Border.all(color: Colors.black, width: 1.5),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          text,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: isSelected ? Colors.white : Colors.black,
          ),
        ),
      ),
    );
  }

  Widget _buildQuestionItem(int id, String questionText, String prefix) {
    bool isCurrent = activeQuestion == id;
    return Padding(
      padding: const EdgeInsets.only(bottom: 25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: () => _speakQuestion(questionText, id),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 14,
                  backgroundColor: isCurrent ? Colors.blue : Colors.black,
                  child: Text("$id", style: const TextStyle(color: Colors.white, fontSize: 14)),
                ),
                const SizedBox(width: 10),
                Text(
                  questionText,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: isCurrent ? Colors.blue : Colors.black,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.only(left: 40),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.only(bottom: 5),
              decoration: const BoxDecoration(
                border: Border(bottom: BorderSide(color: Colors.black54, width: 1.5)),
              ),
              child: RichText(
                text: TextSpan(
                  style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
                  children: [
                    TextSpan(text: "$prefix ", style: const TextStyle(color: Colors.black)),
                    TextSpan(
                      text: answers[id], 
                      style: const TextStyle(color: Colors.red, fontStyle: FontStyle.italic, decoration: TextDecoration.underline)
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _tts.stop();
    super.dispose();
  }
}