import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class BillVocabularyPage extends StatefulWidget {
  const BillVocabularyPage({super.key});

  @override
  State<BillVocabularyPage> createState() => _BillVocabularyPageState();
}

class _BillVocabularyPageState extends State<BillVocabularyPage> {
  final FlutterTts _flutterTts = FlutterTts();

  // قائمة الـ 20 مفردة مقسمة بتنسيق احترافي
  final List<Map<String, dynamic>> vocabularyList = [
    // --- Actions (الأفعال) ---
    {"word": "Talking", "translation": "يتحدث", "example": "She is talking on the phone.", "category": "Actions", "color": Colors.orange},
    {"word": "Shopping", "translation": "يتسوق", "example": "They are shopping at the market.", "category": "Actions", "color": Colors.orange},
    {"word": "Riding", "translation": "يركب", "example": "He is riding a bicycle.", "category": "Actions", "color": Colors.orange},
    {"word": "Cooking", "translation": "يطبخ", "example": "They are cooking dinner.", "category": "Actions", "color": Colors.orange},
    {"word": "Playing", "translation": "يلعب", "example": "Bill is playing football now.", "category": "Actions", "color": Colors.orange},
    {"word": "Studying", "translation": "يدرس", "example": "I am studying English.", "category": "Actions", "color": Colors.orange},
    {"word": "Walking", "translation": "يمشي", "example": "He walks to school every day.", "category": "Actions", "color": Colors.orange},
    {"word": "Helping", "translation": "يساعد", "example": "Bill helps his mother.", "category": "Actions", "color": Colors.orange},

    // --- Places (الأماكن) ---
    {"word": "Market", "translation": "السوق", "example": "The market is very busy.", "category": "Places", "color": Colors.blue},
    {"word": "Kitchen", "translation": "المطبخ", "example": "The food is in the kitchen.", "category": "Places", "color": Colors.blue},
    {"word": "School", "translation": "المدرسة", "example": "I go to school at 7 AM.", "category": "Places", "color": Colors.blue},
    {"word": "Garden", "translation": "الحديقة", "example": "There are flowers in the garden.", "category": "Places", "color": Colors.blue},
    {"word": "Home", "translation": "المنزل", "example": "I stay at home on Fridays.", "category": "Places", "color": Colors.blue},

    // --- Time & General (الزمن وعام) ---
    {"word": "Tuesdays", "translation": "أيام الثلاثاء", "example": "He goes to the market on Tuesdays.", "category": "Time", "color": Colors.purple},
    {"word": "Thursdays", "translation": "أيام الخميس", "example": "We have a quiz on Thursdays.", "category": "Time", "color": Colors.purple},
    {"word": "Daily", "translation": "يومي", "example": "This is my daily routine.", "category": "General", "color": Colors.green},
    {"word": "Routine", "translation": "روتين", "example": "I like my morning routine.", "category": "General", "color": Colors.green},
    {"word": "Homework", "translation": "واجب", "example": "Do your homework now.", "category": "General", "color": Colors.green},
    {"word": "Friends", "translation": "أصدقاء", "example": "Bill plays with his friends.", "category": "General", "color": Colors.green},
    {"word": "Busy", "translation": "مشغول", "example": "The street is very busy.", "category": "General", "color": Colors.green},
  ];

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
        title: const Text("Bill's Dictionary", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.white)),
        backgroundColor: Colors.indigo[800],
        elevation: 0,
        centerTitle: true,
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
            decoration: BoxDecoration(
              color: Colors.indigo[800],
              borderRadius: const BorderRadius.only(bottomLeft: Radius.circular(25), bottomRight: Radius.circular(25)),
            ),
            child: const Row(
              children: [
                Icon(Icons.auto_stories, color: Colors.white, size: 30),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    "Master 20 essential words from Bill's world!",
                    style: TextStyle(color: Colors.white70, fontSize: 13, fontWeight: FontWeight.w400),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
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

  Widget _buildVocabCard(Map<String, dynamic> item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 8, offset: const Offset(0, 2)),
        ],
        border: Border.all(color: item['color'].withOpacity(0.1), width: 1),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(15),
        child: IntrinsicHeight(
          child: Row(
            children: [
              Container(
                width: 35,
                color: item['color'],
                child: RotatedBox(
                  quarterTurns: 3,
                  child: Center(
                    child: Text(
                      item['category'].toUpperCase(),
                      style: const TextStyle(color: Colors.white, fontSize: 8, fontWeight: FontWeight.bold, letterSpacing: 0.5),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            item['word'],
                            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: item['color']),
                          ),
                          GestureDetector(
                            onTap: () => _speak(item['word']),
                            child: Icon(Icons.volume_up_rounded, color: item['color'], size: 20),
                          ),
                        ],
                      ),
                      Text(
                        item['translation'],
                        style: TextStyle(fontSize: 14, color: Colors.grey[600], fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 8),
                      GestureDetector(
                        onTap: () => _speak(item['example']),
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: item['color'].withOpacity(0.04),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            "E.g: ${item['example']}",
                            style: TextStyle(fontSize: 14, fontStyle: FontStyle.italic, color: Colors.blueGrey[700]),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}