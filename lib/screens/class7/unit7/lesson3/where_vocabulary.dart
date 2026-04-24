import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class WhereVocabulary extends StatefulWidget {
  const WhereVocabulary({super.key});

  @override
  State<WhereVocabulary> createState() => _WhereVocabularyState();
}

class _WhereVocabularyState extends State<WhereVocabulary> {
  final FlutterTts _flutterTts = FlutterTts();

  // القائمة المحدثة لتشمل كافة الغرف والأجزاء الجديدة
  final List<Map<String, dynamic>> _vocabularyList = [
    // Structure & Levels (الأدوار والهيكل)
    {"en": "House", "ar": "منزل", "emoji": "🏠", "cat": "General"},
    {"en": "First floor", "ar": "الدور الأول", "emoji": "❶", "cat": "Levels"},
    {"en": "Second floor", "ar": "الدور الثاني", "emoji": "❷", "cat": "Levels"},
    {"en": "Roof", "ar": "سطح", "emoji": "🏠", "cat": "General"},
    {"en": "Stairs", "ar": "درج", "emoji": "🪜", "cat": "General"},
    {"en": "Wall", "ar": "جدار", "emoji": "🧱", "cat": "General"},
    
    // Main Rooms (الغرف الأساسية)
    {"en": "Hall", "ar": "الصالة / المدخل", "emoji": "🏢", "cat": "Rooms"},
    {"en": "Living room", "ar": "غرفة المعيشة", "emoji": "🛋️", "cat": "Rooms"},
    {"en": "Bedroom", "ar": "غرفة النوم", "emoji": "🛏️", "cat": "Rooms"},
    {"en": "Kitchen", "ar": "مطبخ", "emoji": "🍳", "cat": "Rooms"},
    {"en": "Bathroom", "ar": "حمام", "emoji": "🚿", "cat": "Rooms"},
    
    // Furniture & Details (الأثاث والتفاصيل)
    {"en": "Shelf", "ar": "رف", "emoji": "📖", "cat": "Furniture"},
    {"en": "Sofa", "ar": "أريكة", "emoji": "🛋️", "cat": "Living Room"},
    {"en": "Television", "ar": "تلفاز", "emoji": "📺", "cat": "Living Room"},
    {"en": "Bed", "ar": "سرير", "emoji": "🛌", "cat": "Bedroom"},
    {"en": "Wardrobe", "ar": "خزانة ملابس", "emoji": "👗", "cat": "Bedroom"},
    {"en": "Fridge", "ar": "ثلاجة", "emoji": "🧊", "cat": "Kitchen"},
    {"en": "Oven", "ar": "فرن", "emoji": "🔥", "cat": "Kitchen"},
    {"en": "Sink", "ar": "مغسلة", "emoji": "🚰", "cat": "Kitchen"},
    {"en": "Window", "ar": "نافذة", "emoji": "🪟", "cat": "General"},
    {"en": "Door", "ar": "باب", "emoji": "🚪", "cat": "General"},
    {"en": "Mirror", "ar": "مرآة", "emoji": "🪞", "cat": "Bedroom"},
    {"en": "Curtains", "ar": "ستائر", "emoji": "🖼️", "cat": "Living Room"},
    
    // Outside Area (المناطق الخارجية)
    {"en": "Garden", "ar": "حديقة", "emoji": "🌳", "cat": "Outside"},
    {"en": "Parking", "ar": "موقف السيارات", "emoji": "🅿️", "cat": "Outside"},
    {"en": "Garage", "ar": "كراج", "emoji": "🚗", "cat": "Outside"},
    {"en": "Gate", "ar": "بوابة", "emoji": "⛩️", "cat": "Outside"},
    {"en": "Fence", "ar": "سور", "emoji": "🤺", "cat": "Outside"},
    {"en": "Carpet", "ar": "سجادة", "emoji": "🧶", "cat": "Living Room"},
    {"en": "Pillow", "ar": "وسادة", "emoji": "☁️", "cat": "Bedroom"},
  ];

  Future<void> _speak(String text) async {
    await _flutterTts.setLanguage("en-US");
    await _flutterTts.setSpeechRate(0.4);
    await _flutterTts.speak(text);
  }

  @override
  void dispose() {
    _flutterTts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F2F5),
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverAppBar(
            expandedHeight: 150,
            pinned: true,
            backgroundColor: const Color(0xFFFD9644),
            flexibleSpace: FlexibleSpaceBar(
              title: const Text("Home Dictionary", 
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFFFD9644), Color(0xFFFC8019)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Center(
                  child: Icon(Icons.maps_home_work_outlined, 
                    size: 80, color: Colors.white.withOpacity(0.3)),
                ),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.all(15),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                childAspectRatio: 0.98,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
              ),
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final item = _vocabularyList[index];
                  return _buildVocabCard(item);
                },
                childCount: _vocabularyList.length,
              ),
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
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.orange.withOpacity(0.1)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.03),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(item['emoji'], style: const TextStyle(fontSize: 38)),
            const SizedBox(height: 10),
            Text(
              item['en'],
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(
              item['ar'],
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 14, color: Colors.orange, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            const Icon(Icons.volume_up_rounded, size: 16, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}