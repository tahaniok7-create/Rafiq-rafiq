import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class Unit2Lesson2VocabularyScreen extends StatefulWidget {
  final Color themeColor;
  const Unit2Lesson2VocabularyScreen({super.key, required this.themeColor});

  @override
  State<Unit2Lesson2VocabularyScreen> createState() => _Unit2Lesson2VocabularyScreenState();
}

class _Unit2Lesson2VocabularyScreenState extends State<Unit2Lesson2VocabularyScreen> {
  final FlutterTts flutterTts = FlutterTts();
  String currentlySpeaking = "";

  // قائمة المفردات الموسعة (24 كلمة)
  final List<Map<String, dynamic>> vocabList = [
    // أدوات مدرسية (School Objects)
    {"en": "Pencil", "ar": "قلم رصاص", "icon": Icons.edit, "color": Colors.orange},
    {"en": "Book", "ar": "كتاب", "icon": Icons.menu_book, "color": Colors.blue},
    {"en": "Bag", "ar": "حقيبة", "icon": Icons.backpack, "color": Colors.brown},
    {"en": "Eraser", "ar": "ممحاة", "icon": Icons.auto_fix_high, "color": Colors.pink},
    {"en": "Ruler", "ar": "مسطرة", "icon": Icons.straighten, "color": Colors.green},
    {"en": "Pen", "ar": "قلم حبر", "icon": Icons.create, "color": Colors.blueGrey},
    {"en": "Desk", "ar": "مكتب", "icon": Icons.desk, "color": Colors.indigo},
    {"en": "Chair", "ar": "كرسي", "icon": Icons.chair, "color": Colors.deepOrange},
    {"en": "Paper", "ar": "ورقة", "icon": Icons.description, "color": Colors.teal},
    {"en": "Colors", "ar": "ألوان", "icon": Icons.palette, "color": Colors.purple},
    {"en": "Board", "ar": "سبورة", "icon": Icons.square, "color": Colors.green.shade900},
    {"en": "Glue", "ar": "غراء", "icon": Icons.format_color_fill, "color": Colors.cyan},

    // مواصلات (Transportation)
    {"en": "Bus", "ar": "حافلة", "icon": Icons.directions_bus, "color": Colors.amber},
    {"en": "Car", "ar": "سيارة", "icon": Icons.directions_car, "color": Colors.red},
    {"en": "Bicycle", "ar": "دراجة", "icon": Icons.pedal_bike, "color": Colors.tealAccent.shade700},
    {"en": "Plane", "ar": "طائرة", "icon": Icons.airplanemode_active, "color": Colors.indigoAccent},
    {"en": "Train", "ar": "قطار", "icon": Icons.train, "color": Colors.deepPurpleAccent},
    {"en": "Boat", "ar": "قارب", "icon": Icons.directions_boat, "color": Colors.blueAccent},
    {"en": "Rocket", "ar": "صاروخ", "icon": Icons.rocket_launch, "color": Colors.redAccent},
    {"en": "Truck", "ar": "شاحنة", "icon": Icons.local_shipping, "color": Colors.orangeAccent},

    // أشياء إضافية (Extra Objects)
    {"en": "Ball", "ar": "كرة", "icon": Icons.sports_baseball, "color": Colors.greenAccent},
    {"en": "Key", "ar": "مفتاح", "icon": Icons.vpn_key, "color": Colors.grey},
    {"en": "Watch", "ar": "ساعة", "icon": Icons.watch, "color": Colors.brown},
    {"en": "Box", "ar": "صندوق", "icon": Icons.inventory_2, "color": Colors.deepOrangeAccent},
  ];

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    flutterTts.setLanguage("en-US");
    flutterTts.setSpeechRate(0.4);

    flutterTts.setProgressHandler((String text, int start, int end, String word) {
      setState(() {
        currentlySpeaking = word.toLowerCase().replaceAll(RegExp(r'[^\w]'), '');
      });
    });

    flutterTts.setCompletionHandler(() {
      setState(() {
        currentlySpeaking = "";
      });
    });
  }

  Future<void> _speak(String text) async {
    await flutterTts.stop();
    await flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7F9),
      appBar: AppBar(
        title: const Text("Unit 2 Vocabulary", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: widget.themeColor,
        elevation: 0,
        centerTitle: true,
      ),
      body: Column(
        children: [
          _buildHeader(),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(12),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3, // تم التعديل إلى 3 عناصر في السطر
                childAspectRatio: 0.95, // تعديل النسبة لتناسب الحجم الصغير
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
              itemCount: vocabList.length,
              itemBuilder: (context, index) {
                final item = vocabList[index];
                return _buildVocabCard(item);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: widget.themeColor,
        borderRadius: const BorderRadius.only(bottomLeft: Radius.circular(30), bottomRight: Radius.circular(30)),
      ),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.auto_awesome, color: Colors.white, size: 20),
          SizedBox(width: 10),
          Text("24 Words to Learn!", style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildVocabCard(Map<String, dynamic> item) {
    bool isSpeaking = currentlySpeaking == item['en'].toString().toLowerCase();

    return GestureDetector(
      onTap: () => _speak(item['en']),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: isSpeaking ? item['color'] : Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
          border: Border.all(
            color: isSpeaking ? Colors.white : item['color'].withOpacity(0.2),
            width: 2,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              item['icon'],
              size: 35, // صغرنا حجم الأيقونة لتناسب السطر (3 عناصر)
              color: isSpeaking ? Colors.white : item['color'],
            ),
            const SizedBox(height: 8),
            FittedBox( // لضمان عدم خروج النص عن الإطار
              child: Text(
                item['en'],
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: isSpeaking ? Colors.white : Colors.black87,
                ),
              ),
            ),
            const SizedBox(height: 2),
            FittedBox(
              child: Text(
                item['ar'],
                style: TextStyle(
                  fontSize: 12,
                  color: isSpeaking ? Colors.white.withValues(alpha: 0.1) : Colors.grey.shade600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}