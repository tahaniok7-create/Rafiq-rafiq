import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class Vocablary4Family extends StatefulWidget {
  const Vocablary4Family({super.key});

  @override
  State<Vocablary4Family> createState() => _Vocablary4FamilyState();
}

class _Vocablary4FamilyState extends State<Vocablary4Family> {
  final FlutterTts _tts = FlutterTts();

  @override
  void initState() {
    super.initState();
    _tts.setLanguage("en-US");
    _tts.setSpeechRate(0.4);
  }

  @override
  void dispose() {
    _tts.stop();
    super.dispose();
  }

  void _speak(String text) async {
    await _tts.stop();
    await _tts.speak(text);
  }

  // مفردات الدرس بناءً على عائلة فاطمة والصفات المطلوبة
  final List<Map<String, dynamic>> _familyVocab = [
    {"word": "Father", "trans": "أب", "ex": "Fatma's father is tall.", "color": Colors.blue},
    {"word": "Mother", "trans": "أم", "ex": "Fatma's mother is short.", "color": Colors.pink},
    {"word": "Brother", "trans": "أخ", "ex": "Fuad and Hassan are brothers.", "color": Colors.orange},
    {"word": "Sister", "trans": "أخت", "ex": "Amna is Fatma's sister.", "color": Colors.purple},
    {"word": "Family", "trans": "عائلة", "ex": "We are a happy family.", "color": Colors.red},
    {"word": "Big", "trans": "كبير", "ex": "My brothers are big.", "color": Colors.green},
    {"word": "Small", "trans": "صغير", "ex": "My sisters are small.", "color": Colors.teal},
    {"word": "Tall", "trans": "طويل", "ex": "My father is tall.", "color": Colors.cyan},
    {"word": "Short", "trans": "قصير", "ex": "My mother is short.", "color": Colors.blueGrey},
    {"word": "White house", "trans": "بيت أبيض", "ex": "We live in a white house.", "color": Colors.brown},
    {"word": "Sea", "trans": "بحر", "ex": "The house is next to the sea.", "color": Colors.blueAccent},
    {"word": "Happy", "trans": "سعيد", "ex": "We are all very happy.", "color": Colors.amber},
    {"word": "Parents", "trans": "الوالدين", "ex": "I love my parents.", "color": Colors.indigo},
    {"name": "Grandfather", "trans": "جد", "ex": "My grandfather is kind.", "color": Colors.brown},
    {"word": "Grandmother", "trans": "جدة", "ex": "My grandmother is old.", "color": Colors.teal},
    {"word": "Son", "trans": "ابن", "ex": "Hassan is a son.", "color": Colors.deepOrange},
    {"word": "Daughter", "trans": "ابنة", "ex": "Fatma is a daughter.", "color": Colors.pinkAccent},
    {"word": "Uncle", "trans": "عم/خال", "ex": "My uncle is a teacher.", "color": Colors.blue},
    {"word": "Aunt", "trans": "عمة/خالة", "ex": "My aunt is a doctor.", "color": Colors.purpleAccent},
    {"word": "Many", "trans": "كثير/عديد", "ex": "How many brothers have you got?", "color": Colors.deepPurple},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F4F8),
      appBar: AppBar(
        title: const Text("Family Vocabulary", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.indigo,
        centerTitle: true,
        elevation: 0,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: _familyVocab.length,
        itemBuilder: (context, index) => _buildVocabItem(_familyVocab[index]),
      ),
    );
  }

  Widget _buildVocabItem(Map<String, dynamic> item) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: ListTile(
        onTap: () => _speak("${item['word'] ?? item['name']}. ${item['ex']}"),
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: item['color'].withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(Icons.person, color: item['color'], size: 25),
        ),
        title: Text(
          item['word'] ?? item['name'], 
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: item['color'])
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Text(item['trans'], style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.black87)),
            Text(item['ex'], style: const TextStyle(fontSize: 13, color: Colors.grey, fontStyle: FontStyle.italic)),
          ],
        ),
        trailing: const Icon(Icons.volume_up, color: Colors.indigo),
        isThreeLine: true,
      ),
    );
  }
}