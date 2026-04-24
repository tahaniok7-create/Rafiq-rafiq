import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class ParkLesson5 extends StatefulWidget {
  const ParkLesson5({super.key});

  @override
  State<ParkLesson5> createState() => _ParkLesson5State();
}

class _ParkLesson5State extends State<ParkLesson5> {
  final FlutterTts _flutterTts = FlutterTts();
  int? _highlightedIndex; // لتحديد السطر الذي يتم قراءته حالياً

  // محتوى الحوار من الصورة الثانية
  final List<Map<String, String>> _dialogue = [
    {"speaker": "Tom:", "text": "Let's go to the park."},
    {"speaker": "Anne:", "text": "No. We went to the park yesterday. Let's watch TV."},
    {"speaker": "Tom:", "text": "No. We watched TV last night. I know. Let's listen to my cassettes."},
    {"speaker": "Anne:", "text": "No. We listened to your cassettes yesterday."},
    {"speaker": "Tom:", "text": "Let's play a game."},
    {"speaker": "Anne:", "text": "No. Let's do our homework."},
    {"speaker": "Tom:", "text": "We did our homework yesterday and the day before and the day before . . ."},
    {"speaker": "Anne:", "text": "Let's do our homework."},
    {"speaker": "Tom:", "text": "OK. Let's do our homework."},
  ];

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setPitch(1.0);
    _flutterTts.setSpeechRate(0.4); // سرعة هادئة تناسب الطلاب

    _flutterTts.setCompletionHandler(() {
      setState(() {
        _highlightedIndex = null;
      });
    });
  }

  Future<void> _speak(String text, int index) async {
    await _flutterTts.stop();
    setState(() {
      _highlightedIndex = index;
    });
    await _flutterTts.speak(text);
  }

  @override
  void dispose() {
    _flutterTts.stop(); // إيقاف القراءة فور الخروج من الصفحة
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Unit 8 - Lesson 5", style: TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xFF0F172A),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: [
            const SizedBox(height: 10),
            // ترويسة الدرس كما في الصورة
            const Text("8.6  8.7   📖 Read aloud.", style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold)),
            const Text(
              "Let's go to the park",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black87),
            ),
            const SizedBox(height: 20),
            
            // الصورة العلوية المحدثة لأيقونة شخصين
            _buildIllustration(Icons.people_rounded, Colors.blueGrey),

            const SizedBox(height: 20),

            // قائمة الحوار التفاعلية
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _dialogue.length,
                itemBuilder: (context, index) {
                  bool isHighlighted = _highlightedIndex == index;
                  return GestureDetector(
                    onTap: () => _speak(_dialogue[index]['text']!, index),
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: isHighlighted ? Colors.yellow.withOpacity(0.3) : Colors.transparent,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _dialogue[index]['speaker']!,
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.brown),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              _dialogue[index]['text']!,
                              style: TextStyle(
                                fontSize: 18,
                                color: isHighlighted ? Colors.blue.shade900 : Colors.black,
                                height: 1.4,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 30),
            
            // الصور السفلية التعبيرية
            _buildBottomSection(),
            
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildIllustration(IconData icon, Color color) {
    return Container(
      height: 150,
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 40),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      // تم تغيير الأيقونة هنا لتصبح Icons.people_rounded
      child: Icon(icon, size: 80, color: color),
    );
  }

  Widget _buildBottomSection() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
             Icon(Icons.menu_book_rounded, size: 60, color: Colors.blue.shade300),
             Icon(Icons.sentiment_dissatisfied_rounded, size: 60, color: Colors.red.shade300),
          ],
        ),
        const Padding(
          padding: EdgeInsets.all(20.0),
          child: Text(
            "Click on any sentence to hear it!",
            style: TextStyle(fontStyle: FontStyle.italic, color: Colors.grey),
          ),
        )
      ],
    );
  }
}