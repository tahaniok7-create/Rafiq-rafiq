import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class ClothesVocabulary4 extends StatefulWidget {
  const ClothesVocabulary4({super.key});

  @override
  State<ClothesVocabulary4> createState() => _ClothesVocabulary4State();
}

class _ClothesVocabulary4State extends State<ClothesVocabulary4> {
  final FlutterTts _flutterTts = FlutterTts();

  // بيانات المفردات مقسمة حسب الفئات
  final Map<String, List<Map<String, String>>> _vocabularyData = {
    "☀️ Summer Clothes": [
      {"en": "T-shirt", "ar": "قميص قطني", "emoji": "👕", "color": "0xFFFFE66D"},
      {"en": "Shorts", "ar": "شورت", "emoji": "🩳", "color": "0xFF74B9FF"},
      {"en": "Swimsuit", "ar": "ملابس سباحة", "emoji": "🩱", "color": "0xFF55E6C1"},
      {"en": "Dress", "ar": "فستان", "emoji": "👗", "color": "0xFFFF7675"},
      {"en": "Skirt", "ar": "تنورة", "emoji": "👗", "color": "0xFFFD79A8"},
      {"en": "Slippers", "ar": "خف منزلي", "emoji": "🩴", "color": "0xFFAD8E70"},
      {"en": "Flip-flops", "ar": "شبشب", "emoji": "🩴", "color": "0xFFF9CA24"},
      {"en": "Sandals", "ar": "صندل", "emoji": "👡", "color": "0xFFE17055"},
      {"en": "Sunglasses", "ar": "نظارات شمسية", "emoji": "😎", "color": "0xFF2D3436"},
      {"en": "Cap", "ar": "كاب", "emoji": "🧢", "color": "0xFF0984E3"},
      {"en": "Blouse", "ar": "بلوزة", "emoji": "👚", "color": "0xFFEFB1D1"},
      {"en": "Tank top", "ar": "قميص بدون أكمام", "emoji": "🎽", "color": "0xFFFAB1A0"},
      {"en": "Sun hat", "ar": "قبعة شمس", "emoji": "👒", "color": "0xFF55EFC4"},
      {"en": "Polo shirt", "ar": "قميص بولو", "emoji": "👕", "color": "0xFF81ECEC"},
      {"en": "Linen pants", "ar": "بنطال كتان", "emoji": "👖", "color": "0xFFDFE6E9"},
    ],
    "❄️ Winter Clothes": [
      {"en": "Coat", "ar": "معطف", "emoji": "🧥", "color": "0xFF636E72"},
      {"en": "Jacket", "ar": "سترة", "emoji": "🧥", "color": "0xFF2D3436"},
      {"en": "Sweater", "ar": "كنزة صوفية", "emoji": "🧶", "color": "0xFFD63031"},
      {"en": "Hoodie", "ar": "سترة بقلنسوة", "emoji": "🧥", "color": "0xFFE84393"},
      {"en": "Scarf", "ar": "وشاح", "emoji": "🧣", "color": "0xFF6C5CE7"},
      {"en": "Gloves", "ar": "قفازات", "emoji": "🧤", "color": "0xFF00B894"},
      {"en": "Boots", "ar": "حذاء برقبة", "emoji": "🥾", "color": "0xFFAD8E70"},
      {"en": "Cardigan", "ar": "سترة صوفية بأزرار", "emoji": "🧶", "color": "0xFFFD79A8"},
      {"en": "Raincoat", "ar": "معطف مطر", "emoji": "🧥", "color": "0xFF74B9FF"},
      {"en": "Beanie", "ar": "قبعة صوفية", "emoji": "🧶", "color": "0xFF55E6C1"},
      {"en": "Earmuffs", "ar": "أغطية أذن", "emoji": "🎧", "color": "0xFFA29BFE"},
      {"en": "Trench coat", "ar": "معطف واقٍ طويل", "emoji": "🧥", "color": "0xFFB2BEC3"},
      {"en": "Woolen socks", "ar": "جوارب صوفية", "emoji": "🧦", "color": "0xFFFF7675"},
      {"en": "Thermal underwear", "ar": "ملابس داخلية", "emoji": "🩲", "color": "0xFFDFE6E9"},
      {"en": "Leather jacket", "ar": "سترة جلدية", "emoji": "🧥", "color": "0xFF2D3436"},
    ],
    "👔 Formal & Accessories": [
      {"en": "Suit", "ar": "بدلة", "emoji": "🕴️", "color": "0xFF2D3436"},
      {"en": "Shirt", "ar": "قميص", "emoji": "👕", "color": "0xFF74B9FF"},
      {"en": "Tie", "ar": "ربطة عنق", "emoji": "👔", "color": "0xFFD63031"},
      {"en": "Blazer", "ar": "سترة رسمية", "emoji": "🧥", "color": "0xFF0984E3"},
      {"en": "Heels", "ar": "كعب عالٍ", "emoji": "👠", "color": "0xFFE84393"},
      {"en": "Watch", "ar": "ساعة يد", "emoji": "⌚", "color": "0xFF636E72"},
      {"en": "Belt", "ar": "حزام", "emoji": "🧱", "color": "0xFFAD8E70"},
      {"en": "Vest", "ar": "صدرية", "emoji": "🦺", "color": "0xFFF9CA24"},
      {"en": "Wallet", "ar": "محفظة", "emoji": "👛", "color": "0xFFFF7675"},
      {"en": "Handbag", "ar": "حقيبة يد", "emoji": "👜", "color": "0xFFFD79A8"},
      {"en": "Backpack", "ar": "حقيبة ظهر", "emoji": "🎒", "color": "0xFFE17055"},
      {"en": "Necklace", "ar": "قلادة", "emoji": "📿", "color": "0xFFF9CA24"},
      {"en": "Ring", "ar": "خاتم", "emoji": "💍", "color": "0xFF81ECEC"},
      {"en": "Earrings", "ar": "أقراط", "emoji": "👂", "color": "0xFFFFE66D"},
      {"en": "Bracelet", "ar": "سوار", "emoji": "📿", "color": "0xFF55E6C1"},
      {"en": "Uniform", "ar": "زي رسمي", "emoji": "👨‍✈️", "color": "0xFF0984E3"},
      {"en": "Overalls", "ar": "وزرة عمل", "emoji": "👨‍🔧", "color": "0xFF636E72"},
      {"en": "Bathrobe", "ar": "رداء حمام", "emoji": "🛀", "color": "0xFFA29BFE"},
      {"en": "Tracksuit", "ar": "بدلة رياضية", "emoji": "🏃", "color": "0xFF00B894"},
      {"en": "Pyjamas", "ar": "ملابس نوم", "emoji": "🛌", "color": "0xFF74B9FF"},
    ],
  };

