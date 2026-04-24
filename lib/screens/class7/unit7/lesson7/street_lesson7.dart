import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class StreetLesson7 extends StatefulWidget {
  const StreetLesson7({super.key});

  @override
  State<StreetLesson7> createState() => _StreetLesson7State();
}

class _StreetLesson7State extends State<StreetLesson7> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final FlutterTts _flutterTts = FlutterTts();
  
  String? _currentlySpeakingId;
  int? _start, _end;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _initTts();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.4);
    _flutterTts.setProgressHandler((text, start, end, word) {
      setState(() {
        _start = start;
        _end = end;
      });
    });
    _flutterTts.setCompletionHandler(() {
      setState(() {
        _currentlySpeakingId = null;
        _start = null;
        _end = null;
      });
    });
  }

  Future<void> _speak(String id, String text) async {
    if (_currentlySpeakingId == id) {
      await _flutterTts.stop();
      setState(() => _currentlySpeakingId = null);
    } else {
      await _flutterTts.stop();
      setState(() => _currentlySpeakingId = id);
      await _flutterTts.speak(text);
    }
  }

  @override
  void dispose() {
    _flutterTts.stop(); 
    _tabController.dispose();
    super.dispose();
  }

  Widget _buildHighlightedText(String id, String text, {bool isBold = false}) {
    bool isSpeaking = _currentlySpeakingId == id;
    TextStyle baseStyle = TextStyle(
      fontSize: 18, 
      height: 1.5, 
      color: Colors.black87,
      fontWeight: isBold ? FontWeight.bold : FontWeight.normal
    );

    if (!isSpeaking || _start == null || _end == null) {
      return Text(text, style: baseStyle);
    }

    return RichText(
      text: TextSpan(
        style: baseStyle,
        children: [
          TextSpan(text: text.substring(0, _start)),
          TextSpan(
            text: text.substring(_start!, _end!),
            style: const TextStyle(color: Colors.red, backgroundColor: Colors.yellowAccent, fontWeight: FontWeight.bold),
          ),
          TextSpan(text: text.substring(_end!)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Unit 7 - In the Street"),
        backgroundColor: const Color.fromARGB(255, 96, 110, 188),
        foregroundColor: Colors.white,
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.white,
          tabs: const [
            Tab(icon: Icon(Icons.location_city), text: "The Street"),
            Tab(icon: Icon(Icons.shopping_cart), text: "Shopping"),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildStreetSection(),
          _buildShoppingSection(),
        ],
      ),
    );
  }

  Widget _buildStreetSection() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          _buildLessonImage("🏘️ 📮 🚶‍♂️", "STREET SCENE"), 
          const SizedBox(height: 20),
          _buildClickableCard("s1", "There is a boy in front of the Post Office. He is posting a letter. He is wearing a white shirt and blue trousers."),
          _buildClickableCard("s2", "There are two women on the first floor. They are talking."),
          const SizedBox(height: 10),
          const Text("Page 50", style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildShoppingSection() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          _buildLessonImage("🛒 🍊 📚", "SHOPPING TIME"),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 10)],
            ),
            child: Column(
              children: [
                _buildDialogueLine("d1", "Tim", "Hello. Do you speak English?"),
                _buildDialogueLine("d2", "Saleh", "Yes."),
                _buildDialogueLine("d3", "Tim", "Oh, good. Where can I buy orange juice?"),
                _buildDialogueLine("d4", "Saleh", "At the supermarket."),
                _buildDialogueLine("d5", "Tim", "Where's the supermarket?"),
                _buildDialogueLine("d6", "Saleh", "It's over there, next to the bookshop."),
                _buildDialogueLine("d7", "Tim", "Thanks. Oh, my name's Tim."),
                _buildDialogueLine("d8", "Saleh", "Hello, Tim. I'm Saleh."),
              ],
            ),
          ),
          const SizedBox(height: 10),
          const Text("Page 51", style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildClickableCard(String id, String text) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.only(bottom: 15),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: () => _speak(id, text),
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: _buildHighlightedText(id, text),
        ),
      ),
    );
  }

  Widget _buildDialogueLine(String id, String speaker, String text) {
    return InkWell(
      onTap: () => _speak(id, text),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("$speaker: ", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.indigo)),
            Expanded(child: _buildHighlightedText(id, text)),
          ],
        ),
      ),
    );
  }

  Widget _buildLessonImage(String emojis, String label) {
    return Container(
      height: 200,
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.indigo.shade50, Colors.white],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.indigo.withOpacity(0.1), width: 2),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(emojis, style: const TextStyle(fontSize: 60)),
          const SizedBox(height: 10),
          Text(
            label,
            style: TextStyle(
              color: Colors.indigo.shade300,
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
            ),
          ),
        ],
      ),
    );
  }
}