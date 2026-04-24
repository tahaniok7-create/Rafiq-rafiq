import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class PeopleHomework3 extends StatefulWidget {
  const PeopleHomework3({super.key});

  @override
  State<PeopleHomework3> createState() => _PeopleHomework3State();
}

class _PeopleHomework3State extends State<PeopleHomework3> {
  final FlutterTts flutterTts = FlutterTts();
  
  // متغيرات التحكم بالقراءة
  int? currentWordIndex;
  String currentReadingText = "";
  bool isReading = false;

  // المحتوى الكامل للقراءة بالتسلسل
  final String tableContent = "Fatma is short and slim. Ali is quite short and a bit fat. Hassan is tall and slim.";
  final String comparisonText = "Ali and Hassan are two of my friends, but they are very different. Ali is quite short and a bit fat, but Hassan is tall and slim. Ali has got a bad memory and he is lazy. Hassan has got a good memory and he is hard-working.";

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    flutterTts.setLanguage("en-US");
    flutterTts.setSpeechRate(0.5); // سرعة مناسبة للتعلم

    flutterTts.setProgressHandler((text, start, end, word) {
      setState(() {
        currentReadingText = text;
        currentWordIndex = text.substring(0, start).split(RegExp(r'\s+')).length - 1;
        if (text.substring(0, start).trim().isEmpty) currentWordIndex = 0;
      });
    });

    flutterTts.setCompletionHandler(() {
      setState(() {
        isReading = false;
        currentWordIndex = null;
        currentReadingText = "";
      });
    });
  }

  Future<void> _speak(String text) async {
    if (isReading && currentReadingText == text) {
      await flutterTts.stop();
      setState(() {
        isReading = false;
        currentWordIndex = null;
        currentReadingText = "";
      });
    } else {
      await flutterTts.stop();
      setState(() {
        isReading = true;
        currentReadingText = text;
      });
      await flutterTts.speak(text);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: const Text("Workbook - Page 21", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 0.5,
        actions: [
          // زر التحكم المركزي في القراءة (لقراءة كل شيء)
          Padding(
            padding: const EdgeInsets.only(right: 10),
            child: IconButton(
              onPressed: () => _speak("$tableContent $comparisonText"),
              icon: Icon(
                isReading && currentReadingText.contains("Fatma") 
                    ? Icons.stop_circle 
                    : Icons.play_circle_fill,
                color: Colors.deepPurple, size: 32,
              ),
            ),
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionHeader("A", "Read page 7 and write notes."),
            _buildProfessionalBox(
              child: Column(
                children: [
                  _buildTableHeader(),
                  const Divider(thickness: 2),
                  _buildTableRow("Fatma", "short, slim, long black hair, brown eyes", "hard-working, helpful"),
                  _buildTableRow("Ali", "quite short, a bit fat", "rude, bad memory, lazy"),
                  _buildTableRow("Hassan", "tall, slim", "hard-working, good memory"),
                ],
              ),
            ),

            const SizedBox(height: 30),
            _buildSectionHeader("B", "Compare Ali and Hassan."),
            _buildComparisonBox(),
            
            const SizedBox(height: 30),
            const Center(child: Text("21", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.grey))),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String letter, String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Row(
        children: [
          CircleAvatar(
            radius: 14,
            backgroundColor: Colors.deepPurple,
            child: Text(letter, style: const TextStyle(color: Colors.white, fontSize: 12)),
          ),
          const SizedBox(width: 10),
          Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildTableHeader() {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Expanded(flex: 2, child: Text("Name", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.cyan))),
          Expanded(flex: 4, child: Text("Appearance", style: TextStyle(fontWeight: FontWeight.bold))),
          Expanded(flex: 4, child: Text("Character", style: TextStyle(fontWeight: FontWeight.bold))),
        ],
      ),
    );
  }

  Widget _buildTableRow(String name, String appearance, String character) {
    String rowText = "$name. $appearance. $character.";
    bool isThisRowReading = isReading && currentReadingText == rowText;

    return InkWell(
      onTap: () => _speak(rowText),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12.0),
        decoration: BoxDecoration(
          color: isThisRowReading ? Colors.yellow.withOpacity(0.3) : Colors.transparent,
          border: Border(bottom: BorderSide(color: Colors.grey.shade100)),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(flex: 2, child: Text(name, style: const TextStyle(fontWeight: FontWeight.bold))),
            Expanded(flex: 4, child: Text(appearance, style: const TextStyle(color: Colors.blueGrey, fontSize: 13))),
            Expanded(flex: 4, child: Text(character, style: const TextStyle(color: Colors.blueGrey, fontSize: 13))),
          ],
        ),
      ),
    );
  }

  Widget _buildComparisonBox() {
    final List<String> words = comparisonText.split(' ');
    final List<String> verbs = ["is", "are", "has", "got"];
    bool isThisSectionReading = isReading && currentReadingText == comparisonText;

    return _buildProfessionalBox(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("Comparison Result:", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.deepPurple)),
              IconButton(
                onPressed: () => _speak(comparisonText),
                icon: Icon(isThisSectionReading ? Icons.pause_circle_filled : Icons.play_circle_outline, color: Colors.deepPurple),
              )
            ],
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 4,
            runSpacing: 6,
            children: List.generate(words.length, (index) {
              String cleanWord = words[index].replaceAll(RegExp(r'[.,]'), '').toLowerCase();
              bool isVerb = verbs.contains(cleanWord);
              bool isCurrent = isThisSectionReading && currentWordIndex == index;

              return AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                padding: const EdgeInsets.symmetric(horizontal: 2),
                decoration: BoxDecoration(
                  color: isCurrent ? Colors.yellow : Colors.transparent,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  words[index],
                  style: TextStyle(
                    fontSize: 16,
                    color: isVerb ? Colors.red : Colors.black,
                    fontWeight: isVerb || isCurrent ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
              );
            }),
          ),
          const Divider(height: 30),
          const Text(
            "علي وحسن صديقان لي، لكنهما مختلفان تمامًا. علي قصير وسمين قليلاً، لكن حسن طويل ونحيف. علي لديه ذاكرة سيئة وهو كسول. حسن لديه ذاكرة جيدة وهو مجتهد.",
            style: TextStyle(color: Colors.black26, fontSize: 12, fontStyle: FontStyle.italic),
            textAlign: TextAlign.right,
            textDirection: TextDirection.rtl,
          ),
        ],
      ),
    );
  }

  Widget _buildProfessionalBox({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 15, offset: const Offset(0, 5))],
        border: Border.all(color: Colors.grey.shade100),
      ),
      child: child,
    );
  }

  @override
  void dispose() {
    flutterTts.stop();
    super.dispose();
  }
}