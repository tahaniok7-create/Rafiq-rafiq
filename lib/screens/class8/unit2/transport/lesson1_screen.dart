import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class Unit2Lesson1Screen extends StatefulWidget {
  const Unit2Lesson1Screen({super.key});

  @override
  State<Unit2Lesson1Screen> createState() => _Unit2Lesson1ScreenState();
}
class _Unit2Lesson1ScreenState extends State<Unit2Lesson1Screen> {
  final FlutterTts flutterTts = FlutterTts();
  
  int? activeSentenceIndex;
  String activeWord = "";

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  _initTts() async {
    await flutterTts.setLanguage("en-US");
    await flutterTts.setSpeechRate(0.4);

    flutterTts.setProgressHandler((String text, int start, int end, String word) {
      setState(() {
        activeWord = word.replaceAll(RegExp(r'[.,]'), "");
      });
    });

    flutterTts.setCompletionHandler(() {
      setState(() {
        activeSentenceIndex = null;
        activeWord = "";
      });
    });
  }

  // دالة عامة للنطق (كلمات أو جمل)
  Future<void> _speak(String text, {int? index}) async {
    setState(() {
      activeSentenceIndex = index;
    });
    await flutterTts.stop();
    await flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFF),
      body: Column(
        children: [
          _buildEnhancedHeader(),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  _buildCharactersGrid(),
                  const SizedBox(height: 30),
                  const Text(
                    "Read the sentences:",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.blueGrey),
                  ),
                  const SizedBox(height: 15),
                  _buildSentenceList(),
                  const SizedBox(height: 40),
                  _buildGrammarSection(),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEnhancedHeader() {
    return Container(
      padding: const EdgeInsets.only(top: 50, bottom: 20),
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(colors: [Color(0xFF4A90E2), Color(0xFF357ABD)]),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
      ),
      child: const Column(
        children: [
          Text("UNIT 2", style: TextStyle(color: Colors.white70, letterSpacing: 2)),
          Text(
            "How does he come to school?",
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  Widget _buildCharactersGrid() {
    return Wrap(
      spacing: 15,
      runSpacing: 20,
      alignment: WrapAlignment.center,
      children: [
        _buildCharacterItem(Icons.directions_car, "The teacher", Colors.blue),
        _buildCharacterItem(Icons.directions_run, "Saleh", Colors.orange),
        _buildCharacterItem(Icons.person, "Fuad", Colors.green),
        _buildCharacterItem(Icons.directions_bus, "Ahmed", Colors.red),
        _buildCharacterItem(Icons.directions_bike, "Taha", Colors.purple),
      ],
    );
  }

  Widget _buildCharacterItem(IconData icon, String name, Color color) {
    return GestureDetector(
      onTap: () => _speak(name), // نطق الاسم عند الضغط على الدائرة
      child: Column(
        children: [
          Container(
            width: 75, height: 75,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              border: Border.all(color: color, width: 2.5),
              boxShadow: [BoxShadow(color: color.withOpacity(0.2), blurRadius: 10, offset: const Offset(0, 5))],
            ),
            child: Icon(icon, size: 35, color: color),
          ),
          const SizedBox(height: 8),
          Text(name, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13, color: Color(0xFF1E293B))),
        ],
      ),
    );
  }

  Widget _buildSentenceList() {
    List<String> sentences = [
      "The teacher drives to school.",
      "Saleh runs to school.",
      "Fuad comes to school by bus.",
      "Ahmed comes to school by bicycle.",
      "Taha walks to school."
    ];

    return Column(
      children: sentences.asMap().entries.map((entry) {
        int idx = entry.key;
        String text = entry.value;
        bool isCurrent = activeSentenceIndex == idx;

        return GestureDetector(
          onTap: () => _speak(text, index: idx),
          child: Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 18),
            decoration: BoxDecoration(
              color: isCurrent ? Colors.blue.withOpacity(0.05) : Colors.white,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: isCurrent ? Colors.blue.withOpacity(0.3) : Colors.transparent),
              boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 2))],
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 15,
                  backgroundColor: isCurrent ? Colors.blue : Colors.grey[200],
                  child: Icon(Icons.volume_up, size: 16, color: isCurrent ? Colors.white : Colors.grey),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: RichText(
                    text: TextSpan(
                      children: text.split(" ").map((word) {
                        bool highlight = isCurrent && activeWord == word.replaceAll(RegExp(r'[.,]'), "");
                        return TextSpan(
                          text: "$word ",
                          style: TextStyle(
                            fontSize: 18,
                            height: 1.4,
                            color: highlight ? Colors.red : const Color(0xFF1E293B),
                            fontWeight: highlight ? FontWeight.bold : FontWeight.w500,
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildGrammarSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Row(
          children: [
            Icon(Icons.lightbulb_outline, color: Colors.pinkAccent),
            SizedBox(width: 8),
            Text("Grammar Box:", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.pink)),
          ],
        ),
        const SizedBox(height: 12),
        Container(
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.pinkAccent.withOpacity(0.2)),
            boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 10)],
          ),
          child: Table(
            columnWidths: const {
              0: FlexColumnWidth(1), 1: FlexColumnWidth(1), 2: FlexColumnWidth(1.8), 3: FlexColumnWidth(2),
            },
            border: TableBorder.all(color: Colors.pink.withOpacity(0.1), width: 1),
            children: [
              TableRow(
                decoration: BoxDecoration(color: Colors.pink[50]),
                children: [
                  _interactiveCell("How"),
                  _interactiveCell("does"),
                  _interactiveCell("the teacher\nTaha"),
                  _interactiveCell("come to\nschool?"),
                ],
              ),
              TableRow(
                children: [
                  _interactiveCell(""),
                  _interactiveCell("do"),
                  _interactiveCell("you"),
                  _interactiveCell(""),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _interactiveCell(String text) {
    if (text.isEmpty) return const SizedBox.shrink();
    return InkWell(
      onTap: () => _speak(text), // نطق محتوى الخلية عند الضغط
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 8),
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Color(0xFF4A148C)),
        ),
      ),
    );
  }
}