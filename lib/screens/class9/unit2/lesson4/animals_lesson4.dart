import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class AnimalsLesson4 extends StatefulWidget {
  const AnimalsLesson4({super.key});

  @override
  State<AnimalsLesson4> createState() => _AnimalsLesson4State();
}

class _AnimalsLesson4State extends State<AnimalsLesson4> {
  final FlutterTts flutterTts = FlutterTts();
  final Color primaryColor = const Color(0xFF2E7D32);
  String? _activeItem;
  bool isReadingAll = false;

  // متغيرات لمتابعة الكلمة الحالية التي يتم نطقها
  int? _start, _end;

  final List<Map<String, String>> fullContent = [
    {"en": "Learn Animal Parts", "id": "header"},
    {"en": "Elephant. It has tusks and trunk", "id": "Elephant"},
    {"en": "Giraffe. It has horns and neck", "id": "Giraffe"},
    {"en": "Tiger. It has stripes", "id": "Tiger"},
    {"en": "Monkey. It has a tail", "id": "Monkey"},
    {"en": "Lion. It has a mane", "id": "Lion"},
    {"en": "Camel. It has a hump", "id": "Camel"},
    {"en": "This animal is not very big. It is brown in colour and it has got a long tail. It eats fruit and nuts.", "id": "desc"},
    {"en": "Colours. Light brown and Dark brown", "id": "Colours"},
    {"en": "Which animals eat these things? grass, leaves, nuts, and fruit", "id": "food"},
  ];

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    flutterTts.setLanguage("en-US");
    flutterTts.setSpeechRate(0.4);

    // معالج تتبع الكلمات أثناء النطق
    flutterTts.setProgressHandler((String text, int start, int end, String word) {
      setState(() {
        _start = start;
        _end = end;
      });
    });

