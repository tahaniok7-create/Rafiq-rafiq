import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class TomVocabulary7 extends StatefulWidget {
  const TomVocabulary7({super.key});

  @override
  State<TomVocabulary7> createState() => _TomVocabulary7State();
}

class _TomVocabulary7State extends State<TomVocabulary7> {
  final FlutterTts _flutterTts = FlutterTts();
  
  // إعدادات النطق
  double _speechRate = 0.5;
  String? _activeWord; 

  // قائمة المفردات (20 مفردة شاملة للدرس)
  final List<Map<String, String>> vocabularyList = [
    {"word": "Bicycle", "type": "Noun", "emoji": "🚲", "meaning": "دراجة هوائية"},
    {"word": "Window", "type": "Noun", "emoji": "🪟", "meaning": "نافذة"},
    {"word": "Shop", "type": "Noun", "emoji": "🛒", "meaning": "متجر"},
    {"word": "Thirsty", "type": "Adjective", "emoji": "🥵", "meaning": "عطشان"},
    {"word": "Orange Juice", "type": "Noun", "emoji": "🍹", "meaning": "عصير برتقال"},
    {"word": "Next to", "type": "Preposition", "emoji": "➡️", "meaning": "بجانب"},
    {"word": "Found", "type": "Verb (Past)", "emoji": "🔍", "meaning": "وجد"},
    {"word": "Inside", "type": "Preposition", "emoji": "📦", "meaning": "بالداخل"},
    {"word": "7-up", "type": "Noun", "emoji": "🥤", "meaning": "سفن أب"},
    {"word": "Threw", "type": "Verb (Past)", "emoji": "☄️", "meaning": "رمى"},
    // المفردات الـ 10 الجديدة:
    {"word": "Story", "type": "Noun", "emoji": "📖", "meaning": "قصة"},
    {"word": "Yesterday", "type": "Adverb", "emoji": "📅", "meaning": "أمس"},
    {"word": "House", "type": "Noun", "emoji": "🏠", "meaning": "منزل"},
    {"word": "Wall", "type": "Noun", "emoji": "🧱", "meaning": "جدار"},
    {"word": "Hungry", "type": "Adjective", "emoji": "😋", "meaning": "جائع"},
    {"word": "Looked for", "type": "Verb (Past)", "emoji": "👀", "meaning": "بحث عن"},
    {"word": "Garden", "type": "Noun", "emoji": "🏡", "meaning": "حديقة"},
    {"word": "Apple", "type": "Noun", "emoji": "🍎", "meaning": "تفاحة"},
    {"word": "Water", "type": "Noun", "emoji": "💧", "meaning": "ماء"},
    {"word": "Happy", "type": "Adjective", "emoji": "😊", "meaning": "سعيد"},
  ];

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(_speechRate);
    _flutterTts.setCompletionHandler(() {
      setState(() => _activeWord = null);
    });
  }

  Future<void> _speak(String text) async {
    setState(() => _activeWord = text);
    await _flutterTts.stop();
    await _flutterTts.setSpeechRate(_speechRate);
    await _flutterTts.speak(text);
  }

  @override
  void dispose() {
    _flutterTts.stop(); // التوقف فور الخروج
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F2F5),
      appBar: AppBar(
        title: const Text("Unit 8 Vocabulary (Full)"),
        centerTitle: true,
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Column(
        children: [
          // لوحة التحكم في السرعة
          _buildControlHeader(),
          
          Expanded(
            child: ListView.builder(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              itemCount: vocabularyList.length,
              itemBuilder: (context, index) {
                final item = vocabularyList[index];
                final bool isSpeaking = _activeWord == item['word'];

                return _buildModernVocabCard(item, isSpeaking);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildControlHeader() {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.indigo.shade50,
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(25),
          bottomRight: Radius.circular(25),
        ),
      ),
      child: Row(
        children: [
          const Icon(Icons.speed, color: Colors.indigo),
          const SizedBox(width: 10),
          const Text("Speed", style: TextStyle(fontWeight: FontWeight.bold)),
          Expanded(
            child: Slider(
              value: _speechRate,
              min: 0.1,
              max: 0.9,
              divisions: 8,
              activeColor: Colors.indigo,
              onChanged: (val) {
                setState(() => _speechRate = val);
              },
            ),
          ),
          Text("${(_speechRate * 100).toInt()}%"),
        ],
      ),
    );
  }

  Widget _buildModernVocabCard(Map<String, String> item, bool isSpeaking) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: isSpeaking ? Colors.indigo.shade50 : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isSpeaking ? Colors.indigo : Colors.transparent,
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        leading: CircleAvatar(
          radius: 28,
          backgroundColor: Colors.indigo.shade50,
          child: Text(item['emoji']!, style: const TextStyle(fontSize: 28)),
        ),
        title: Text(
          item['word']!,
          style: TextStyle(
            fontSize: 21,
            fontWeight: FontWeight.bold,
            color: isSpeaking ? Colors.indigo : Colors.black87,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(item['type']!, style: TextStyle(color: Colors.indigo.shade300, fontSize: 13)),
            Text(item['meaning']!, style: const TextStyle(fontSize: 17, color: Colors.blueGrey)),
          ],
        ),
        trailing: Container(
          decoration: BoxDecoration(
            color: isSpeaking ? Colors.orange : Colors.indigo,
            shape: BoxShape.circle,
          ),
          child: IconButton(
            icon: Icon(isSpeaking ? Icons.stop : Icons.volume_up, color: Colors.white),
            onPressed: () => isSpeaking ? _flutterTts.stop() : _speak(item['word']!),
          ),
        ),
      ),
    );
  }
}