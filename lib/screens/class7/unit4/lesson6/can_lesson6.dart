import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class CanLesson6 extends StatefulWidget {
  const CanLesson6({super.key});

  @override
  State<CanLesson6> createState() => _CanLesson6State();
}

class _CanLesson6State extends State<CanLesson6> {
  final FlutterTts _flutterTts = FlutterTts();
  String? _spokenText;
  int _start = 0, _end = 0;

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.4);
    _flutterTts.setProgressHandler((text, start, end, word) {
      if (mounted) {
        setState(() {
          _spokenText = text;
          _start = start;
          _end = end;
        });
      }
    });
    _flutterTts.setCompletionHandler(() {
      if (mounted) {
        setState(() {
          _start = 0;
          _end = 0;
        });
      }
    });
  }

  Future<void> _speak(String text) async => await _flutterTts.speak(text);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: const Text("Unit 4 - Lesson 6 (Page 25)", 
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
        backgroundColor: Colors.blueAccent,
        elevation: 0,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildMainTitle("Can I have a glass of water, please?"),
            const SizedBox(height: 25),
            
            const Text("1. Listen and point:", 
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blueGrey)),
            const SizedBox(height: 15),
            
            // شبكة العناصر (3 مربعات في الصف)
            _buildItemsGrid(),
            
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 25),
              child: Divider(thickness: 1.5, color: Colors.black12),
            ),
            
            const Text("2. Listen and say:", 
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blueGrey)),
            const SizedBox(height: 15),
            
            // قسم المحادثات
            _buildConversationSection(),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  // --- المكونات المساعدة ---

  Widget _buildMainTitle(String title) {
    return GestureDetector(
      onTap: () => _speak(title),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.blue.shade50,
          borderRadius: BorderRadius.circular(12),
          border: const Border(left: BorderSide(color: Colors.blueAccent, width: 6)),
          boxShadow: [BoxShadow(color: Colors.blue.withOpacity(0.1), blurRadius: 10)],
        ),
        child: _highlightText(title, size: 19, color: Colors.blue.shade900),
      ),
    );
  }

  Widget _buildItemsGrid() {
    final List<Map<String, String>> items = [
      {"id": "1", "img": "🥛", "text": "a glass of water"},
      {"id": "2", "img": "☕", "text": "a cup of coffee"},
      {"id": "3", "img": "🥤", "text": "a bottle of Pepsi"},
      {"id": "4", "img": "🥫", "text": "a can of 7-up"},
      {"id": "5", "img": "🫙", "text": "a jar of coffee"},
      {"id": "6", "img": "🧃", "text": "a carton of milk"},
      {"id": "7", "img": "📦", "text": "a packet of tea"},
      {"id": "8", "img": "🛍️", "text": "a bag of rice"},
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3, // تم التعديل إلى 3 مربعات
        childAspectRatio: 1.5, 
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        return InkWell(
          onTap: () => _speak(item["text"]!),
          borderRadius: BorderRadius.circular(12),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.blue.shade50),
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 5)],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 11,
                  backgroundColor: Colors.blue.shade100,
                  child: Text(item["id"]!, 
                      style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.blue)),
                ),
                const SizedBox(height: 6),
                Text(item["img"]!, style: const TextStyle(fontSize: 32)),
                const SizedBox(height: 6),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: _highlightText(item["text"]!, size: 11, center: true),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildConversationSection() {
    return Column(
      children: [
        _conversationCard(
          "👨", "I'm thirsty. Can I have a glass of milk, please?",
          "🧕", "Yes. Here you are.",
          Colors.green.shade50
        ),
        const SizedBox(height: 15),
        _conversationCard(
          "👦", "Can I have a bag of rice, please?",
          "👨‍💼", "Here you are. Anything else?",
          Colors.orange.shade50
        ),
      ],
    );
  }

  Widget _conversationCard(String char1, String talk1, String char2, String talk2, Color color) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: color, 
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.black.withOpacity(0.05)),
      ),
      child: Column(
        children: [
          _dialogRow(char1, talk1, true),
          const SizedBox(height: 12),
          _dialogRow(char2, talk2, false),
        ],
      ),
    );
  }

  Widget _dialogRow(String emoji, String text, bool isLeft) {
    return GestureDetector(
      onTap: () => _speak(text),
      child: Row(
        mainAxisAlignment: isLeft ? MainAxisAlignment.start : MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (isLeft) Text(emoji, style: const TextStyle(fontSize: 32)),
          Flexible(
            child: Container(
              padding: const EdgeInsets.all(12),
              margin: const EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 2)],
              ),
              child: _highlightText(text, size: 14),
            ),
          ),
          if (!isLeft) Text(emoji, style: const TextStyle(fontSize: 32)),
        ],
      ),
    );
  }

  Widget _highlightText(String text, {double size = 16, Color color = Colors.black, bool center = false}) {
    if (_spokenText == text && _end > 0) {
      return RichText(
        textAlign: center ? TextAlign.center : TextAlign.start,
        text: TextSpan(
          style: TextStyle(fontSize: size, color: color, fontWeight: FontWeight.bold, fontFamily: 'Arial'),
          children: [
            TextSpan(text: text.substring(0, _start)),
            TextSpan(text: text.substring(_start, _end), 
                style: const TextStyle(backgroundColor: Colors.yellow, color: Colors.black)),
            TextSpan(text: text.substring(_end)),
          ],
        ),
      );
    }
    return Text(
      text, 
      textAlign: center ? TextAlign.center : TextAlign.start, 
      style: TextStyle(fontSize: size, color: color, fontWeight: FontWeight.bold)
    );
  }

  @override
  void dispose() {
    _flutterTts.stop();
    super.dispose();
  }
}