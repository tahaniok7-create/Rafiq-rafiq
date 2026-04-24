import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class Unit2VocabularyLesson1 extends StatefulWidget {
  const Unit2VocabularyLesson1({super.key});

  @override
  State<Unit2VocabularyLesson1> createState() => _Unit2VocabularyPageState();
}

class _Unit2VocabularyPageState extends State<Unit2VocabularyLesson1> {
  final FlutterTts flutterTts = FlutterTts();
  String selectedVocab = "";

  // دالة النطق
  Future<void> _speak(String text) async {
    await flutterTts.stop();
    await flutterTts.setLanguage("en-US");
    await flutterTts.setSpeechRate(0.5);
    await flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Means of Transport"),
        backgroundColor: Colors.orangeAccent,
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildCategorySection("Land Transport", Icons.directions_car, Colors.green, [
            {"en": "Car", "ar": "سيارة", "icon": Icons.directions_car},
            {"en": "Bus", "ar": "حافلة", "icon": Icons.directions_bus},
            {"en": "Bicycle", "ar": "دراجة هوائية", "icon": Icons.directions_bike},
            {"en": "Train", "ar": "قطار", "icon": Icons.directions_railway},
            {"en": "Motorcycle", "ar": "دراجة نارية", "icon": Icons.two_wheeler},
          ]),
          const SizedBox(height: 20),
          _buildCategorySection("Air Transport", Icons.flight, Colors.blue, [
            {"en": "Aeroplane", "ar": "طائرة", "icon": Icons.flight},
            {"en": "Helicopter", "ar": "مروحية", "icon": Icons.airplanemode_active},
            {"en": "Rocket", "ar": "صاروخ", "icon": Icons.rocket_launch},
          ]),
          const SizedBox(height: 20),
          _buildCategorySection("Sea Transport", Icons.directions_boat, Colors.blueAccent, [
            {"en": "Ship", "ar": "سفينة", "icon": Icons.directions_boat},
            {"en": "Boat", "ar": "قارب", "icon": Icons.sailing},
            {"en": "Submarine", "ar": "غواصة", "icon": Icons.waves},
          ]),
        ],
      ),
    );
  }

  Widget _buildCategorySection(String title, IconData mainIcon, Color color, List<Map<String, dynamic>> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(mainIcon, color: color, size: 30),
            const SizedBox(width: 10),
            Text(title, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: color)),
          ],
        ),
        const Divider(thickness: 2),
        const SizedBox(height: 10),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
          ),
          itemCount: items.length,
          itemBuilder: (context, index) {
            var item = items[index];
            bool isSelected = selectedVocab == item['en'];
            return GestureDetector(
              onTap: () {
                setState(() { selectedVocab = item['en']; });
                _speak(item['en']);
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                decoration: BoxDecoration(
                  color: isSelected ? color : Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: color, width: 2),
                  boxShadow: [
                    if (isSelected) BoxShadow(color: color.withOpacity(0.5), blurRadius: 10)
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(item['icon'], color: isSelected ? Colors.white : color, size: 30),
                    Text(
                      item['en'],
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: isSelected ? Colors.white : Colors.black,
                      ),
                    ),
                    Text(
                      item['ar'],
                      style: TextStyle(
                        fontSize: 14,
                        color: isSelected ? Colors.white70 : Colors.grey,
                      ),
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