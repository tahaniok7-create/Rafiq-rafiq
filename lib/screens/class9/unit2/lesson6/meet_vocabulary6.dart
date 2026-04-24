import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class MeetVocabulary6 extends StatefulWidget {
  const MeetVocabulary6({super.key});

  @override
  State<MeetVocabulary6> createState() => _MeetVocabulary6State();
}

class _MeetVocabulary6State extends State<MeetVocabulary6> {
  final FlutterTts flutterTts = FlutterTts();
  final Color primaryColor = const Color(0xFFE91E63); 

  // قائمة المفردات المستخلصة من الدرس والواجب
  final List<Map<String, String>> vocabularyList = [
    {"en": "Bus station", "ar": "محطة الحافلات"},
    {"en": "Quarter past nine", "ar": "التاسعة والربع"},
    {"en": "Half past nine", "ar": "التاسعة والنصف"},
    {"en": "Quarter to ten", "ar": "العاشرة إلا ربع"},
    {"en": "Ten minutes past ten", "ar": "العاشرة وعشر دقائق"},
    {"en": "Ten to twelve", "ar": "الثانية عشر إلا عشر دقائق"},
    {"en": "Football match", "ar": "مباراة كرة قدم"},
    {"en": "Exam", "ar": "امتحان / اختبار"},
    {"en": "Garden", "ar": "حديقة"},
    {"en": "Farm", "ar": "مزرعة"},
    {"en": "Take photographs", "ar": "يلتقط صوراً"},
    {"en": "Picnic", "ar": "نزهة"},
    {"en": "Driving lesson", "ar": "درس قيادة"},
    {"en": "Go shopping", "ar": "الذهاب للتسوق"},
    {"en": "Meet", "ar": "يقابل / يلتقي"},
    {"en": "Nothing", "ar": "لا شيء (فراغ)"},
    {"en": "Learning", "ar": "تعلّم"},
    {"en": "Leave", "ar": "يغادر / يترك"},
    {"en": "Takes time", "ar": "يستغرق وقتاً"},
  ];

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
    await flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: const Text("Unit 2 - Lesson 6 Vocabulary", 
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
        centerTitle: true,
        backgroundColor: primaryColor,
        elevation: 0,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
        ),
      ),
      body: Column(
        children: [
          _buildHeader(),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: vocabularyList.length,
              itemBuilder: (context, index) {
                return _buildVocabCard(
                  vocabularyList[index]['en']!,
                  vocabularyList[index]['ar']!,
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(20),
      width: double.infinity,
      decoration: BoxDecoration(
        color: primaryColor.withOpacity(0.1),
      ),
      child: Row(
        children: [
          Icon(Icons.translate, color: primaryColor, size: 30),
          const SizedBox(width: 15),
          const Expanded(
            child: Text(
              "Tap any word to hear its pronunciation",
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Colors.black54,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVocabCard(String en, String ar) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: InkWell(
        onTap: () => _speak(en),
        borderRadius: BorderRadius.circular(15),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: primaryColor.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.volume_up, color: primaryColor, size: 20),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      en,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF2D3748),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      ar,
                      style: TextStyle(
                        fontSize: 15,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey.shade300),
            ],
          ),
        ),
      ),
    );
  }
}