import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class LessonColorsScreen extends StatefulWidget {
  const LessonColorsScreen({super.key});

  @override
  State<LessonColorsScreen> createState() => _LessonColorsScreenState();
}

class _LessonColorsScreenState extends State<LessonColorsScreen> {
  final FlutterTts flutterTts = FlutterTts();

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    flutterTts.setLanguage("en-US");
    flutterTts.setSpeechRate(0.4);
  }

  Future<void> _speak(String text) async {
    await flutterTts.stop();
    await flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF9F6), // لون ورق الكتاب
      appBar: AppBar(
        title: GestureDetector(
          onTap: () => _speak("Is this white?"),
          child: const Text("Is this white?", 
            style: TextStyle(fontWeight: FontWeight.bold)),
        ),
        backgroundColor: Colors.pinkAccent,
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Column(
            children: [
              // 1. العنوان الأول
              _buildClickableHeader("1. Listen and point."),
              
              // شبكة الألوان (3 في سطر و 4 في سطر)
              _buildColorGrid(),

              const SizedBox(height: 15),

              // 2. العنوان الثاني
              _buildClickableHeader("2. Listen and repeat."),

              // قسم المحادثة
              _buildConversationSection(),

              const SizedBox(height: 15),

              // 3. العنوان الثالث
              _buildClickableHeader("3. Mix and say."),
              
              // قسم الألوان المركبة
              _buildMixedSection(),
            ],
          ),
        ),
      ),
    );
  }

  // أداة لإنشاء العناوين القابلة للقراءة
  Widget _buildClickableHeader(String title) {
    return InkWell(
      onTap: () => _speak(title.replaceAll(RegExp(r'[0-9.]'), '')),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        child: Text(title, 
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.blueAccent)),
      ),
    );
  }

  Widget _buildColorGrid() {
    List<Map<String, dynamic>> colors = [
      {"n": "Red", "c": Colors.red}, {"n": "Blue", "c": Colors.blue}, {"n": "Yellow", "c": Colors.yellow},
      {"n": "Green", "c": Colors.green}, {"n": "Brown", "c": Colors.brown}, {"n": "Black", "c": Colors.black}, {"n": "White", "c": Colors.white},
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: colors.sublist(0, 3).map((item) => _buildCircle(item)).toList(),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: colors.sublist(3, 7).map((item) => _buildCircle(item)).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildCircle(Map<String, dynamic> item) {
    return GestureDetector(
      onTap: () => _speak(item['n']),
      child: Column(
        children: [
          Container(
            width: 65, height: 65,
            decoration: BoxDecoration(
              color: item['c'],
              shape: BoxShape.circle,
              border: Border.all(color: Colors.grey.shade300, width: 2),
              boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 3)],
            ),
          ),
          Text(item['n'], style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildConversationSection() {
    final chats = [
      {"q": "Is this white?", "a": "No, it's red."},
      {"q": "Is this black?", "a": "No, it's blue."},
      {"q": "Is this brown?", "a": "No, it's yellow."},
    ];

    return Column(
      children: chats.map((chat) => Card(
        margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 4),
        child: ListTile(
          onTap: () => _speak("${chat['q']} ${chat['a']}"),
          leading: const Icon(Icons.record_voice_over, color: Colors.pinkAccent),
          title: Text(chat['q']!, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.blue)),
          subtitle: Text(chat['a']!, style: const TextStyle(color: Colors.redAccent, fontSize: 16)),
        ),
      )).toList(),
    );
  }

  Widget _buildMixedSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _mixedBtn(Colors.black, Colors.white, "Black and White"),
          _mixedBtn(Colors.red, Colors.blue, "Red and Blue"),
        ],
      ),
    );
  }

  Widget _mixedBtn(Color c1, Color c2, String label) {
    return InkWell(
      onTap: () => _speak(label),
      child: Column(
        children: [
          Row(
            children: [
              Container(width: 35, height: 35, decoration: BoxDecoration(color: c1, borderRadius: const BorderRadius.only(topLeft: Radius.circular(8), bottomLeft: Radius.circular(8)))),
              Container(width: 35, height: 35, decoration: BoxDecoration(color: c2, borderRadius: const BorderRadius.only(topRight: Radius.circular(8), bottomRight: Radius.circular(8)))),
            ],
          ),
          const SizedBox(height: 5),
          Text(label, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
        ],
      ),
    );
  }
}