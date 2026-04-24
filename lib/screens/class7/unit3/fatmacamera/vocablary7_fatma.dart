import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class Vocabulary7Fatma extends StatefulWidget {
  const Vocabulary7Fatma({super.key});

  @override
  State<Vocabulary7Fatma> createState() => _Vocabulary7FatmaState();
}

class _Vocabulary7FatmaState extends State<Vocabulary7Fatma> {
  final FlutterTts _tts = FlutterTts();

  // قائمة الـ 30 كلمة المستنتجة من الدرس (العائلة، ممتلكات، أفعال)
  final List<Map<String, String>> _words = [
    // Family - العائلة
    {"en": "Father", "ar": "أب", "emoji": "👨", "color": "blue"},
    {"en": "Mother", "ar": "أم", "emoji": "👩", "color": "blue"},
    {"en": "Brother", "ar": "أخ", "emoji": "👦", "color": "blue"},
    {"en": "Sister", "ar": "أخت", "emoji": "👧", "color": "blue"},
    {"en": "Grandfather", "ar": "جد", "emoji": "👴", "color": "blue"},
    {"en": "Grandmother", "ar": "جدة", "emoji": "👵", "color": "blue"},
    {"en": "Baby", "ar": "رضيع", "emoji": "👶", "color": "blue"},
    
    // Possessions - ممتلكات
    {"en": "Camera", "ar": "كاميرا", "emoji": "📷", "color": "orange"},
    {"en": "Photo", "ar": "صورة", "emoji": "🖼️", "color": "orange"},
    {"en": "Bike", "ar": "دراجة", "emoji": "🚲", "color": "orange"},
    {"en": "Doll", "ar": "دمية", "emoji": "🪆", "color": "orange"},
    {"en": "Boat", "ar": "قارب", "emoji": "🚤", "color": "orange"},
    {"en": "House", "ar": "منزل", "emoji": "🏠", "color": "orange"},
    {"en": "Pen", "ar": "قلم", "emoji": "🖊️", "color": "orange"},
    {"en": "Car", "ar": "سيارة", "emoji": "🚗", "color": "orange"},
    {"en": "Toy", "ar": "لعبة", "emoji": "🧸", "color": "orange"},
    {"en": "Bag", "ar": "حقيبة", "emoji": "🎒", "color": "orange"},
    {"en": "Key", "ar": "مفتاح", "emoji": "🔑", "color": "orange"},
    {"en": "Phone", "ar": "هاتف", "emoji": "📱", "color": "orange"},
    {"en": "Watch", "ar": "ساعة يد", "emoji": "⌚", "color": "orange"},

    // Actions & Grammar - أفعال وحالات
    {"en": "Find", "ar": "يجد", "emoji": "🔍", "color": "purple"},
    {"en": "Look for", "ar": "يبحث عن", "emoji": "👀", "color": "purple"},
    {"en": "Lose", "ar": "يفقد", "emoji": "❌", "color": "purple"},
    {"en": "Ask", "ar": "يسأل", "emoji": "❓", "color": "purple"},
    {"en": "Have got", "ar": "يملك", "emoji": "🤝", "color": "purple"},
    {"en": "Small", "ar": "صغير", "emoji": "🤏", "color": "purple"},
    {"en": "Big", "ar": "كبير", "emoji": "🐘", "color": "purple"},
    {"en": "New", "ar": "جديد", "emoji": "✨", "color": "purple"},
    {"en": "Pretty", "ar": "جميل", "emoji": "🌸", "color": "purple"},
    {"en": "Fast", "ar": "سريع", "emoji": "⚡", "color": "purple"},
  ];

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    _tts.setLanguage("en-US");
    _tts.setSpeechRate(0.4);
    _tts.setPitch(1.2); // جعل الصوت طفولي قليلاً
  }

  Future<void> _speak(String text) async {
    await _tts.stop();
    await _tts.speak(text);
  }

  Color _getCategoryColor(String? colorName) {
    switch (colorName) {
      case "blue": return Colors.blue.shade400;
      case "orange": return Colors.orange.shade400;
      case "purple": return Colors.purple.shade400;
      default: return Colors.teal;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FBFF),
      appBar: AppBar(
        title: const Text("Unit 7: Vocabulary Builder", 
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
        centerTitle: true,
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Column(
        children: [
          // لوحة ترحيبية
          Container(
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              color: Colors.indigo,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.star, color: Colors.yellowAccent),
                SizedBox(width: 10),
                Text("Tap to hear the word!", 
                  style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                SizedBox(width: 10),
                Icon(Icons.star, color: Colors.yellowAccent),
              ],
            ),
          ),

          // شبكة الكلمات
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(15),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
                childAspectRatio: 1.2,
              ),
              itemCount: _words.length,
              itemBuilder: (context, index) {
                final word = _words[index];
                final color = _getCategoryColor(word['color']);
                
                return GestureDetector(
                  onTap: () => _speak(word['en']!),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      // ignore: deprecated_member_use
                      border: Border.all(color: color.withOpacity(0.3), width: 2),
                      boxShadow: [
                        BoxShadow(
                          // ignore: deprecated_member_use
                          color: color.withOpacity(0.1),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // أيقونة الإيموجي
                        Text(word['emoji']!, style: const TextStyle(fontSize: 40)),
                        const SizedBox(height: 5),
                        // الكلمة بالإنجليزية
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                            child: Text(
                              word['en']!,
                              style: TextStyle(
                                fontSize: 18, 
                                fontWeight: FontWeight.bold, 
                                color: color
                              ),
                            ),
                          ),
                        ),
                        // الترجمة العربية
                        Text(
                          word['ar']!,
                          style: TextStyle(
                            fontSize: 14, 
                            color: Colors.grey.shade600,
                            fontFamily: 'Cairo'
                          ),
                        ),
                        const SizedBox(height: 5),
                        // ignore: deprecated_member_use
                        Icon(Icons.volume_up, size: 16, color: color.withOpacity(0.5)),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}