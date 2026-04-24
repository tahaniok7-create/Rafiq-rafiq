import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart'; // مكتبة النطق

class FurnitureLesson1 extends StatefulWidget {
  const FurnitureLesson1({super.key});

  @override
  State<FurnitureLesson1> createState() => _FurnitureLesson1State();
}

class _FurnitureLesson1State extends State<FurnitureLesson1> {
  final FlutterTts _flutterTts = FlutterTts();

  // وظيفة النطق
  Future<void> _speak(String text) async {
    await _flutterTts.setLanguage("en-US");
    await _flutterTts.setPitch(1.0);
    await _flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: const Text("Unit 7: Furniture & Buildings", 
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)), // تصغير النص قليلاً
        backgroundColor: const Color(0xFF0984E3),
        elevation: 0,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // واجهة الدرس العلوية - تم تصغير الارتفاع والبادينج
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
              decoration: const BoxDecoration(
                color: Color(0xFF0984E3),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(20),
                  bottomRight: Radius.circular(20),
                ),
              ),
              child: const Column(
                children: [
                  Icon(Icons.home_work_rounded, size: 40, color: Colors.white), // تصغير الأيقونة
                  SizedBox(height: 8),
                  Text("Unit 7 Vocabulary", 
                    style: TextStyle(color: Colors.white70, fontSize: 14)),
                  Text("Objects and Places", 
                    style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                ],
              ),
            ),

            const Padding(
              padding: EdgeInsets.fromLTRB(20, 20, 20, 10),
              child: Text("🛋️ Furniture", 
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF2D3436))),
            ),
            _buildWordGrid([
              _WordItem("Armchair", "كرسي ذو ذراعين", Icons.chair_rounded),
              _WordItem("Sofa", "أريكة / كنبة", Icons.weekend_rounded),
              _WordItem("Lamp", "مصباح", Icons.light_rounded),
              _WordItem("Cushions", "وسائد", Icons.layers_rounded),
              _WordItem("Stereo", "مسجل صوت", Icons.speaker_group_rounded),
              _WordItem("Carpet", "سجادة", Icons.texture_rounded),
              _WordItem("Picture", "صورة / لوحة", Icons.image_rounded),
              _WordItem("Shelf", "رف", Icons.view_headline_rounded),
              _WordItem("Curtains", "ستائر", Icons.blinds_rounded),
            ]),

            const Padding(
              padding: EdgeInsets.fromLTRB(20, 20, 20, 10),
              child: Text("🏢 Buildings", 
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF2D3436))),
            ),
            _buildWordGrid([
              _WordItem("Mosque", "مسجد", Icons.mosque_rounded),
              _WordItem("Bank", "مصرف / بنك", Icons.account_balance_rounded),
              _WordItem("Post Office", "مكتب بريد", Icons.local_post_office_rounded),
              _WordItem("Bakery", "مخبز", Icons.bakery_dining_rounded),
              _WordItem("Hospital", "مستشفى", Icons.local_hospital_rounded),
              _WordItem("Police Station", "مركز شرطة", Icons.local_police_rounded),
              _WordItem("Bookshop", "مكتبة كتب", Icons.menu_book_rounded),
              _WordItem("Block of flats", "عمارة سكنية", Icons.apartment_rounded),
              _WordItem("Restaurant", "مطعم", Icons.restaurant_rounded),
            ]),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildWordGrid(List<_WordItem> items) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 15),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3, // زدت العدد إلى 3 لتصغير المربعات أكثر
        childAspectRatio: 1, 
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemCount: items.length,
      itemBuilder: (context, index) {
        return GestureDetector(
          onTap: () => _speak(items[index].english), // النطق عند النقر
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.03),
                  blurRadius: 5,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(items[index].icon, size: 28, color: const Color(0xFF6C5CE7)),
                const SizedBox(height: 8),
                Text(items[index].english, 
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                const SizedBox(height: 2),
                Text(items[index].arabic, 
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey.shade600, fontSize: 11)),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _WordItem {
  final String english;
  final String arabic;
  final IconData icon;

  _WordItem(this.english, this.arabic, this.icon);
}