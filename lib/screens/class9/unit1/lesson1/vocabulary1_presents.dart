import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class Vocabulary1Presents extends StatefulWidget {
  const Vocabulary1Presents({super.key});

  @override
  State<Vocabulary1Presents> createState() => _Vocabulary1PresentsState();
}

class _Vocabulary1PresentsState extends State<Vocabulary1Presents> {
  final FlutterTts flutterTts = FlutterTts();
  String _currentlySpeakingText = "";

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() async {
    await flutterTts.setLanguage("en-US");
    await flutterTts.setSpeechRate(0.4);
    flutterTts.setStartHandler(() {
      setState(() {});
    });
    flutterTts.setCompletionHandler(() {
      setState(() {
        _currentlySpeakingText = "";
      });
    });
  }

  Future<void> _speak(String text) async {
    setState(() {
      _currentlySpeakingText = text;
    });
    await flutterTts.speak(text);
  }

  // البيانات: القوائم المطلوبة
  final Map<String, List<Map<String, String>>> vocabularyData = {
    "Clothes (ملابس)": [
      {"en": "Shirt", "ar": "قميص"}, {"en": "Trousers", "ar": "بنطلون"}, {"en": "Dress", "ar": "فستان"}, {"en": "Skirt", "ar": "تنورة"},
      {"en": "Jacket", "ar": "جاكيت"}, {"en": "Coat", "ar": "معطف"}, {"en": "Sweater", "ar": "سترة صوفية"}, {"en": "T-shirt", "ar": "قميص صيفي"},
      {"en": "Suit", "ar": "بدلة"}, {"en": "Scarf", "ar": "وشاح"}, {"en": "Gloves", "ar": "قفازات"}, {"en": "Hat", "ar": "قبعة"},
      {"en": "Socks", "ar": "جوارب"}, {"en": "Shoes", "ar": "أحذية"}, {"en": "Boots", "ar": "جزمة"}, {"en": "Pyjamas", "ar": "بجامة"},
      {"en": "Blouse", "ar": "بلوزة"}, {"en": "Belt", "ar": "حزام"}, {"en": "Tie", "ar": "ربطة عنق"}, {"en": "Abaya", "ar": "عباية"},
    ],
    "Jewellery (مجوهرات)": [
      {"en": "Ring", "ar": "خاتم"}, {"en": "Necklace", "ar": "قلادة"}, {"en": "Earrings", "ar": "أقراط"}, {"en": "Bracelet", "ar": "سوار"},
      {"en": "Watch", "ar": "ساعة يد"}, {"en": "Brooch", "ar": "دبوس صدر"}, {"en": "Gold", "ar": "ذهب"}, {"en": "Silver", "ar": "فضة"},
      {"en": "Diamond", "ar": "ألماس"}, {"en": "Pearl", "ar": "لؤلؤ"}, {"en": "Gemstone", "ar": "حجر كريم"}, {"en": "Chain", "ar": "سلسلة"},
      {"en": "Anklet", "ar": "خلخال"}, {"en": "Bangle", "ar": "سوار صلب"}, {"en": "Jewel box", "ar": "صندوق مجوهرات"}, {"en": "Pendant", "ar": "مدلاة"},
      {"en": "Cufflinks", "ar": "أزرار أكمام"}, {"en": "Platinum", "ar": "بلاتين"}, {"en": "Locket", "ar": "قلادة بصورة"}, {"en": "Tiara", "ar": "تاج صغير"},
    ],
    "Toys (ألعاب)": [
      {"en": "Doll", "ar": "دمية"}, {"en": "Teddy bear", "ar": "دب محشو"}, {"en": "Car", "ar": "سيارة لعبة"}, {"en": "Train", "ar": "قطار لعبة"},
      {"en": "Ball", "ar": "كرة"}, {"en": "Puzzle", "ar": "لغاز/تركيب"}, {"en": "Chess", "ar": "شطرنج"}, {"en": "Video game", "ar": "لعبة فيديو"},
      {"en": "Robot", "ar": "رجل آلي"}, {"en": "Kite", "ar": "طائرة ورقية"}, {"en": "Blocks", "ar": "مكعبات"}, {"en": "Balloon", "ar": "بالون"},
      {"en": "Bicycle", "ar": "دراجة"}, {"en": "Skateboard", "ar": "لوح تزلج"}, {"en": "Slide", "ar": "زحليقة"}, {"en": "Swing", "ar": "أرجوحة"},
      {"en": "Cards", "ar": "أوراق لعب"}, {"en": "Marble", "ar": "رغام (برجت)"}, {"en": "Yo-yo", "ar": "يويو"}, {"en": "Drums", "ar": "طبول لعبة"},
    ],
    "Others (أشياء أخرى)": [
      {"en": "Book", "ar": "كتاب"}, {"en": "Camera", "ar": "كاميرا"}, {"en": "Mobile phone", "ar": "هاتف"}, {"en": "Wallet", "ar": "محفظة"},
      {"en": "Perfume", "ar": "عطر"}, {"en": "Pen", "ar": "قلم"}, {"en": "Bag", "ar": "حقيبة"}, {"en": "Glasses", "ar": "نظارات"},
      {"en": "Keyring", "ar": "ميدالية مفاتيح"}, {"en": "Calculator", "ar": "آلة حاسبة"},
    ],
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text("Unit 1 Vocabulary", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.blue.shade900,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: vocabularyData.entries.map((entry) => _buildCategorySection(entry.key, entry.value)).toList(),
      ),
    );
  }

  Widget _buildCategorySection(String title, List<Map<String, String>> words) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 8),
          child: Text(
            title,
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.blue.shade900, decoration: TextDecoration.underline),
          ),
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
          itemCount: words.length,
          itemBuilder: (context, index) {
            final word = words[index];
            final bool isSpeaking = _currentlySpeakingText == word['en'];

            return GestureDetector(
              onTap: () => _speak(word['en']!),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                decoration: BoxDecoration(
                  color: isSpeaking ? Colors.red.shade100 : Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: isSpeaking ? Colors.red : Colors.blue.shade100),
                  boxShadow: [
                    BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 5, offset: const Offset(0, 2))
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.volume_up, size: 18, color: Colors.blue),
                    const SizedBox(width: 8),
                    Flexible(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            word['en']!,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: isSpeaking ? Colors.red : Colors.black87,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                          Text(
                            word['ar']!,
                            style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                          ),
                        ],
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

  @override
  void dispose() {
    flutterTts.stop();
    super.dispose();
  }
}
