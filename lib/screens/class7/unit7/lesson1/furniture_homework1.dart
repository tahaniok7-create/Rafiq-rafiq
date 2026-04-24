import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class FurnitureHomework1 extends StatefulWidget {
  const FurnitureHomework1({super.key});

  @override
  State<FurnitureHomework1> createState() => _FurnitureHomework1State();
}

class _FurnitureHomework1State extends State<FurnitureHomework1> {
  final FlutterTts _flutterTts = FlutterTts();

  Future<void> _speak(String text) async {
    await _flutterTts.setLanguage("en-US");
    await _flutterTts.setPitch(1.0);
    await _flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F3F7),
      appBar: AppBar(
        title: const Text("Unit 7: Workbook (72-73)", 
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        backgroundColor: const Color(0xFF20BF6B),
        elevation: 0,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: [
            _buildSectionHeader("A. Look, say and write", "Match the numbers with words"),
            _buildImageMatchingGrid(), // تم تحديثه ليكون 3 مربعات في الصف

            _buildSectionHeader("B. Classification", "F = Furniture | B = Buildings"),
            _buildClassificationList(),

            _buildSectionHeader("C. Word Power", "Spelling & Pronunciation"),
            _buildSpellingSection(),
            
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, String sub) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
      margin: const EdgeInsets.only(top: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF2D3436))),
          Text(sub, style: TextStyle(fontSize: 12, color: Colors.grey.shade500)),
        ],
      ),
    );
  }

  // ✅ التعديل: 3 مربعات في الصف مع ترجمة باهتة
  Widget _buildImageMatchingGrid() {
    final List<Map<String, String>> data = [
      {"id": "1", "w": "Armchair", "tr": "كرسي", "e": "💺"}, 
      {"id": "2", "w": "Sofa", "tr": "أريكة", "e": "🛋️ "}, 
      {"id": "3", "w": "Mosque", "tr": "مسجد", "e": "🕌"}, 
      {"id": "4", "w": "Flats", "tr": "شقق", "e": "🏢"},
      {"id": "5", "w": "Cushions", "tr": "وسائد", "e": "☁️"}, 
      {"id": "6", "w": "Carpet", "tr": "سجادة", "e": "🧶"},
      {"id": "7", "w": "Bookshop", "tr": "مكتبة", "e": "📚"}, 
      {"id": "8", "w": "Shelf", "tr": "رف", "e": "🪜"},
      {"id": "9", "w": "Post Office", "tr": "بريد", "e": "📭"}, 
      {"id": "10", "w": "Bakery", "tr": "مخبز", "e": "🥖"},
      {"id": "11", "w": "Lamp", "tr": "مصباح", "e": "💡"}, 
      {"id": "12", "w": "Hospital", "tr": "مستشفى", "e": "🏥"},
      {"id": "13", "w": "Stereo", "tr": "مسجل", "e": "📻"}, 
      {"id": "14", "w": "Curtains", "tr": "ستائر", "e": "🎐"},
      {"id": "15", "w": "Restaurant", "tr": "مطعم", "e": "🍽️"}, 
      {"id": "16", "w": "Picture", "tr": "صورة", "e": "🖼️"},
      {"id": "17", "w": "Bank", "tr": "بنك", "e": "🏦"}, 
      {"id": "18", "w": "Police", "tr": "شرطة", "e": "🚓"},
    ];

    return Padding(
      padding: const EdgeInsets.all(10),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3, // 3 مربعات في الصف
          childAspectRatio: 1, // جعل المربع متناسق الطول والعرض
          crossAxisSpacing: 8, 
          mainAxisSpacing: 8,
        ),
        itemCount: data.length,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () => _speak(data[index]['w']!),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white, 
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 4, offset: const Offset(0, 2)),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(data[index]['id']!, 
                    style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.green)),
                  Text(data[index]['e']!, style: const TextStyle(fontSize: 24)),
                  const SizedBox(height: 4),
                  Text(data[index]['w']!, 
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
                  Text(data[index]['tr']!, // الترجمة الباهتة
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 9, color: Colors.grey.shade400)),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildClassificationList() {
    final List<Map<String, String>> items = [
      {"w": "Cushions", "tr": "وسائد", "t": "F"}, 
      {"w": "Bakery", "tr": "مخبز", "t": "B"},
      {"w": "Shelf", "tr": "رف", "t": "F"}, 
      {"w": "Restaurant", "tr": "مطعم", "t": "B"},
      {"w": "Stereo", "tr": "مسجل", "t": "F"}, 
      {"w": "Post office", "tr": "مكتب بريد", "t": "B"},
    ];

    return Container(
      margin: const EdgeInsets.all(10),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15)),
      child: Column(
        children: items.map((item) => ListTile(
          dense: true,
          onTap: () => _speak(item['w']!),
          leading: const Icon(Icons.check_circle_outline, color: Colors.green, size: 20),
          title: Text(item['w']!, style: const TextStyle(fontSize: 14)),
          subtitle: Text(item['tr']!, style: TextStyle(fontSize: 10, color: Colors.grey.shade400)),
          trailing: Text(item['t']!, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.blue)),
        )).toList(),
      ),
    );
  }

  Widget _buildSpellingSection() {
    return Container(
      margin: const EdgeInsets.all(10),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15)),
      child: Column(
        children: [
          _spellingItem("b o o k s h o p", "Bookshop", "محل كتب"),
          _spellingItem("s c h o o l", "School", "مدرسة"),
          const Divider(),
          _spellingItem("h o u s e", "House", "منزل"),
          _spellingItem("t o w n", "Town", "مدينة"),
        ],
      ),
    );
  }

  Widget _spellingItem(String quiz, String full, String trans) {
    return ListTile(
      dense: true,
      onTap: () => _speak(full),
      title: Text(quiz, style: const TextStyle(letterSpacing: 4, fontWeight: FontWeight.bold, color: Colors.orange)),
      subtitle: Text("$full - $trans", style: TextStyle(fontSize: 11, color: Colors.grey.shade500)),
      trailing: const Icon(Icons.volume_up, size: 18, color: Colors.grey),
    );
  }
}