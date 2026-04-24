import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class Vocabulary2What extends StatefulWidget {
  const Vocabulary2What({super.key});

  @override
  State<Vocabulary2What> createState() => _Vocabulary2WhatState();
}

class _Vocabulary2WhatState extends State<Vocabulary2What> {
  final FlutterTts _tts = FlutterTts();

  @override
  void initState() {
    super.initState();
    _tts.setLanguage("en-US");
    _tts.setSpeechRate(0.4);
  }

  void _speak(String text) async {
    await _tts.stop();
    await _tts.speak(text);
  }

  // قائمة المفردات (أكثر من 20 عنصر شاملة الضمائر والجمل)
  final List<Map<String, dynamic>> vocabularyList = [
    // صفات الملكية
    {"word": "My", "translation": "لي / ملكي (صفة)", "example": "This is my book.", "color": Colors.blue},
    {"word": "Your", "translation": "لك / ملكك", "example": "What is your name?", "color": Colors.blue},
    {"word": "His", "translation": "له (للمذكر)", "example": "His car is red.", "color": Colors.blue},
    {"word": "Her", "translation": "لها (للمؤنث)", "example": "Her bag is small.", "color": Colors.blue},
    {"word": "Its", "translation": "له/لها (لغير العاقل)", "example": "The cat drinks its milk.", "color": Colors.blue},
    {"word": "Our", "translation": "لنا (للجمع)", "example": "Our house is big.", "color": Colors.blue},
    {"word": "Their", "translation": "لهم", "example": "Their school is far.", "color": Colors.blue},
    
    // ضمائر الملكية
    {"word": "Mine", "translation": "ملكي (ضمير)", "example": "The phone is mine.", "color": Colors.orange},
    {"word": "Yours", "translation": "ملكك", "example": "Is this pen yours?", "color": Colors.orange},
    {"word": "His ", "translation": "ملكه", "example": "The ball is his.", "color": Colors.orange},
    {"word": "Hers", "translation": "ملكها", "example": "The pink dress is hers.", "color": Colors.orange},
    {"word": "Ours", "translation": "ملكنا", "example": "The victory is ours!", "color": Colors.orange},
    {"word": "Theirs", "translation": "ملكهم", "example": "The decision is theirs.", "color": Colors.orange},

    // كلمات إضافية وجمل شاملة
    {"word": "Owner", "translation": "مالك", "example": "Who is the owner?", "color": Colors.purple},
    {"word": "Belong to", "translation": "ينتمي إلى", "example": "It belongs to me.", "color": Colors.purple},
    {"word": "Whose", "translation": "لمن (للسؤال)", "example": "Whose camera is this?", "color": Colors.red},
    {"word": "Friend", "translation": "صديق", "example": "He is my best friend.", "color": Colors.teal},
    {"word": "Family", "translation": "عائلة", "example": "Our family is happy.", "color": Colors.teal},
    {"word": "Teacher", "translation": "معلم", "example": "Her teacher is kind.", "color": Colors.teal},
    {"word": "City", "translation": "مدينة", "example": "Their city is beautiful.", "color": Colors.teal},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F2F5),
      appBar: AppBar(
        title: const Text("Ownership Vocabulary", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: Colors.indigo,
        centerTitle: true,
        elevation: 10,
      ),
      body: Column(
        children: [
          _buildLegend(),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              itemCount: vocabularyList.length,
              itemBuilder: (context, index) {
                final item = vocabularyList[index];
                return _buildVocabCard(item);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLegend() {
    return Container(
      padding: const EdgeInsets.all(15),
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 5)],
      ),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _LegendItem(color: Colors.blue, text: "Adjectives"),
          _LegendItem(color: Colors.orange, text: "Pronouns"),
          _LegendItem(color: Colors.teal, text: "Nouns"),
        ],
      ),
    );
  }

  Widget _buildVocabCard(Map<String, dynamic> item) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      elevation: 3,
      child: ExpansionTile(
        leading: CircleAvatar(
          backgroundColor: item['color'].withOpacity(0.1),
          child: Icon(Icons.star, color: item['color']),
        ),
        title: Text(
          item['word'],
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: item['color']),
        ),
        subtitle: Text(item['translation']),
        trailing: IconButton(
          icon: const Icon(Icons.volume_up, color: Colors.indigo),
          onPressed: () => _speak("${item['word']}. ${item['example']}"),
        ),
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Divider(),
                const Text("Example Sentence:", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey)),
                const SizedBox(height: 5),
                Text(
                  item['example'],
                  style: const TextStyle(fontSize: 18, fontStyle: FontStyle.italic, color: Colors.black87),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _LegendItem extends StatelessWidget {
  final Color color;
  final String text;
  const _LegendItem({required this.color, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(width: 12, height: 12, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
        const SizedBox(width: 5),
        Text(text, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
      ],
    );
  }
}