    flutterTts.setCompletionHandler(() {
      setState(() {
        _start = null;
        _end = null;
        if (!isReadingAll) _activeItem = null;
      });
    });
  }

  // دالة مساعدة لبناء النص الملون كلمة بكلمة
  Widget _buildHighlightableText(String text, String id, TextStyle baseStyle) {
    if (_activeItem != id || _start == null || _end == null) {
      return Text(text, style: baseStyle);
    }

    return RichText(
      text: TextSpan(
        children: [
          TextSpan(text: text.substring(0, _start), style: baseStyle),
          TextSpan(
            text: text.substring(_start!, _end),
            style: baseStyle.copyWith(backgroundColor: Colors.yellow, color: Colors.black),
          ),
          TextSpan(text: text.substring(_end!), style: baseStyle),
        ],
      ),
    );
  }

  Future<void> _speak(String id, String text) async {
    if (isReadingAll) return;
    setState(() {
      _activeItem = id;
      _start = null;
      _end = null;
    });
    await flutterTts.speak(text);
  }

  Future<void> _readAll() async {
    setState(() {
      isReadingAll = true;
    });

    for (var item in fullContent) {
      if (!isReadingAll) break;
      setState(() {
        _activeItem = item['id'];
        _start = null;
        _end = null;
      });
      await flutterTts.speak(item['en']!);
      int duration = item['en']!.length > 50 ? 6 : 3;
      await Future.delayed(Duration(seconds: duration));
    }

    if (mounted) {
      setState(() {
        isReadingAll = false;
        _activeItem = null;
        _start = null;
        _end = null;
      });
    }
  }

  void _stopReading() {
    flutterTts.stop();
    setState(() {
      isReadingAll = false;
      _activeItem = null;
      _start = null;
      _end = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F8E9),
      appBar: AppBar(
        title: const Text("Describing Animals", 
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: primaryColor,
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 10),
            child: IconButton(
              icon: Icon(isReadingAll ? Icons.stop_circle : Icons.play_circle_fill, 
                color: Colors.white, size: 35),
              onPressed: isReadingAll ? _stopReading : _readAll,
            ),
          )
        ],
      ),
      body: Column(
        children: [
          if (isReadingAll)
            Container(
              width: double.infinity,
              color: Colors.orange.withOpacity(0.2),
              padding: const EdgeInsets.symmetric(vertical: 5),
              child: const Text("Reading Lesson... Please Listen", 
                textAlign: TextAlign.center, 
                style: TextStyle(fontWeight: FontWeight.bold, color: Colors.brown)),
            ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  GestureDetector(
                    onTap: () => _speak("header", "Learn Animal Parts"),
                    child: _buildAnimatedHeader("header", "Learn Animal Parts"),
                  ),
                  const SizedBox(height: 25),

                  _buildAnimalRow([
                    {"emoji": "🐘", "name": "Elephant", "tr": "فيل", "top": "tusks", "bottom": "trunk"},
                    {"emoji": "🦒", "name": "Giraffe", "tr": "زرافة", "top": "horns", "bottom": "neck"},
                    {"emoji": "🐅", "name": "Tiger", "tr": "نمر", "top": "stripes", "bottom": ""},
                  ]),

                  const SizedBox(height: 15),

                  _buildAnimalRow([
                    {"emoji": "🐒", "name": "Monkey", "tr": "قرد", "top": "", "bottom": "tail"},
                    {"emoji": "🦁", "name": "Lion", "tr": "أسد", "top": "mane", "bottom": ""},
                    {"emoji": "🐪", "name": "Camel", "tr": "جمل", "top": "hump", "bottom": ""},
                  ]),

                  const SizedBox(height: 30),

                  _buildDescriptionBox("desc",
                    "This animal is not very big. It is brown in colour and it has got a long tail. It eats fruit and nuts.",
                    "هذا الحيوان ليس كبيراً جداً. لونه بني وله ذيل طويل. يأكل الفاكهة والمكسرات."
                  ),

                  const SizedBox(height: 20),

                  _buildSectionTitle("Colours"),
                  Row(
                    children: [
                      _buildColorCard("Colours", "Light brown", const Color(0xFFBCAAA4)),
                      const SizedBox(width: 15),
                      _buildColorCard("Colours", "Dark brown", const Color(0xFF5D4037)),
                    ],
                  ),

                  const SizedBox(height: 30),

                  _buildSectionTitle("Which animals eat these things?"),
                  _buildFoodGrid("food", [
                    {"emoji": "🌿", "name": "grass", "tr": "عشب", "color": Colors.green},
                    {"emoji": "🍃", "name": "leaves", "tr": "أوراق شجر", "color": Colors.green},
                    {"emoji": "🥜", "name": "nuts", "tr": "مكسرات", "color": Colors.brown},
                    {"emoji": "🍎", "name": "fruit", "tr": "فواكه", "color": Colors.orange},
                  ]),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAnimatedHeader(String id, String text) {
    bool isActive = _activeItem == id;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: isActive ? Colors.yellow.withOpacity(0.2) : Colors.transparent,
        borderRadius: BorderRadius.circular(10),
      ),
      child: _buildHighlightableText(text, id, 
        TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: primaryColor)),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Container(
      alignment: Alignment.centerLeft,
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Text(title, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: primaryColor)),
    );
  }

  Widget _buildAnimalRow(List<Map<String, dynamic>> animals) {
    return Row(
      children: animals.map((animal) {
        bool isActive = _activeItem == animal['name'];
        String fullText = "${animal['name']}. It has ${animal['top']} and ${animal['bottom']}";
        return Expanded(
          child: GestureDetector(
            onTap: () => _speak(animal['name'], fullText),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.symmetric(horizontal: 5),
              padding: const EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                color: isActive ? Colors.yellow.withOpacity(0.2) : Colors.white,
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: isActive ? Colors.orange : Colors.transparent, width: 2),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 5)],
              ),
              child: Column(
                children: [
                  Text(animal['top'], style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
                  Text(animal['emoji'], style: const TextStyle(fontSize: 40)),
                  Text(animal['bottom'], style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 5),
                  // هنا نكتفي بتلوين الاسم فقط لتجنب تعقيد التصميم داخل الكرت الصغير
                  Text(animal['name'], 
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, 
                    backgroundColor: isActive ? Colors.yellow : Colors.transparent)),
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildDescriptionBox(String id, String eng, String arb) {
    return GestureDetector(
      onTap: () => _speak(id, eng),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: _activeItem == id ? Colors.orange : primaryColor, width: 2),
        ),
        child: Column(
          children: [
            _buildHighlightableText(eng, id, const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
            const Divider(),
            Text(arb, textAlign: TextAlign.center, 
              style: const TextStyle(color: Colors.black54, fontSize: 13)),
          ],
        ),
      ),
    );
  }

  Widget _buildColorCard(String id, String name, Color color) {
    bool isActive = _activeItem == id;
    return Expanded(
      child: GestureDetector(
        onTap: () => _speak(id, name),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: isActive ? Colors.yellow.withOpacity(0.2) : Colors.white,
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: isActive ? Colors.orange : Colors.transparent),
          ),
          child: Column(
            children: [
              Container(height: 40, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(8))),
              const SizedBox(height: 5),
              Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFoodGrid(String id, List<Map<String, dynamic>> foods) {
    bool isActive = _activeItem == id;
    return GestureDetector(
      onTap: () => _speak(id, "Which animals eat these things? grass, leaves, nuts, and fruit"),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: isActive ? Colors.yellow.withOpacity(0.1) : Colors.transparent,
          borderRadius: BorderRadius.circular(15),
        ),
        child: GridView.count(
          shrinkWrap: true,
          crossAxisCount: 2,
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          childAspectRatio: 2.5,
          physics: const NeverScrollableScrollPhysics(),
          children: foods.map((food) => Container(
            decoration: BoxDecoration(color: food['color'].withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(food['emoji'], style: const TextStyle(fontSize: 20)),
                const SizedBox(width: 5),
                Text(food['name'], style: const TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
          )).toList(),
        ),
      ),
    );
  }
}