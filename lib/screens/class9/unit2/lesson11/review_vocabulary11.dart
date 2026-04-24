import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class ReviewVocabulary11 extends StatefulWidget {
  const ReviewVocabulary11({super.key});

  @override
  State<ReviewVocabulary11> createState() => _GrammarLessonPageState();
}

class _GrammarLessonPageState extends State<ReviewVocabulary11> {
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
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: const Text("Grammar: Present Continuous", 
            style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 18)),
        backgroundColor: Colors.white,
        elevation: 0.5,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeaderCard(),
            const SizedBox(height: 20),
            _buildSectionTitle("1. How to form (التكوين)"),
            _buildFormulaCard(),
            const SizedBox(height: 20),
            _buildSectionTitle("2. Examples (أمثلة)"),
            _buildExampleItem("I am reading a book.", "أنا أقرأ كتاباً (الآن)"),
            _buildExampleItem("The lion is eating a meat.", "الأسد يأكل اللحم"),
            _buildExampleItem("They are playing football.", "هم يلعبون كرة القدم"),
            const SizedBox(height: 20),
            _buildSectionTitle("3. Negative & Question (النفي والسؤال)"),
            _buildGrammarRuleCard(
              title: "Negative (النفي)",
              rule: "Subject + am/is/are + NOT + Verb-ing",
              example: "He is not sleeping.",
            ),
            const SizedBox(height: 12),
            _buildGrammarRuleCard(
              title: "Question (السؤال)",
              rule: "Am/Is/Are + Subject + Verb-ing?",
              example: "Are you listening?",
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Colors.blueAccent, Colors.lightBlue]),
        borderRadius: BorderRadius.circular(15),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Present Continuous", style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
          SizedBox(height: 8),
          Text("نستخدم هذا الزمن للتحدث عن أحداث تقع الآن في هذه اللحظة.", 
            style: TextStyle(color: Colors.white70, fontSize: 14)),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12, left: 4),
      child: Text(title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: Color(0xFF2D3142))),
    );
  }

  Widget _buildFormulaCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
      ),
      child: const Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _FormulaPart(text: "Subject", color: Colors.blueGrey),
              Icon(Icons.add, size: 16),
              _FormulaPart(text: "am/is/are", color: Colors.blueAccent),
              Icon(Icons.add, size: 16),
              _FormulaPart(text: "Verb + ing", color: Colors.green),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildExampleItem(String eng, String arb) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        onTap: () => _speak(eng),
        leading: const CircleAvatar(backgroundColor: Colors.blueAccent, child: Icon(Icons.volume_up, color: Colors.white, size: 20)),
        title: Text(eng, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(arb),
        trailing: const Icon(Icons.play_arrow_outlined, color: Colors.grey),
      ),
    );
  }

  Widget _buildGrammarRuleCard({required String title, required String rule, required String example}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.blueAccent.withOpacity(0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.blueAccent)),
          const SizedBox(height: 8),
          Text(rule, style: const TextStyle(fontSize: 13, color: Colors.black87, fontFamily: 'monospace')),
          const Divider(),
          Text("Example: $example", style: const TextStyle(fontStyle: FontStyle.italic, color: Colors.blueGrey)),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _flutterTts.stop();
    super.dispose();
  }
}

class _FormulaPart extends StatelessWidget {
  final String text;
  final Color color;
  const _FormulaPart({required this.text, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
      child: Text(text, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 13)),
    );
  }
}