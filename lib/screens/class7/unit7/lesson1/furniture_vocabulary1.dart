import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class FurnitureVocabulary1 extends StatefulWidget {
  const FurnitureVocabulary1({super.key});

  @override
  State<FurnitureVocabulary1> createState() => _FurnitureVocabulary1State();
}

class _FurnitureVocabulary1State extends State<FurnitureVocabulary1> {
  final FlutterTts _flutterTts = FlutterTts();

  // قائمة البيانات: الأثاث (30) + المباني (20) = 50 كلمة
  final List<Map<String, String>> vocabulary = [
    // --- الأثاث المنزلي والمكتبي (30 كلمة) ---
    {"en": "Chair", "ar": "كرسي", "emoji": "🪑"},
    {"en": "Table", "ar": "طاولة", "emoji": "Table"},
    {"en": "Sofa", "ar": "أريكة", "emoji": "🛋️"},
    {"en": "Bed", "ar": "سرير", "emoji": "🛏️"},
    {"en": "Desk", "ar": "مكتب", "emoji": "💻"},
    {"en": "Wardrobe", "ar": "خزانة ملابس", "emoji": "👗"},
    {"en": "Shelf", "ar": "رف", "emoji": "📚"},
    {"en": "Drawer", "ar": "درج", "emoji": "📥"},
    {"en": "Armchair", "ar": "كرسي مريح", "emoji": "💺"},
    {"en": "Mirror", "ar": "مرآة", "emoji": "🪞"},
    {"en": "Cabinet", "ar": "خزانة", "emoji": "🗄️"},
    {"en": "Rug", "ar": "سجادة", "emoji": "🧶"},
    {"en": "Curtain", "ar": "ستارة", "emoji": "🖼️"},
    {"en": "Lamp", "ar": "مصباح", "emoji": "💡"},
    {"en": "Clock", "ar": "ساعة", "emoji": "⏰"},
    {"en": "Stool", "ar": "مقعد بلا ظهر", "emoji": "🪜"},
    {"en": "Bench", "ar": "مقعد طويل", "emoji": "🪵"},
    {"en": "Bookshelf", "ar": "رف كتب", "emoji": "📖"},
    {"en": "Dining Table", "ar": "طاولة طعام", "emoji": "🍽️"},
    {"en": "Couch", "ar": "كنبة", "emoji": "🛋️"},
    {"en": "Office Chair", "ar": "كرسي مكتب", "emoji": "💺"},
    {"en": "Filing Cabinet", "ar": "خزانة ملفات", "emoji": "📂"},
    {"en": "Sideboard", "ar": "بوفيه", "emoji": "🍽️"},
    {"en": "Nightstand", "ar": "طاولة سرير", "emoji": "🌙"},
    {"en": "Dresser", "ar": "تسريحة", "emoji": "💄"},
    {"en": "Cradle", "ar": "مهد", "emoji": "👶"},
    {"en": "Bean Bag", "ar": "كرسي محشو", "emoji": "☁️"},
    {"en": "Safe", "ar": "خزنة", "emoji": "🔒"},
    {"en": "Workstation", "ar": "محطة عمل", "emoji": "🖥️"},
    {"en": "Whiteboard", "ar": "سبورة بيضاء", "emoji": "📋"},

    // --- المباني (20 كلمة) ---
    {"en": "House", "ar": "منزل", "emoji": "🏠"},
    {"en": "Building", "ar": "مبنى", "emoji": "🏢"},
    {"en": "Skyscraper", "ar": "ناطحة سحاب", "emoji": "🏙️"},
    {"en": "School", "ar": "مدرسة", "emoji": "🏫"},
    {"en": "Hospital", "ar": "مستشفى", "emoji": "🏥"},
    {"en": "Mosque", "ar": "مسجد", "emoji": "🕌"},
    {"en": "Hotel", "ar": "فندق", "emoji": "🏨"},
    {"en": "Library", "ar": "مكتبة", "emoji": "🏛️"},
    {"en": "Museum", "ar": "متحف", "emoji": "🖼️"},
    {"en": "Factory", "ar": "مصنع", "emoji": "🏭"},
    {"en": "Bank", "ar": "بنك", "emoji": "🏦"},
    {"en": "Store", "ar": "متجر", "emoji": "🏪"},
    {"en": "Castle", "ar": "قلعة", "emoji": "🏰"},
    {"en": "Villa", "ar": "فيلا", "emoji": "🏡"},
    {"en": "Apartment", "ar": "شقة", "emoji": "🏢"},
    {"en": "Garage", "ar": "مرآب", "emoji": "🚗"},
    {"en": "Gym", "ar": "نادي رياضي", "emoji": "🏋️"},
    {"en": "Cinema", "ar": "سينما", "emoji": "🎬"},
    {"en": "Mall", "ar": "مركز تسوق", "emoji": "🛍️"},
    {"en": "Stadium", "ar": "ملعب", "emoji": "🏟️"},
  ];

  @override
  void dispose() {
    _flutterTts.stop(); // إيقاف النطق عند الخروج من الصفحة
    super.dispose();
  }

  Future<void> _speak(String text) async {
    await _flutterTts.setLanguage("en-US");
    await _flutterTts.setPitch(1.0);
    await _flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    const Color primaryColor = Color.fromARGB(255, 50, 187, 214);

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F7),
      appBar: AppBar(
        title: const Text("الأثاث والمباني", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: primaryColor,
        centerTitle: true,
        elevation: 0,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(15),
        physics: const BouncingScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3, // 3 كلمات في الصف
          childAspectRatio: 0.8,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),
        itemCount: vocabulary.length,
        itemBuilder: (context, index) {
          final item = vocabulary[index];
          return GestureDetector(
            onTap: () => _speak(item['en']!),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(item['emoji']!, style: const TextStyle(fontSize: 30)),
                  const SizedBox(height: 8),
                  Text(
                    item['en']!,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                      color: Color(0xFF37474F),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    item['ar']!,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 11,
                      color: Colors.black.withOpacity(0.3), // ترجمة باهتة
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}