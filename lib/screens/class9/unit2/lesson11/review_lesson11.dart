import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class ReviewLesson11 extends StatefulWidget {
  const ReviewLesson11({super.key});

  @override
  State<ReviewLesson11> createState() => _ReviewLesson11State();
}

class _ReviewLesson11State extends State<ReviewLesson11> {
  final FlutterTts _flutterTts = FlutterTts();

  @override
  void initState() {
    super.initState();
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.4);
  }

  Future<void> _speak(String text) async {
    await _flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Language review I", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Section 1: Present Continuous
            _buildLookHeader("Talking about things arranged for a future time - present continuous tense"),
            const SizedBox(height: 10),
            _buildPresentContinuousTable(),
            const SizedBox(height: 15),
            _buildSpeechBubble("Nothing. Perhaps I'll stay in bed."),
            const SizedBox(height: 20),
            _buildQuestionHeader("1", "Ask and answer these questions."),
            _buildClickableText("What are you doing this evening? ... tomorrow evening? ... on Friday?"),
            
            const Divider(height: 40),

            // Section 2: Going to
            _buildLookHeader("Talking about plans - 'going to' + infinitive"),
            const SizedBox(height: 10),
            _buildGoingToTable(),
            const SizedBox(height: 20),
            _buildQuestionHeader("2", "Ask and answer these questions."),
            _buildQuestionItem("1", "Are you going to be a teacher?"),
            _buildQuestionItem("2", "Which town are you going to work in?"),
            _buildQuestionItem("3", "Where are you going to live?"),

            const Divider(height: 40),

            // Section 3: Obligation
            _buildLookHeader("Talking about obligation - 'have got to' and 'have to'"),
            const SizedBox(height: 10),
            _buildObligationNote(),
            const SizedBox(height: 20),
            _buildQuestionHeader("3", "Ask some pupils this question."),
            _buildObligationTable(),
          ],
        ),
      ),
    );
  }

  Widget _buildLookHeader(String text) {
    return GestureDetector(
      onTap: () => _speak("Look! $text"),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.network(
            'https://img.icons8.com/color/48/star.png', 
            width: 40,
            height: 40,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 16, fontStyle: FontStyle.italic, fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPresentContinuousTable() {
    return Table(
      border: TableBorder.all(color: Colors.black),
      columnWidths: const {0: FlexColumnWidth(1.2), 1: FlexColumnWidth(1)},
      defaultVerticalAlignment: TableCellVerticalAlignment.middle, // توسيط عمودي للخلايا
      children: [
        TableRow(
          children: [
            _tableCell("What", isHeader: true),
            _tableCell("are you\nis Tom\nAmna", isHeader: true),
            _tableCell("doing", isHeader: true),
            _tableCell("on Friday?\ntonight?\ntomorrow?", isHeader: true),
            _tableCell("I am visiting my cousins.\nHe is helping his mother.\nShe is doing her homework.", isHeader: false),
          ],
        ),
      ],
    );
  }

  Widget _buildGoingToTable() {
    return Table(
      border: TableBorder.all(color: Colors.black),
      defaultVerticalAlignment: TableCellVerticalAlignment.middle,
      children: [
        TableRow(
          children: [
            _tableCell("What", isHeader: true),
            _tableCell("are\nis", isHeader: true),
            _tableCell("you/we/they\nhe/ she", isHeader: true),
            _tableCell("going to be?", isHeader: true),
            _tableCell("I am going to be a teacher.\nHe/She is going to be a teacher.\nWe/They are going to be teachers.", isHeader: false),
          ],
        ),
      ],
    );
  }

  Widget _buildObligationNote() {
    String note = "Differences: have got to is less formal than have to\nYou need do, does or did to make questions and negatives with have to.";
    return GestureDetector(
      onTap: () => _speak(note),
      child: Container(
        padding: const EdgeInsets.all(8),
        child: Text(note, style: const TextStyle(fontSize: 15, height: 1.5)),
      ),
    );
  }

  Widget _buildObligationTable() {
    return Table(
      border: TableBorder.all(color: Colors.black),
      defaultVerticalAlignment: TableCellVerticalAlignment.middle,
      children: [
        TableRow(
          children: [
            _tableCell("What", isHeader: false),
            _tableCell("have you got\ndo you have", isHeader: false),
            _tableCell("to do after school today?", isHeader: false),
          ],
        ),
      ],
    );
  }

  Widget _tableCell(String text, {bool isHeader = false}) {
    return GestureDetector(
      onTap: () => _speak(text),
      child: Container(
        alignment: Alignment.center, // توسيط النص داخل الحاوية
        padding: const EdgeInsets.all(4),
        color: isHeader ? const Color(0xFFFFF9C4) : Colors.white,
        child: Text(
          text,
          textAlign: TextAlign.center, // توسيط النص أفقياً
          style: TextStyle(
            fontSize: 14,
            fontWeight: isHeader ? FontWeight.bold : FontWeight.normal,
            height: 1.2,
          ),
        ),
      ),
    );
  }

  Widget _buildSpeechBubble(String text) {
    return Align(
      alignment: Alignment.centerRight,
      child: GestureDetector(
        onTap: () => _speak(text),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.black),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(text, style: const TextStyle(fontSize: 15)),
        ),
      ),
    );
  }

  Widget _buildQuestionHeader(String num, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Text("$num  ", style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          Text(text, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildQuestionItem(String num, String text) {
    return Padding(
      padding: const EdgeInsets.only(left: 20, bottom: 8),
      child: GestureDetector(
        onTap: () => _speak(text),
        child: Row(
          children: [
            Text("$num ", style: const TextStyle(fontSize: 16)),
            Text(text, style: const TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }

  Widget _buildClickableText(String text) {
    return Padding(
      padding: const EdgeInsets.only(left: 20),
      child: GestureDetector(
        onTap: () => _speak(text),
        child: Text(text, style: const TextStyle(fontSize: 15)),
      ),
    );
  }

  @override
  void dispose() {
    _flutterTts.stop();
    super.dispose();
  }
}