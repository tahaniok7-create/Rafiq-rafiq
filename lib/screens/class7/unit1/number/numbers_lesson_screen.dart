import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class NumbersLessonScreen extends StatefulWidget {
  const NumbersLessonScreen({super.key});

  @override
  State<NumbersLessonScreen> createState() => _NumbersLessonScreenState();
}

class _NumbersLessonScreenState extends State<NumbersLessonScreen> {
  final FlutterTts _tts = FlutterTts();

  final List<Map<String, String>> _numbersData = [
    {"dots": "•", "num": "1", "word": "One"},
    {"dots": "• •", "num": "2", "word": "Two"},
    {"dots": "• • •", "num": "3", "word": "Three"},
    {"dots": "• •\n• •", "num": "4", "word": "Four"},
    {"dots": "• •\n • \n• •", "num": "5", "word": "Five"},
    {"dots": "• • •\n• • •", "num": "6", "word": "Six"},
    {"dots": "• • • •\n• • •", "num": "7", "word": "Seven"},
    {"dots": "• • • •\n• • • •", "num": "8", "word": "Eight"},
    {"dots": "• • •\n• • •\n• • •", "num": "9", "word": "Nine"},
    {"dots": "• • •\n• • •\n• • • •", "num": "10", "word": "Ten"},
  ];

  void _speak(String text) async {
    await _tts.stop();
    await _tts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF5F5),
      appBar: AppBar(title: const Text("Numbers Lesson"), backgroundColor: Colors.pink[100]),
      body: SafeArea(
        child: Column(
          children: [
            InkWell(
              onTap: () => _speak("Numbers"),
              child: const Padding(
                padding: EdgeInsets.all(20),
                child: Text("Numbers", style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
              ),
            ),
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.all(15),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 1.6, // لجعل المحتوى داخل الشاشة
                  crossAxisSpacing: 15,
                  mainAxisSpacing: 15,
                ),
                itemCount: _numbersData.length,
                itemBuilder: (context, index) {
                  var item = _numbersData[index];
                  return GestureDetector(
                    onTap: () => _speak(item['word']!),
                    child: Card(
                      elevation: 4,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                      child: Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Container(
                              decoration: BoxDecoration(color: Colors.black, borderRadius: BorderRadius.circular(12)),
                              child: Center(
                                child: Text(item['dots']!, style: const TextStyle(color: Colors.white, fontSize: 18)),
                              ),
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Center(
                              child: Text(item['num']!, style: const TextStyle(fontSize: 35, fontWeight: FontWeight.bold)),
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
      ),
    );
  }
}