import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class Vocabulary6What extends StatefulWidget {
  const Vocabulary6What({super.key});

  @override
  State<Vocabulary6What> createState() => _Vocabulary6WhatState();
}

class _Vocabulary6WhatState extends State<Vocabulary6What> {
  final FlutterTts _tts = FlutterTts();
  final Set<int> _revealedAnswers = {};
  
  int? _currentSpeakingIndex;
  int _startOffset = 0;
  int _endOffset = 0;
  bool _isSpeakingAnswer = false; // تتبع إذا كان الناطق يقرأ الإجابة أم اللغز

  final List<Map<String, String>> _riddles = [
    {"riddle": "I am the king of the jungle. I have got a big head and I can run fast. Who am I?", "answer": "Lion", "emoji": "🦁", "translation": "الأسد", "color": "0xFFE67E22"},
    {"riddle": "I am very big. I have got a long trunk and big ears. I can't jump. Who am I?", "answer": "Elephant", "emoji": "🐘", "translation": "الفيل", "color": "0xFF3498DB"},
    {"riddle": "I am very tall. I have got a very long neck to eat leaves. Who am I?", "answer": "Giraffe", "emoji": "🦒", "translation": "الزرافة", "color": "0xFFF1C40F"},
    {"riddle": "I haven't got any legs or arms. I can slide and climb trees. Who am I?", "answer": "Snake", "emoji": "🐍", "translation": "الثعبان", "color": "0xFF2ECC71"},
    {"riddle": "I am a night bird. I have got big eyes to see in the dark. Who am I?", "answer": "Owl", "emoji": "🦉", "translation": "البومة", "color": "0xFF9B59B6"},
    {"riddle": "I can fly very high and fast. I have got sharp eyes. Who am I?", "answer": "Falcon", "emoji": "🦅", "translation": "الصقر", "color": "0xFF7F8C8D"},
    {"riddle": "I am strong and heavy. I have got a horn on my nose. Who am I?", "answer": "Rhino", "emoji": "🦏", "translation": "وحيد القرن", "color": "0xFF95A5A6"},
    {"riddle": "I am the fastest land animal. I have got spots on my body. Who am I?", "answer": "Cheetah", "emoji": "🐆", "translation": "الفهد", "color": "0xFFD35400"},
    {"riddle": "I am a big bird with long legs. I can run but I can't fly. Who am I?", "answer": "Ostrich", "emoji": "🐦", "translation": "النعامة", "color": "0xFFE74C3C"},
    {"riddle": "I have got small wings. I can't fly, but I can swim in the ice. Who am I?", "answer": "Penguin", "emoji": "🐧", "translation": "البطريق", "color": "0xFF34495E"},
    {"riddle": "I am the biggest animal in the sea. I can dive deep. Who am I?", "answer": "Whale", "emoji": "🐋", "translation": "الحوت", "color": "0xFF2980B9"},
    {"riddle": "I am a scary fish. I have got many sharp teeth. Who am I?", "answer": "Shark", "emoji": "🦈", "translation": "سمك القرش", "color": "0xFF16A085"},
    {"riddle": "I can fly at night, but I am not a bird. Who am I?", "answer": "Bat", "emoji": "🦇", "translation": "الخفاش", "color": "0xFF2C3E50"},
    {"riddle": "I am beautiful. I have got thin legs and I can jump high. Who am I?", "answer": "Deer", "emoji": "🦌", "translation": "الغزال", "color": "0xFF8E44AD"},
    {"riddle": "I can climb rocks and mountains. I have got horns. Who am I?", "answer": "Goat", "emoji": "🐐", "translation": "الماعز", "color": "0xFFC0392B"},
    {"riddle": "I have got 4 legs and I give you milk. Who am I?", "answer": "Cow", "emoji": "🐄", "translation": "البقرة", "color": "0xFF1ABC9C"},
  ];

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    _tts.setLanguage("en-US");
    _tts.setSpeechRate(0.4);

    _tts.setProgressHandler((String text, int start, int end, String word) {
      if (!_isSpeakingAnswer) { // لا نلون الكلمات إذا كنا ننطق الإجابة فقط
        setState(() {
          _startOffset = start;
          _endOffset = end;
        });
      }
    });

