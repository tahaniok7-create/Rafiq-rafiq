import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

// ignore: camel_case_types
class HassanVocabulary3 extends StatefulWidget {
  const HassanVocabulary3({super.key});

  @override
  State<HassanVocabulary3> createState() => _HassanVocabulary3State();
}

class _HassanVocabulary3State extends State<HassanVocabulary3> {
  final FlutterTts _flutterTts = FlutterTts();

  // القائمة المحدثة مع الترجمة العربية
  final List<Map<String, dynamic>> _vocabularyList = [
    // tr
    {"word": "trousers", "prefix": "tr", "trans": "بنطال", "color": Colors.orange},
    {"word": "train", "prefix": "tr", "trans": "قطار", "color": Colors.orange},
    {"word": "tree", "prefix": "tr", "trans": "شجرة", "color": Colors.orange},
    {"word": "truck", "prefix": "tr", "trans": "شاحنة", "color": Colors.orange},
    {"word": "trash", "prefix": "tr", "trans": "نفايات", "color": Colors.orange},
    
    // dr
    {"word": "dress", "prefix": "dr", "trans": "فستان", "color": Colors.blue},
    {"word": "drink", "prefix": "dr", "trans": "يشرب", "color": Colors.blue},
    {"word": "drum", "prefix": "dr", "trans": "طبلة", "color": Colors.blue},
    {"word": "draw", "prefix": "dr", "trans": "يرسم", "color": Colors.blue},
    {"word": "dream", "prefix": "dr", "trans": "حلم", "color": Colors.blue},

    // bl
    {"word": "blue", "prefix": "bl", "trans": "أزرق", "color": Colors.lightBlue},
    {"word": "black", "prefix": "bl", "trans": "أسود", "color": Colors.lightBlue},
    {"word": "block", "prefix": "bl", "trans": "مكعب", "color": Colors.lightBlue},
    {"word": "blow", "prefix": "bl", "trans": "ينفخ", "color": Colors.lightBlue},
    {"word": "blanket", "prefix": "bl", "trans": "بطانية", "color": Colors.lightBlue},

    // br
    {"word": "brown", "prefix": "br", "trans": "بني", "color": Colors.brown},
    {"word": "bread", "prefix": "br", "trans": "خبز", "color": Colors.brown},
    {"word": "brush", "prefix": "br", "trans": "فرشاة", "color": Colors.brown},
    {"word": "bridge", "prefix": "br", "trans": "جسر", "color": Colors.brown},
    {"word": "bright", "prefix": "br", "trans": "لامع", "color": Colors.brown},

    // sh
    {"word": "shirt", "prefix": "sh", "trans": "قميص", "color": Colors.purple},
    {"word": "shoe", "prefix": "sh", "trans": "حذاء", "color": Colors.purple},
    {"word": "shop", "prefix": "sh", "trans": "متجر", "color": Colors.purple},
    {"word": "sheep", "prefix": "sh", "trans": "خروف", "color": Colors.purple},
    {"word": "shell", "prefix": "sh", "trans": "صدفة", "color": Colors.purple},

    // bu
    {"word": "bush", "prefix": "bu", "trans": "شجيرة", "color": Colors.green},
    {"word": "bus", "prefix": "bu", "trans": "حافلة", "color": Colors.green},
    {"word": "busy", "prefix": "bu", "trans": "مشغول", "color": Colors.green},
    {"word": "button", "prefix": "bu", "trans": "زر", "color": Colors.green},
    {"word": "butter", "prefix": "bu", "trans": "زبدة", "color": Colors.green},
  ];

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setPitch(1.1);
    _flutterTts.setSpeechRate(0.4);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Vocabulary Lab", style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 10),
            child: Text(
              "Tap to hear the sound 🔊",
              style: TextStyle(color: Colors.grey, fontSize: 14),
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 2.1, // تعديل الارتفاع لاستيعاب الترجمة
                mainAxisSpacing: 15,
                crossAxisSpacing: 15,
              ),
              itemCount: _vocabularyList.length,
              itemBuilder: (context, index) {
                final item = _vocabularyList[index];
                return InkWell(
                  onTap: () => _flutterTts.speak(item['word']),
                  borderRadius: BorderRadius.circular(15),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: item['color'].withOpacity(0.2), width: 1.5),
                      boxShadow: [
                        BoxShadow(
                          color: item['color'].withOpacity(0.05),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        )
                      ],
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        RichText(
                          text: TextSpan(
                            style: const TextStyle(fontSize: 20, fontFamily: 'Arial'),
                            children: [
                              TextSpan(
                                text: item['prefix'],
                                style: TextStyle(color: item['color'], fontWeight: FontWeight.bold),
                              ),
                              TextSpan(
                                text: item['word'].substring(item['prefix'].length),
                                style: const TextStyle(color: Colors.black, fontWeight: FontWeight.w500),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          item['trans'],
                          style: TextStyle(
                            color: Colors.grey.withOpacity(0.5), // الترجمة الباهتة
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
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
    _flutterTts.stop();
    super.dispose();
  }
}