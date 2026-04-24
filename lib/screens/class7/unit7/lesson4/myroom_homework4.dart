import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class MyRoomHomework4 extends StatefulWidget {
  const MyRoomHomework4({super.key});

  @override
  State<MyRoomHomework4> createState() => _MyRoomHomework4State();
}

class _MyRoomHomework4State extends State<MyRoomHomework4> {
  final FlutterTts _flutterTts = FlutterTts();
  
  // تخزين حالات الإجابات لفقرة A
  Map<int, String?> answersA = {};
  
  // الإجابات الصحيحة لفقرة A (Yes = true, No = false)
  final Map<int, bool> correctAnswersA = {
    1: true,  // Two armchairs (Yes)
    2: true,  // Six pictures (Yes)
    3: false, // Lamp behind (No)
    4: true,  // Small table next to sofa (Yes)
    5: true,  // Bananas on table (Yes)
    6: false, // Cassettes next to stereo (No)
  };

  // تخزين الإجابات المرتبة لفقرة B
  Map<int, String> answersB = {1: "", 2: "", 3: ""};
  final Map<int, String> correctAnswersB = {
    1: "The lamp is behind the sofa.",
    2: "The small table is in front of the sofa.",
    3: "The cassettes are on the shelf.",
  };

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setPitch(1.0);
    _flutterTts.setSpeechRate(0.4);
  }

  Future<void> _speak(String text) async {
    await _flutterTts.stop();
    await _flutterTts.speak(text);
  }

  @override
  void dispose() {
    _flutterTts.stop(); // إيقاف النطق فوراً عند الخروج من الصفحة ✅
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // تم استخدام المتغيرات هنا لتجنب أي Warnings ✅
    const TextStyle sectionTitleStyle = TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black);
    const TextStyle questionStyle = TextStyle(fontSize: 18, color: Colors.black87, height: 1.5);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text("Homework - Page 62", style: TextStyle(color: Colors.black)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("7.6", style: TextStyle(color: Colors.grey.shade700, fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),

            // --- Section A ---
            const Row(
              children: [
                Text("A", style: sectionTitleStyle),
                SizedBox(width: 20),
                Text("Read and do.", style: sectionTitleStyle),
              ],
            ),
            const SizedBox(height: 15),
            const Center(
              child: Text("Yes = ✓      No = ✘", style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500, color: Colors.black54)),
            ),
            const SizedBox(height: 20),

            _buildQuestionA(1, "There are two armchairs in the room.", questionStyle),
            _buildQuestionA(2, "There are six pictures on the wall.", questionStyle),
            _buildQuestionA(3, "There is a lamp in front of the sofa.", questionStyle),
            _buildQuestionA(4, "There is a small table next to the sofa.", questionStyle),
            _buildQuestionA(5, "There are some bananas on the table.", questionStyle),
            _buildQuestionA(6, "There are some cassettes on the table.", questionStyle),

            const SizedBox(height: 40),

            // --- Section B ---
            const Row(
              children: [
                Text("B", style: sectionTitleStyle),
                SizedBox(width: 20),
                Text("Re-order and write.", style: sectionTitleStyle),
              ],
            ),
            const SizedBox(height: 30),

            _buildQuestionB(1, "The lamp / behind / is / the sofa.", 1),
            _buildQuestionB(2, "in front of / is / the sofa. / The small table", 2),
            _buildQuestionB(3, "the shelf. / on / The cassettes / are", 3),

            const SizedBox(height: 50),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text("62", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // بناء أسئلة الصح والخطأ (A)
  Widget _buildQuestionA(int index, String text, TextStyle style) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Row(
        children: [
          SizedBox(width: 25, child: Text("$index", style: style.copyWith(fontWeight: FontWeight.bold))),
          Expanded(
            child: GestureDetector(
              onTap: () => _speak(text),
              child: Text(text, style: style),
            ),
          ),
          const SizedBox(width: 10),
          _answerBox(index, "Yes", "✓"),
          const SizedBox(width: 8),
          _answerBox(index, "No", "✘"),
        ],
      ),
    );
  }

  Widget _answerBox(int index, String type, String symbol) {
    bool isSelected = answersA[index] == type;
    bool isCorrectChoice = (type == "Yes" && correctAnswersA[index] == true) || 
                           (type == "No" && correctAnswersA[index] == false);

    return GestureDetector(
      onTap: () {
        setState(() {
          answersA[index] = type;
        });
        _speak(isCorrectChoice ? "Correct" : "Try again");
      },
      child: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.black38),
          color: isSelected 
              ? (isCorrectChoice ? Colors.green.shade100 : Colors.red.shade100) 
              : Colors.transparent,
          borderRadius: BorderRadius.circular(4),
        ),
        child: Center(
          child: Text(
            isSelected ? symbol : "", 
            style: TextStyle(
              fontSize: 22, 
              fontWeight: FontWeight.bold, 
              color: isCorrectChoice ? Colors.green.shade700 : Colors.red.shade700
            )
          ),
        ),
      ),
    );
  }

  // بناء أسئلة الترتيب (B)
  Widget _buildQuestionB(int index, String scrambled, int questionNum) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("$index", style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(width: 15),
              Expanded(
                child: GestureDetector(
                  onTap: () => _speak(scrambled),
                  child: Text(scrambled, style: const TextStyle(fontSize: 18, color: Colors.black87)),
                ),
              ),
            ],
          ),
          const SizedBox(height: 5),
          GestureDetector(
            onTap: () {
              setState(() {
                answersB[questionNum] = correctAnswersB[questionNum]!;
              });
              _speak(correctAnswersB[questionNum]!);
            },
            child: Container(
              width: double.infinity,
              margin: const EdgeInsets.only(left: 30),
              padding: const EdgeInsets.only(bottom: 5, left: 10),
              decoration: const BoxDecoration(
                border: Border(bottom: BorderSide(color: Colors.black26, width: 1.5))
              ),
              child: Text(
                answersB[questionNum]!,
                style: const TextStyle(
                  fontSize: 20, 
                  color: Colors.blueAccent, 
                  fontFamily: 'cursive', 
                  fontWeight: FontWeight.w500
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}