import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class Vocablary1Letters extends StatefulWidget {
  const Vocablary1Letters({super.key});

  @override
  State<Vocablary1Letters> createState() => _Vocablary1LettersState();
}

class _Vocablary1LettersState extends State<Vocablary1Letters> {
  final FlutterTts _tts = FlutterTts();

  final Map<String, List<Map<String, String>>> _vocabularyData = {
    "People & Family": [
      {"en": "Man", "ar": "رجل", "icon": "👨"},
      {"en": "Father", "ar": "أب", "icon": "🧔"},
      {"en": "Mother", "ar": "أم", "icon": "👩"},
      {"en": "Brother", "ar": "أخ", "icon": "👦"},
      {"en": "Sister", "ar": "أخت", "icon": "👧"},
      {"en": "Small sister", "ar": "أخت صغيرة", "icon": "👶"},
    ],
    "School Tools": [
      {"en": "Pen", "ar": "قلم حبر", "icon": "🖊️"},
      {"en": "Pencil", "ar": "قلم رصاص", "icon": "✏️"},
      {"en": "Bag", "ar": "حقيبة", "icon": "🎒"},
      {"en": "Book", "ar": "كتاب", "icon": "📖"},
      {"en": "Blackboard", "ar": "سبورة", "icon": "🏫"},
      {"en": "Table", "ar": "طاولة", "icon": "📑"},
    ],
    "Places & Objects": [
      {"en": "House", "ar": "منزل", "icon": "🏠"},
      {"en": "Shop", "ar": "محل", "icon": "🏪"},
      {"en": "Door", "ar": "باب", "icon": "🚪"},
      {"en": "Window", "ar": "نافذة", "icon": "🪟"},
      {"en": "Wall", "ar": "جدار", "icon": "🧱"},
      {"en": "Gate", "ar": "بوابة", "icon": "⛩️"},
      {"en": "Camera", "ar": "كاميرا", "icon": "📷"},
      {"en": "Radio", "ar": "راديو", "icon": "📻"},
    ],
    "Colours": [
      {"en": "Red", "ar": "أحمر", "icon": "🔴"},
      {"en": "Green", "ar": "أخضر", "icon": "🟢"},
      {"en": "Blue", "ar": "أزرق", "icon": "🔵"},
      {"en": "White", "ar": "أبيض", "icon": "⚪"},
      {"en": "Black", "ar": "أسود", "icon": "⚫"},
      {"en": "Yellow", "ar": "أصفر", "icon": "🟡"},
      {"en": "Brown", "ar": "بني", "icon": "🟤"},
    ],
    "Transport & Fun": [
      {"en": "Van", "ar": "شاحنة صغيرة", "icon": "🚐"},
      {"en": "Plane", "ar": "طائرة", "icon": "✈️"},
      {"en": "Boat", "ar": "قارب", "icon": "⛵"},
      {"en": "Ball", "ar": "كرة", "icon": "⚽"},
      {"en": "Cake", "ar": "كعكة", "icon": "🎂"},
    ],
  };

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() async {
    await _tts.setLanguage("en-US");
    await _tts.setSpeechRate(0.4);
  }

  void _speak(String text) async {
    await _tts.stop();
    await _tts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text("Unit 3 Vocabulary Lab", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(15),
        children: [
          _buildPhonicsHeader(),
          const Divider(height: 30),
          ..._vocabularyData.keys.map((category) {
            return _buildCategorySection(category, _vocabularyData[category]!);
          }).toList(),
        ],
      ),
    );
  }

  Widget _buildPhonicsHeader() {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.indigo[50],
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.indigo[100]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(left: 8.0, bottom: 10),
            child: Text(
              "Phonics Focus 🗣️",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.indigo),
            ),
          ),
          // الـ Wrap هنا سيضمن توزيع 3 عناصر في الصف الواحد
          Center(
            child: Wrap(
              spacing: 8, 
              runSpacing: 12,
              children: [
                _buildPhonicItem("Short 'a'", "a", "Man", () => _speak("a, Man")),
                _buildPhonicItem("Long 'a-e'", "a-e", "Cake", () => _speak("a, Cake")),
                _buildPhonicItem("Long 'i-e'", "i-e", "Bike", () => _speak("i, Bike")),
                _buildPhonicItem("Sound 'oa'", "oa", "Boat", () => _speak("oa, Boat")),
                _buildPhonicItem("Sound 'all'", "all", "Ball", () => _speak("all, Ball")),
                _buildPhonicItem("Sound 'ow'", "ow", "Yellow", () => _speak("ow, Yellow")),
                _buildPhonicItem("Sound 'ee'", "ee", "Green", () => _speak("ee, Green")),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPhonicItem(String title, String sound, String examples, VoidCallback onTap) {
    // حساب العرض ليكون 3 أعمدة بدقة
    double width = (MediaQuery.of(context).size.width - 70) / 3;

    return GestureDetector(
      onTap: onTap, // تفعيل النطق عند النقر
      child: SizedBox(
        width: width,
        child: Column(
          children: [
            Text(title, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w600), textAlign: TextAlign.center),
            Container(
              margin: const EdgeInsets.symmetric(vertical: 4),
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.indigo[200]!),
                boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 2)],
              ),
              child: Center(
                child: Text(sound, style: const TextStyle(fontSize: 18, color: Colors.red, fontWeight: FontWeight.bold)),
              ),
            ),
            Text(examples, style: const TextStyle(fontSize: 10, color: Colors.grey), textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }

  Widget _buildCategorySection(String title, List<Map<String, String>> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 5),
          child: Text(title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.indigo)),
        ),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 2.5,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
          ),
          itemCount: items.length,
          itemBuilder: (context, index) {
            final item = items[index];
            return GestureDetector(
              onTap: () => _speak(item['en']!),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 5, offset: const Offset(0, 2))],
                  border: Border.all(color: Colors.indigo.withOpacity(0.1)),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 50,
                      decoration: BoxDecoration(
                        color: Colors.indigo.withOpacity(0.05),
                        borderRadius: const BorderRadius.only(topLeft: Radius.circular(12), bottomLeft: Radius.circular(12)),
                      ),
                      alignment: Alignment.center,
                      child: Text(item['icon']!, style: const TextStyle(fontSize: 24)),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(item['en']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16), overflow: TextOverflow.ellipsis),
                          Text(item['ar']!, style: TextStyle(color: Colors.grey[600], fontSize: 13), overflow: TextOverflow.ellipsis),
                        ],
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.only(right: 8.0),
                      child: Icon(Icons.volume_up, size: 18, color: Colors.indigo),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}