  @override
  void initState() {
    super.initState();
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.4);
  }

  Future<void> _speak(String text) async {
    await _flutterTts.stop();
    await _flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FC),
      appBar: AppBar(
        title: const Text("Vocabulary Lab", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: const Color(0xFFF9CA24), // لون المختبر الأصفر المعتاد
        centerTitle: true,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: _vocabularyData.keys.map((category) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 8),
                child: Text(
                  category,
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF2D3436)),
                ),
              ),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 1.1,
                ),
                itemCount: _vocabularyData[category]!.length,
                itemBuilder: (context, index) {
                  var item = _vocabularyData[category]![index];
                  return _buildVocabCard(item);
                },
              ),
              const SizedBox(height: 20),
            ],
          );
        }).toList(),
      ),
    );
  }

  Widget _buildVocabCard(Map<String, String> item) {
    Color cardColor = Color(int.parse(item['color']!));
    
    return GestureDetector(
      onTap: () => _speak(item['en']!),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: cardColor.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
          border: Border.all(color: cardColor.withOpacity(0.2), width: 1),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(item['emoji']!, style: const TextStyle(fontSize: 35)),
            const SizedBox(height: 8),
            Text(
              item['en']!,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: cardColor),
            ),
            const SizedBox(height: 2),
            Text(
              item['ar']!,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 13, color: Colors.grey, fontWeight: FontWeight.w500),
            ),
            const Icon(Icons.volume_up, size: 16, color: Colors.grey),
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