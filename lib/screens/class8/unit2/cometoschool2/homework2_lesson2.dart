import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class Homework2SchoolPage extends StatefulWidget {
  const Homework2SchoolPage({super.key});

  @override
  State<Homework2SchoolPage> createState() => _Homework2SchoolPageState();
}

class _Homework2SchoolPageState extends State<Homework2SchoolPage> {
  final FlutterTts flutterTts = FlutterTts();
  String activeText = "";
  int _currentWordIndex = -1;
  List<String> _words = [];

  @override
  void initState() {
    super.initState();
    flutterTts.setProgressHandler((String text, int start, int end, String word) {
      setState(() {
        _currentWordIndex = _words.indexWhere((w) => 
          w.replaceAll(RegExp(r'[?.,]'), '') == word.replaceAll(RegExp(r'[?.,]'), ''));
      });
    });

    flutterTts.setCompletionHandler(() {
      setState(() {
        activeText = "";
        _currentWordIndex = -1;
      });
    });
  }

  Future<void> _speak(String text) async {
    await flutterTts.stop();
    setState(() {
      activeText = text;
      _words = text.split(" ");
    });
    await flutterTts.setLanguage("en-US");
    await flutterTts.setSpeechRate(0.4);
    await flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("Workbook - Page 16 & 17", 
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.indigoAccent,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // تمرين 2.2 - A
            _buildSectionHeader("2.2", "A  Read and do."),
            _buildTrueFalseExercise(),
            
            const SizedBox(height: 25),
            
            // تمرين 2.2 - B
            _buildSectionHeader("", "B  Correct the sentences."),
            _buildCorrectSentences(),

            const SizedBox(height: 25),

            // تمرين 2.3 - Read and write
            _buildSectionHeader("2.3", "Read and write."),
            _buildTakeCareSection(),

            const SizedBox(height: 25),

            // تمرين 2.4 - Read and do
            _buildSectionHeader("2.4", "Read and do. (Hassan's Accident)"),
            _buildHassanStatusExercise(),

            const SizedBox(height: 25),

            // تمرين 2.5 - Write the story
            _buildSectionHeader("2.5", "Write the story."),
            _buildStoryWritingSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String number, String title) {
    return Row(
      children: [
        if (number.isNotEmpty)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            color: Colors.grey[400],
            child: Text(number, style: const TextStyle(fontWeight: FontWeight.bold)),
          ),
        const SizedBox(width: 10),
        Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      ],
    );
  }

  // تمرين الصح والخطأ (2.2 A)
  Widget _buildTrueFalseExercise() {
    final List<Map<String, dynamic>> items = [
      {"q": "1  Hassan ran to school.", "ans": true},
      {"q": "2  Ali came by car.", "ans": false},
      {"q": "3  Aisha walked.", "ans": true},
      {"q": "4  Fatma ran.", "ans": false},
      {"q": "5  Najeeb came by bus.", "ans": true},
    ];

    return Container(
      padding: const EdgeInsets.all(10),
      color: Colors.white,
      child: Column(
        children: items.map((item) => InkWell(
          onTap: () => _speak(item['q']),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 5),
            child: Row(
              children: [
                Expanded(child: Text(item['q'], style: const TextStyle(fontSize: 16))),
                Container(
                  width: 30, height: 30,
                  decoration: BoxDecoration(border: Border.all(color: Colors.black)),
                  child: Icon(item['ans'] ? Icons.check : Icons.close, 
                    color: item['ans'] ? Colors.green : Colors.red, size: 20),
                ),
              ],
            ),
          ),
        )).toList(),
      ),
    );
  }

  // تمرين تصحيح الجمل (2.2 B)
  Widget _buildCorrectSentences() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(15),
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildCorrectionItem("1  Ali didn't come by car.", "He came by bicycle."),
          _buildCorrectionItem("2  Jack didn't come to school.", "He went fishing."),
        ],
      ),
    );
  }

  Widget _buildCorrectionItem(String wrong, String correct) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InkWell(onTap: () => _speak(wrong), child: Text(wrong)),
        const Divider(color: Colors.black54),
        InkWell(onTap: () => _speak(correct), 
          child: Text(correct, style: const TextStyle(color: Colors.blue, fontWeight: FontWeight.bold))),
        const SizedBox(height: 10),
      ],
    );
  }

  // تمرين قواعد السلامة (2.3)
  Widget _buildTakeCareSection() {
    final rules = ["1  Stop.", "2  Look left.", "3  Look right.", "4  Look left again.", "5  Walk across the street."];
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(border: Border.all(color: Colors.black)),
      child: Column(
        children: [
          const Text("Take care", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          ...rules.map((rule) => InkWell(
            onTap: () => _speak(rule),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Text(rule, style: const TextStyle(fontSize: 16, color: Colors.indigo)),
            ),
          )),
        ],
      ),
    );
  }

  // تمرين حادث حسن (2.4)
  Widget _buildHassanStatusExercise() {
    final List<Map<String, dynamic>> steps = [
      {"t": "1  Hassan walked up the street.", "v": true},
      {"t": "2  He stopped.", "v": true},
      {"t": "3  He looked left.", "v": true},
      {"t": "4  He looked right.", "v": true},
      {"t": "5  He looked left again.", "v": true},
      {"t": "6  He walked across the street.", "v": false},
      {"t": "7  He ran in front of a car.", "v": true},
      {"t": "8  The driver saw Hassan.", "v": true},
      {"t": "9  The car hit him.", "v": true},
    ];

    return Container(
      padding: const EdgeInsets.all(10),
      color: Colors.white,
      child: Column(
        children: steps.map((step) => InkWell(
          onTap: () => _speak(step['t']),
          child: Row(
            children: [
              Expanded(child: Text(step['t'])),
              Checkbox(value: step['v'], onChanged: null, activeColor: Colors.indigo),
            ],
          ),
        )).toList(),
      ),
    );
  }

  // كتابة القصة (2.5) مع التلوين
  Widget _buildStoryWritingSection() {
    const String story = "Yesterday Hassan had an accident. He walked up the street. He stopped. He looked left, then right, then left again. But he ran in front of a car. The driver saw him, but the car hit him.";
    
    return Container(
      padding: const EdgeInsets.all(15),
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Write the story of Hassan's accident.", style: TextStyle(fontStyle: FontStyle.italic)),
          const SizedBox(height: 10),
          GestureDetector(
            onTap: () => _speak(story),
            child: Wrap(
              spacing: 4,
              children: List.generate(story.split(" ").length, (index) {
                bool isCurrent = _currentWordIndex == index && activeText == story;
                return Text(
                  story.split(" ")[index],
                  style: TextStyle(
                    fontSize: 16,
                    color: isCurrent ? Colors.red : Colors.black,
                    fontWeight: isCurrent ? FontWeight.bold : FontWeight.normal,
                    decoration: TextDecoration.underline,
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}