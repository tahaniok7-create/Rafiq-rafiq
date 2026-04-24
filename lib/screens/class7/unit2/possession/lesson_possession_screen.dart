import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class LessonPossessionScreen extends StatefulWidget {
  const LessonPossessionScreen({super.key});

  @override
  State<LessonPossessionScreen> createState() => _LessonPossessionScreenState();
}

class _LessonPossessionScreenState extends State<LessonPossessionScreen> with SingleTickerProviderStateMixin {
  final FlutterTts _tts = FlutterTts();
  late TabController _tabController;

  final List<Map<String, String>> lessonData = [
    {"p": "Boy", "h": "a bicycle", "s": "The boy has got a bicycle.", "i": "🚲"},
    {"p": "Girl", "h": "a radio", "s": "The girl has got a radio.", "i": "📻"},
    {"p": "Children", "h": "a boat", "s": "They have got a boat.", "i": "🚤"},
    {"p": "Man", "h": "a camera", "s": "The man has got a camera.", "i": "📷"},
    {"p": "Woman", "h": "a cake", "s": "The woman has got a cake.", "i": "🍰"},
    {"p": "Players", "h": "a table", "s": "They have got a table.", "i": "🏓"},
  ];

  final List<Map<String, String>> grammarSteps = [
    {"pr": "I", "pos": "I have got a ball.", "neg": "I haven't got a ball.", "q": "Have you got a ball?", "a": "Yes, I have."},
    {"pr": "He", "pos": "He has got a car.", "neg": "He hasn't got a car.", "q": "Has he got a car?", "a": "No, he hasn't."},
    {"pr": "She", "pos": "She has got a doll.", "neg": "She hasn't got a doll.", "q": "Has she got a doll?", "a": "Yes, she has."},
    {"pr": "It", "pos": "It has got a tail.", "neg": "It hasn't got a tail.", "q": "Has it got a tail?", "a": "Yes, it has."},
    {"pr": "We", "pos": "We have got books.", "neg": "We haven't got books.", "q": "Have you got books?", "a": "Yes, we have."},
    {"pr": "You", "pos": "You have got a pen.", "neg": "You haven't got a pen.", "q": "Have I got a pen?", "a": "No, you haven't."},
    {"pr": "They", "pos": "They have got a dog.", "neg": "They haven't got a dog.", "q": "Have they got a dog?", "a": "No, they haven't."},
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _initTts();
  }

  void _initTts() async {
    await _tts.setLanguage("en-US");
    await _tts.setSpeechRate(0.4);
  }

  void _speak(String text) async {
    await _tts.stop();
    await _tts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text("Unit 2: Lesson 4", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        bottom: TabBar(
          controller: _tabController,
          labelColor: Colors.orange,
          unselectedLabelColor: Colors.grey,
          indicatorColor: Colors.orange,
          tabs: const [
            Tab(text: "Grammar Study", icon: Icon(Icons.menu_book)),
            Tab(text: "Look & Say", icon: Icon(Icons.remove_red_eye)),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildDetailedGrammar(), 
          _buildLargeExamples(),   
        ],
      ),
    );
  }

  // --- نافذة القواعد: القاعدة الذهبية + الأمثلة ---
  Widget _buildDetailedGrammar() {
    return ListView(
      padding: const EdgeInsets.all(12),
      children: [
        // ✅ إعادة القاعدة كما كانت في الكود السابق
        _buildGrammarHeader(),
        const Padding(
          padding: EdgeInsets.symmetric(vertical: 10, horizontal: 5),
          child: Text("Detailed Examples (أمثلة تفصيلية):", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        ),
        // قائمة الأمثلة السبعة
        ...grammarSteps.map((g) => Card(
          margin: const EdgeInsets.only(bottom: 12),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          elevation: 2,
          child: ExpansionTile(
            leading: CircleAvatar(backgroundColor: Colors.orange[400], child: Text(g['pr']!, style: const TextStyle(color: Colors.white))),
            title: Text("Using: ${g['pr']}", style: const TextStyle(fontWeight: FontWeight.bold)),
            children: [
              _grammarLine("Positive:", g['pos']!, Colors.green, Icons.check_circle),
              _grammarLine("Negative:", g['neg']!, Colors.red, Icons.cancel),
              _grammarLine("Question:", g['q']!, Colors.blue, Icons.help),
              _grammarLine("Answer:", g['a']!, Colors.orange, Icons.question_answer),
            ],
          ),
        )),
      ],
    );
  }

  Widget _buildGrammarHeader() {
    return GestureDetector(
      onTap: () => _speak("I and They have got. He and She has got."),
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.orange.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: Colors.orange.withValues(alpha: 0.1)),
        ),
        child: Column(
          children: [
            const Text("The Golden Rule (القاعدة الذهبية)", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.orange)),
            const Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _rulePart("I / We / You / They", "have got", Colors.blue),
                _rulePart("He / She / It", "has got", Colors.red),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _rulePart(String p, String v, Color c) {
    return Column(
      children: [
        Text(p, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500)),
        Text(v, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: c)),
      ],
    );
  }

  Widget _grammarLine(String type, String text, Color color, IconData icon) {
    return ListTile(
      onTap: () => _speak("$type $text"),
      dense: true,
      leading: Icon(icon, color: color, size: 20),
      title: Text(type, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 11)),
      subtitle: Text(text, style: const TextStyle(fontSize: 14, color: Colors.black87)),
      trailing: const Icon(Icons.volume_up, size: 16, color: Colors.grey),
    );
  }

  // --- نافذة الأمثلة: 2 في كل صف + أيقونات كبيرة + ميكروفون ---
  Widget _buildLargeExamples() {
    return GridView.builder(
      padding: const EdgeInsets.all(15),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2, // 2 مربعات في الصف
        childAspectRatio: 0.9, 
        crossAxisSpacing: 15,
        mainAxisSpacing: 15,
      ),
      itemCount: lessonData.length,
      itemBuilder: (context, index) {
        final item = lessonData[index];
        return InkWell(
          onTap: () => _speak(item['s']!),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [BoxShadow(color: Colors.grey.withValues(alpha: 0.1), blurRadius: 10, spreadRadius: 2)],
              border: Border.all(color: Colors.orange.withValues(alpha: 0.1)),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(item['i']!, style: const TextStyle(fontSize: 50)), // أيقونة كبيرة وواضحة
                const SizedBox(height: 10),
                Text(item['p']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                Text(item['h']!, style: const TextStyle(color: Colors.blueAccent, fontSize: 14)),
                const SizedBox(height: 10),
                const Icon(Icons.mic, color: Colors.orange, size: 24), // ميكروفون واضح أسفل كل عنصر
              ],
            ),
          ),
        );
      },
    );
  }
}