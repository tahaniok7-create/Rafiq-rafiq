import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class NumbersHomeworkScreen extends StatefulWidget {
  const NumbersHomeworkScreen({super.key});

  @override
  State<NumbersHomeworkScreen> createState() => _NumbersHomeworkScreenState();
}

class _NumbersHomeworkScreenState extends State<NumbersHomeworkScreen> {
  final FlutterTts _tts = FlutterTts();
  
  // نستخدم Map لتخزين حالة تلوين كل رقم (هل تم الضغط عليه/تلوينه؟)
  // المفتاح سيكون "index_row_column" والقيمة true أو false
  final Map<String, bool> _coloredNumbers = {};

  final List<Map<String, dynamic>> _homeworkData = [
    {"num": "1", "word": "One", "dots": 1},
    {"num": "2", "word": "Two", "dots": 2},
    {"num": "3", "word": "Three", "dots": 3},
    {"num": "4", "word": "Four", "dots": 4},
    {"num": "5", "word": "Five", "dots": 5},
    {"num": "6", "word": "Six", "dots": 6},
    {"num": "7", "word": "Seven", "dots": 7},
    {"num": "8", "word": "Eight", "dots": 8},
    {"num": "9", "word": "Nine", "dots": 9},
    {"num": "10", "word": "Ten", "dots": 10},
  ];

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() async {
    await _tts.setLanguage("en-US");
    await _tts.setSpeechRate(0.4);
    // نطق العنوان عند الدخول
    Future.delayed(const Duration(milliseconds: 500), () {
      _speak("Unit One... Trace");
    });
  }

  void _speak(String text) async {
    await _tts.stop();
    await _tts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: GestureDetector(
          onTap: () => _speak("Unit One"),
          child: const Text("Unit 1", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold))
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const BackButton(color: Colors.black),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: GestureDetector(
              onTap: () => _speak("Trace"),
              child: const Text("Trace.", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _homeworkData.length,
              itemBuilder: (context, index) {
                return _buildHomeworkRow(index, _homeworkData[index]);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHomeworkRow(int rowIndex, Map<String, dynamic> data) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          // مربع النقاط مع النطق عند الضغط
          GestureDetector(
            onTap: () => _speak("Count the dots... ${data['dots']}"),
            child: Container(
              width: 70,
              height: 45,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black, width: 1.2),
              ),
              child: _buildDiceDots(data['dots']),
            ),
          ),
          const SizedBox(width: 15),
          // سطر الأرقام المنقطة
          Expanded(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: List.generate(8, (colIndex) {
                  String key = "${rowIndex}_$colIndex";
                  bool isColored = _coloredNumbers[key] ?? false;
                  
                  return _buildTracingNumber(data['num'], data['word'], key, isColored);
                }),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDiceDots(int count) {
    return Center(
      child: Wrap(
        spacing: 3,
        runSpacing: 3,
        alignment: WrapAlignment.center,
        children: List.generate(count, (index) {
          return Container(
            width: 7,
            height: 7,
            decoration: const BoxDecoration(color: Colors.black, shape: BoxShape.circle),
          );
        }),
      ),
    );
  }

  Widget _buildTracingNumber(String num, String word, String key, bool isColored) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _coloredNumbers[key] = true; // تلوين الرقم عند الضغط
        });
        _speak(word); // نطق الرقم
      },
      child: Container(
        margin: const EdgeInsets.only(right: 12),
        padding: const EdgeInsets.only(bottom: 2),
        decoration: const BoxDecoration(
          border: Border(bottom: BorderSide(color: Colors.black45, width: 1))
        ),
        child: Text(
          num,
          style: TextStyle(
            fontSize: 32,
            fontFamily: 'monospace',
            // إذا ضغط الطفل يتلون بالأحمر، وإذا لم يضغط يبقى رمادي منقط
            color: isColored ? Colors.red : Colors.grey.withValues(alpha: 0.1),
            fontWeight: isColored ? FontWeight.bold : FontWeight.w100,
          ),
        ),
      ),
    );
  }
}