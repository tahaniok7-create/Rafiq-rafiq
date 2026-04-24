import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class FirstVocabulary2 extends StatefulWidget {
  const FirstVocabulary2({super.key});

  @override
  State<FirstVocabulary2> createState() => _FirstVocabulary2State();
}

class _FirstVocabulary2State extends State<FirstVocabulary2> {
  final FlutterTts _flutterTts = FlutterTts();
  String? _activeWord;

  // قائمة الـ 20 كلمة مع الأرقام الترتيبية وملاحظات تعليمية
  final List<Map<String, String>> _vocabularyList = [
    {"num": "1st", "word": "First", "note": "The very beginning"},
    {"num": "2nd", "word": "Second", "note": "Number two in order"},
    {"num": "3rd", "word": "Third", "note": "Number three in order"},
    {"num": "4th", "word": "Fourth", "note": "Regular: four + th"},
    {"num": "5th", "word": "Fifth", "note": "Spelling change: five ➔ fif + th"},
    {"num": "6th", "word": "Sixth", "note": "Regular: six + th"},
    {"num": "7th", "word": "Seventh", "note": "Regular: seven + th"},
    {"num": "8th", "word": "Eighth", "note": "Only add 'h' (eight already has 't')"},
    {"num": "9th", "word": "Ninth", "note": "Drop the 'e': nine ➔ nin + th"},
    {"num": "10th", "word": "Tenth", "note": "Regular: ten + th"},
    {"num": "11th", "word": "Eleventh", "note": "Regular: eleven + th"},
    {"num": "12th", "word": "Twelfth", "note": "Change 've' to 'f': twelve ➔ twelf + th"},
    {"num": "13th", "word": "Thirteenth", "note": "Regular: thirteen + th"},
    {"num": "14th", "word": "Fourteenth", "note": "Regular: fourteen + th"},
    {"num": "15th", "word": "Fifteenth", "note": "Regular: fifteen + th"},
    {"num": "16th", "word": "Sixteenth", "note": "Regular: sixteen + th"},
    {"num": "17th", "word": "Seventeenth", "note": "Regular: seventeen + th"},
    {"num": "18th", "word": "Eighteenth", "note": "Regular: eighteen + th"},
    {"num": "19th", "word": "Nineteenth", "note": "Regular: nineteen + th"},
    {"num": "20th", "word": "Twentieth", "note": "Change 'y' to 'ie': twenty ➔ twentish"},
  ];

  Future<void> _speak(String text) async {
    setState(() => _activeWord = text);
    await _flutterTts.setLanguage("en-US");
    await _flutterTts.setSpeechRate(0.4);
    await _flutterTts.speak(text);
    
    Future.delayed(const Duration(seconds: 1), () {
      if (mounted) setState(() => _activeWord = null);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: const Text("Ordinal Numbers (1-20)"),
        backgroundColor: const Color(0xFFFD9644),
        elevation: 0,
        centerTitle: true,
      ),
      body: Column(
        children: [
          _buildHeader(),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              itemCount: _vocabularyList.length,
              physics: const BouncingScrollPhysics(),
              itemBuilder: (context, index) {
                final item = _vocabularyList[index];
                bool isActive = _activeWord == item['word'];

                return AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.only(bottom: 12),
                  decoration: BoxDecoration(
                    color: isActive ? Colors.orange.shade50 : Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(
                      color: isActive ? Colors.orange : Colors.grey.shade200,
                      width: 1.5,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.03),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      )
                    ],
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
                    leading: CircleAvatar(
                      backgroundColor: isActive ? Colors.orange : const Color(0xFFFD9644).withOpacity(0.1),
                      child: Text(
                        item['num']!,
                        style: TextStyle(
                          color: isActive ? Colors.white : const Color(0xFFFD9644),
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                    ),
                    title: Text(
                      item['word']!,
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                        color: isActive ? Colors.orange.shade900 : const Color(0xFF2D3436),
                      ),
                    ),
                    subtitle: Text(
                      item['note']!,
                      style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
                    ),
                    trailing: Icon(
                      Icons.volume_up_rounded,
                      color: isActive ? Colors.orange : Colors.grey.shade400,
                    ),
                    onTap: () => _speak(item['word']!),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 10, 20, 25),
      decoration: const BoxDecoration(
        color: Color(0xFFFD9644),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "The Power of Order! 🏆",
            style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 5),
          Text(
            "Listen to the numbers from 1st to 20th.",
            style: TextStyle(color: Colors.white70, fontSize: 14),
          ),
        ],
      ),
    );
  }
}