    _tts.setCompletionHandler(() {
      setState(() {
        _currentSpeakingIndex = null;
        _startOffset = 0;
        _endOffset = 0;
        _isSpeakingAnswer = false;
      });
    });
  }

  void _speakText(int index, String text, bool isAnswer) async {
    await _tts.stop();
    setState(() {
      _currentSpeakingIndex = index;
      _isSpeakingAnswer = isAnswer;
      if (!isAnswer) {
        _startOffset = 0;
        _endOffset = 0;
      }
    });
    await _tts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FC),
      appBar: AppBar(
        title: const Text("Animal Riddles Description 🐾", style: TextStyle(fontWeight: FontWeight.bold)),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(colors: [Colors.orange, Colors.deepOrange]),
          ),
        ),
        foregroundColor: Colors.white,
        centerTitle: true,
        elevation: 5,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _riddles.length,
        itemBuilder: (context, index) {
          final item = _riddles[index];
          bool isRevealed = _revealedAnswers.contains(index);
          bool isSpeakingRiddle = _currentSpeakingIndex == index && !_isSpeakingAnswer;
          Color animalColor = Color(int.parse(item['color']!));

          return AnimatedContainer(
            duration: const Duration(milliseconds: 400),
            margin: const EdgeInsets.only(bottom: 20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(25),
              boxShadow: [
                BoxShadow(color: animalColor.withOpacity(0.2), blurRadius: 15, offset: const Offset(0, 8))
              ],
              border: Border.all(
                color: isSpeakingRiddle ? Colors.red : animalColor.withOpacity(0.3),
                width: 2
              ),
            ),
            child: Column(
              children: [
                // الجزء الخاص باللغز
                InkWell(
                  onTap: () {
                    if (!isRevealed) setState(() => _revealedAnswers.add(index));
                    _speakText(index, item['riddle']!, false);
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(children: _buildTextSpans(item['riddle']!, isSpeakingRiddle)),
                    ),
                  ),
                ),
                
                if (isRevealed) ...[
                  const Divider(indent: 30, endIndent: 30, height: 1),
                  // الجزء الخاص بالإجابة
                  InkWell(
                    onTap: () => _speakText(index, item['answer']!, true),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
                      decoration: BoxDecoration(
                        color: animalColor.withOpacity(0.05),
                        borderRadius: const BorderRadius.only(bottomLeft: Radius.circular(25), bottomRight: Radius.circular(25)),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(item['emoji']!, style: const TextStyle(fontSize: 45)),
                          const SizedBox(width: 20),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item['answer']!,
                                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900 , color: animalColor),
                                ),
                                Text(
                                  item['translation']!,
                                  style: const TextStyle(fontSize: 18, color: Colors.blueGrey, fontWeight: FontWeight.w500),
                                ),
                              ],
                            ),
                          ),
                          Icon(Icons.play_circle_fill, color: animalColor, size: 40),
                        ],
                      ),
                    ),
                  ),
                ] else ...[
                  Padding(
                    padding: const EdgeInsets.only(bottom: 15),
                    child: Text(
                      "Tap to Solve ✨",
                      style: TextStyle(color: animalColor, fontWeight: FontWeight.bold, letterSpacing: 1.2),
                    ),
                  ),
                ]
              ],
            ),
          );
        },
      ),
    );
  }

  List<TextSpan> _buildTextSpans(String text, bool isSpeaking) {
    if (!isSpeaking) {
      return [TextSpan(text: text, style: const TextStyle(color: Colors.black87, fontSize: 17, height: 1.5, fontWeight: FontWeight.w500))];
    }
    return [
      TextSpan(text: text.substring(0, _startOffset), style: const TextStyle(color: Colors.black87, fontSize: 17, height: 1.5)),
      TextSpan(
        text: text.substring(_startOffset, _endOffset),
        style: const TextStyle(color: Colors.red, fontSize: 20, fontWeight: FontWeight.bold, backgroundColor: Colors.yellowAccent),
      ),
      TextSpan(text: text.substring(_endOffset), style: const TextStyle(color: Colors.black87, fontSize: 17, height: 1.5)),
    ];
  }

  @override
  void dispose() {
    _tts.stop();
    super.dispose();
  }
}