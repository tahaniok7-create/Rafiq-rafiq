import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class WhatVocabulary4 extends StatefulWidget {
  const WhatVocabulary4({super.key});

  @override
  State<WhatVocabulary4> createState() => _WhatVocabulary4State();
}

class _WhatVocabulary4State extends State<WhatVocabulary4> {
  final FlutterTts _flutterTts = FlutterTts();
  int? _selectedIndex;

  // قائمة الأفعال مع الترجمة والقاعدة
  final List<Map<String, String>> _verbs = [
    // +s
    {"base": "play", "added": "plays", "translation": "يلعب", "rule": "+s"},
    {"base": "come", "added": "comes", "translation": "يأتي", "rule": "+s"},
    {"base": "get", "added": "gets", "translation": "يحصل", "rule": "+s"},
    {"base": "read", "added": "reads", "translation": "يقرأ", "rule": "+s"},
    {"base": "write", "added": "writes", "translation": "يكتب", "rule": "+s"},
    {"base": "eat", "added": "eats", "translation": "يأكل", "rule": "+s"},
    {"base": "drink", "added": "drinks", "translation": "يشرب", "rule": "+s"},
    {"base": "sleep", "added": "sleeps", "translation": "ينام", "rule": "+s"},
    {"base": "run", "added": "runs", "translation": "يجري", "rule": "+s"},
    {"base": "work", "added": "works", "translation": "يعمل", "rule": "+s"},
    {"base": "help", "added": "helps", "translation": "يساعد", "rule": "+s"},
    {"base": "speak", "added": "speaks", "translation": "يتحدث", "rule": "+s"},
    
    // +es
    {"base": "go", "added": "goes", "translation": "يذهب", "rule": "+es"},
    {"base": "do", "added": "does", "translation": "يفعل", "rule": "+es"},
    {"base": "watch", "added": "watches", "translation": "يشاهد", "rule": "+es"},
    {"base": "wash", "added": "washes", "translation": "يغسل", "rule": "+es"},
    {"base": "brush", "added": "brushes", "translation": "ينظف", "rule": "+es"},
    {"base": "fix", "added": "fixes", "translation": "يصلح", "rule": "+es"},
    {"base": "mix", "added": "mixes", "translation": "يخلط", "rule": "+es"},
    {"base": "finish", "added": "finishes", "translation": "ينهي", "rule": "+es"},
    {"base": "catch", "added": "catches", "translation": "يمسك", "rule": "+es"},
    {"base": "miss", "added": "misses", "translation": "يشتاق", "rule": "+es"},

    // +ies
    {"base": "study", "added": "studies", "translation": "يدرس", "rule": "+ies"},
    {"base": "cry", "added": "cries", "translation": "يبكي", "rule": "+ies"},
    {"base": "fly", "added": "flies", "translation": "يطير", "rule": "+ies"},
    {"base": "try", "added": "tries", "translation": "يحاول", "rule": "+ies"},
    {"base": "copy", "added": "copies", "translation": "ينسخ", "rule": "+ies"},
    {"base": "carry", "added": "carries", "translation": "يحمل", "rule": "+ies"},
    {"base": "marry", "added": "marries", "translation": "يتزوج", "rule": "+ies"},
    {"base": "hurry", "added": "hurries", "translation": "يسرع", "rule": "+ies"},
  ];

  Future<void> _speak(String text) async {
    await _flutterTts.setLanguage("en-US");
    await _flutterTts.setPitch(1.0);
    await _flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: const Text("Verb Rules (s/es/ies)", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.teal,
        centerTitle: true,
        elevation: 0,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(12),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3, // 👈 تم التغيير إلى 3 مربعات في الصف
          childAspectRatio: 0.85, // 👈 تعديل الطول ليناسب المحتوى الجديد
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
        ),
        itemCount: _verbs.length,
        itemBuilder: (context, index) {
          bool isSelected = _selectedIndex == index;
          return GestureDetector(
            onTap: () {
              setState(() { _selectedIndex = index; });
              _speak(_verbs[index]['added']!);
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              decoration: BoxDecoration(
                color: isSelected ? Colors.teal.shade400 : Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 4, offset: const Offset(0, 2))
                ],
                border: Border.all(
                  color: isSelected ? Colors.teal : Colors.grey.shade200,
                  width: 1.5,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    _verbs[index]['base']!,
                    style: TextStyle(
                      fontSize: 11,
                      color: isSelected ? Colors.white70 : Colors.grey.shade500,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    _verbs[index]['added']!,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: isSelected ? Colors.white : Colors.teal.shade800,
                    ),
                  ),
                  const SizedBox(height: 4),
                  // الترجمة بلون باهت
                  Text(
                    _verbs[index]['translation']!,
                    style: TextStyle(
                      fontSize: 12,
                      color: isSelected ? Colors.white60 : Colors.grey.shade400,
                      fontFamily: 'Arial', // تأكد من دعم العربية في تطبيقك
                    ),
                  ),
                  const SizedBox(height: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                    decoration: BoxDecoration(
                      color: isSelected ? Colors.white24 : Colors.teal.shade50,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      _verbs[index]['rule']!,
                      style: TextStyle(
                        fontSize: 9,
                        fontWeight: FontWeight.bold,
                        color: isSelected ? Colors.white : Colors.teal.shade600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  @override
  void dispose() {
    _flutterTts.stop();
    super.dispose();
  }
}