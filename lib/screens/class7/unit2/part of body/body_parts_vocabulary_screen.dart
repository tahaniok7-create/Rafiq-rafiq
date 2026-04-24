import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class BodyPartsVocabularyScreen extends StatefulWidget {
  const BodyPartsVocabularyScreen({super.key});

  @override
  State<BodyPartsVocabularyScreen> createState() => _BodyPartsVocabularyScreenState();
}

class _BodyPartsVocabularyScreenState extends State<BodyPartsVocabularyScreen> {
  final FlutterTts _tts = FlutterTts();
  String? currentlyReading;

  // ✅ القائمة المحدثة بالإيموجي لكل جزء من أجزاء الجسم
  final List<Map<String, String>> bodyParts = [
    {"en": "Head", "ar": "رأس", "emoji": "👤", "img": "assets/images/head.png"},
    {"en": "Hair", "ar": "شعر", "emoji": "💇‍♂️", "img": "assets/images/hair.png"},
    {"en": "Eye", "ar": "عين", "emoji": "👁️", "img": "assets/images/eye.png"},
    {"en": "Nose", "ar": "أنف", "emoji": "👃", "img": "assets/images/nose.png"},
    {"en": "Mouth", "ar": "فم", "emoji": "👄", "img": "assets/images/mouth.png"},
    {"en": "Teeth", "ar": "أسنان", "emoji": "🦷", "img": "assets/images/teeth.png"},
    {"en": "Tongue", "ar": "لسان", "emoji": "👅", "img": "assets/images/tongue.png"},
    {"en": "Neck", "ar": "رقبة", "emoji": "🧣", "img": "assets/images/neck.png"},
    {"en": "Shoulders", "ar": "أكتاف", "emoji": "💪", "img": "assets/images/shoulders.png"},
    {"en": "Arms", "ar": "أذرع", "emoji": "🦾", "img": "assets/images/arms.png"},
    {"en": "Hands", "ar": "أيدي", "emoji": "✋", "img": "assets/images/hands.png"},
    {"en": "Fingers", "ar": "أصابع اليد", "emoji": "🖐️", "img": "assets/images/fingers.png"},
    {"en": "Chest", "ar": "صدر", "emoji": "👕", "img": "assets/images/chest.png"},
    {"en": "Stomach", "ar": "بطن", "emoji": "🤰", "img": "assets/images/stomach.png"},
    {"en": "Back", "ar": "ظهر", "emoji": "🚶‍♂️", "img": "assets/images/back.png"},
    {"en": "Legs", "ar": "ساقين", "emoji": "🦵", "img": "assets/images/legs.png"},
    {"en": "Knee", "ar": "ركبة", "emoji": "🏃‍♂️", "img": "assets/images/knee.png"},
    {"en": "Feet", "ar": "أقدام", "emoji": "👣", "img": "assets/images/feet.png"},
    {"en": "Toes", "ar": "أصابع القدم", "emoji": "🦶", "img": "assets/images/toes.png"},
  ];

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() async {
    await _tts.setLanguage("en-US");
    await _tts.setSpeechRate(0.35); 

    _tts.setCompletionHandler(() {
      setState(() {
        currentlyReading = null;
      });
    });
  }

  void _speak(String text) async {
    setState(() {
      currentlyReading = text;
    });
    await _tts.stop();
    await _tts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FA),
      appBar: AppBar(
        title: const Text("Body Vocabulary 🦴", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(15),
            width: double.infinity,
            color: Colors.blueAccent,
            child: const Text(
              "Tap on the emoji to hear the word!\nاضغط على الرمز لسماع الكلمة",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(12),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3, 
                childAspectRatio: 0.85,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemCount: bodyParts.length,
              itemBuilder: (context, index) {
                final item = bodyParts[index];
                bool isSpeaking = currentlyReading == item['en'];

                return GestureDetector(
                  onTap: () => _speak(item['en']!),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    decoration: BoxDecoration(
                      color: isSpeaking ? Colors.yellow[100] : Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: isSpeaking ? Colors.orange : Colors.blueAccent.withValues(alpha: 0.1),
                        width: 2,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.1),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // ✅ عرض الإيموجي بحجم كبير ليكون هو الأساس البصري
                        Expanded(
                          child: Center(
                            child: Text(
                              item['emoji']!,
                              style: const TextStyle(fontSize: 45),
                            ),
                          ),
                        ),
                        Text(
                          item['en']!,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: isSpeaking ? Colors.red : Colors.blueAccent,
                          ),
                        ),
                        Text(
                          item['ar']!,
                          style: const TextStyle(fontSize: 12, color: Colors.grey, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 10),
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

  @override
  void dispose() {
    _tts.stop();
    super.dispose();
  }
}