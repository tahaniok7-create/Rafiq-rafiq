import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class MeVocabulary6 extends StatefulWidget {
  const MeVocabulary6({super.key});

  @override
  State<MeVocabulary6> createState() => _MeVocabulary6State();
}

class _MeVocabulary6State extends State<MeVocabulary6> {
  final FlutterTts _flutterTts = FlutterTts();

  // القائمة الكاملة: 30 جملة (من المنهج + جمل خارجية مفيدة)
  final List<Map<String, dynamic>> _vocabularyList = [
    // --- جمل من الدرس والواجب (Core Context) ---
    {"en": "Aisha is eleven", "ar": "عائشة تبلغ 11 عاماً", "icon": Icons.cake},
    {"en": "She is from Egypt", "ar": "هي من مصر", "icon": Icons.flag},
    {"en": "She has got one brother", "ar": "لديها أخ واحد", "icon": Icons.person},
    {"en": "She has got two sisters", "ar": "لديها أختان", "icon": Icons.people_outline},
    {"en": "Anne reads books", "ar": "آن تقرأ الكتب", "icon": Icons.book},
    {"en": "After school", "ar": "بعد المدرسة", "icon": Icons.home_work},
    {"en": "Play football", "ar": "يلعب كرة القدم", "icon": Icons.sports_soccer},
    {"en": "Watch TV", "ar": "يشاهد التلفاز", "icon": Icons.tv},
    {"en": "Listen to the radio", "ar": "يستمع إلى الراديو", "icon": Icons.radio},
    {"en": "Tom and Bill play football", "ar": "تام وبيل يلعبان الكرة", "icon": Icons.group},

    // --- جمل الروتين اليومي (Daily Routine) ---
    {"en": "I do my homework", "ar": "أحل واجباتي المدرسية", "icon": Icons.edit_note},
    {"en": "I help my mother", "ar": "أساعد أمي", "icon": Icons.favorite},
    {"en": "I clean my room", "ar": "أنظف غرفتي", "icon": Icons.cleaning_services},
    {"en": "I wash my face", "ar": "أغسل وجهي", "icon": Icons.face},
    {"en": "I brush my teeth", "ar": "أنظف أسناني", "icon": Icons.health_and_safety},
    {"en": "I eat lunch", "ar": "أتناول الغداء", "icon": Icons.lunch_dining},
    {"en": "I go to bed", "ar": "أذهب للنوم", "icon": Icons.bedtime},
    {"en": "I wake up early", "ar": "أستيقظ مبكراً", "icon": Icons.wb_sunny},
    {"en": "I wear my uniform", "ar": "أرتدي زيي المدرسي", "icon": Icons.checkroom},
    {"en": "I ride the bus", "ar": "أركب الحافلة", "icon": Icons.directions_bus},

    // --- جمل الهوايات والحياة العامة (General Life) ---
    {"en": "I love my family", "ar": "أنا أحب عائلتي", "icon": Icons.family_restroom},
    {"en": "I visit my grandma", "ar": "أزور جدتي", "icon": Icons.elderly},
    {"en": "I draw a picture", "ar": "أرسم لوحة", "icon": Icons.brush},
    {"en": "I drink milk", "ar": "أشرب الحليب", "icon": Icons.local_drink},
    {"en": "I play with my friends", "ar": "ألعاب مع أصدقائي", "icon": Icons.child_care},
    {"en": "I speak English", "ar": "أنا أتحدث الإنجليزية", "icon": Icons.translate},
    {"en": "The weather is fine", "ar": "الطقس جميل", "icon": Icons.cloud_queue},
    {"en": "I study my lessons", "ar": "أذاكر دروسي", "icon": Icons.school},
    {"en": "I like stories", "ar": "أنا أحب القصص", "icon": Icons.auto_stories},
    {"en": "See you soon", "ar": "أراك قريباً", "icon": Icons.waving_hand},
  ];

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.4); // سرعة هادئة للنطق التعليمي
  }

  void _speak(String text) async {
    await _flutterTts.stop();
    await _flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Vocabulary Lab: Lesson 6", 
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: Colors.orangeAccent,
        elevation: 0,
        centerTitle: true,
      ),
      body: Column(
        children: [
          // لوحة ترحيبية صغيرة
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              color: Colors.orangeAccent,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
            child: const Column(
              children: [
                Text(
                  "Practice Your Sentences!",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
                ),
                SizedBox(height: 5),
                Text(
                  "Tap any card to hear the sound 🔊",
                  style: TextStyle(fontSize: 14, color: Colors.white70),
                ),
              ],
            ),
          ),
          
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(20),
              physics: const BouncingScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, // بطاقتين في الصف
                childAspectRatio: 1.1,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
              ),
              itemCount: _vocabularyList.length,
              itemBuilder: (context, index) {
                final item = _vocabularyList[index];
                return _buildVocabCard(item);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVocabCard(Map<String, dynamic> item) {
    return InkWell(
      onTap: () => _speak(item['en']),
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.orangeAccent.withOpacity(0.2)),
          boxShadow: [
            BoxShadow(
              color: Colors.orangeAccent.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.orange.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(item['icon'], size: 35, color: Colors.orangeAccent),
            ),
            const SizedBox(height: 12),
            Text(
              item['en'],
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w800,
                color: Color(0xFF2D3436),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              item['ar'],
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey.shade600,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _flutterTts.stop();
    super.dispose();
  }
}