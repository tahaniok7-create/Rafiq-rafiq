import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class GreetingsLessonScreen extends StatefulWidget {
  const GreetingsLessonScreen({super.key});

  @override
  State<GreetingsLessonScreen> createState() => _GreetingsLessonScreenState();
}

class _GreetingsLessonScreenState extends State<GreetingsLessonScreen> {
  final FlutterTts flutterTts = FlutterTts();
  String currentlySpeaking = ""; 

  @override
  void initState() {
    super.initState();
    _initTts();
    // نطق العنوان والتعليمات فور تشغيل الصفحة
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _speakSequence();
    });
  }

  void _initTts() {
    flutterTts.setLanguage("en-US");
    flutterTts.setPitch(1.1);
    flutterTts.setProgressHandler((String text, int start, int end, String word) {
      setState(() {
        currentlySpeaking = word.replaceAll(RegExp(r'[^\w]'), '').toLowerCase();
      });
    });
    flutterTts.setCompletionHandler(() {
      setState(() {
        currentlySpeaking = "";
      });
    });
  }

  Future<void> _speak(String text) async {
    await flutterTts.speak(text);
  }

  // دالة لنطق العنوان ثم التعليمات بشكل متتالي
  void _speakSequence() async {
    await _speak("Unit 2 Greetings");
    await Future.delayed(const Duration(seconds: 2));
    await _speak("Look listen and answer");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        // تعديل: إضافة GestureDetector لنطق اسم الوحدة في الأعلى
        title: GestureDetector(
          onTap: () => _speak("Unit 2 Greetings"),
          child: _buildCustomText("Unit 2 Greetings", fontSize: 20, isBold: true),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // تعديل: إضافة GestureDetector لنطق التعليمات وتلوينها
            GestureDetector(
              onTap: () => _speak("Look listen and answer"),
              child: Padding(
                padding: const EdgeInsets.only(bottom: 20),
                child: _buildCustomText("2.1 Look, listen and answer.", 
                    fontSize: 18, isBold: true, defaultColor: Colors.blueGrey),
              ),
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildCharacterItem("Anna", "Hello.", "https://cdn-icons-png.flaticon.com/512/4086/4086679.png"),
                _buildCharacterItem("Tom", "Hello.", "https://cdn-icons-png.flaticon.com/512/4086/4086600.png"),
              ],
            ),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildCharacterItem("Teacher", "Good morning.", "https://cdn-icons-png.flaticon.com/512/3429/3429433.png"),
                _buildCharacterItem("Teacher", "Good morning.", "https://cdn-icons-png.flaticon.com/512/3429/3429508.png"),
              ],
            ),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildCharacterItem("Anna", "Goodbye.", "https://cdn-icons-png.flaticon.com/512/4086/4086679.png"),
                _buildCharacterItem("Tom", "'Bye.", "https://cdn-icons-png.flaticon.com/512/4086/4086600.png"),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // الدالة المسؤولة عن تقسيم النص وتلوين الكلمات
  Widget _buildCustomText(String fullText, {double fontSize = 16, bool isBold = false, Color defaultColor = Colors.black}) {
    List<String> words = fullText.split(" ");
    return Wrap(
      alignment: WrapAlignment.center,
      children: words.map((word) {
        String cleanWord = word.replaceAll(RegExp(r'[^\w]'), '').toLowerCase();
        bool isBeingRead = currentlySpeaking == cleanWord;

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 2),
          child: Text(
            word,
            style: TextStyle(
              fontSize: fontSize,
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
              color: isBeingRead ? Colors.red : defaultColor,
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildCharacterItem(String name, String speech, String imgUrl) {
    return Column(
      children: [
        Container(
          width: 120,
          height: 120,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade200, width: 2),
            borderRadius: BorderRadius.circular(15),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(13),
            child: Image.network(
              imgUrl,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) => const Icon(Icons.person, size: 50),
            ),
          ),
        ),
        const SizedBox(height: 10),
        GestureDetector(
          onTap: () => _speak(name),
          child: _buildCustomText(name, fontSize: 16, defaultColor: Colors.grey.shade700),
        ),
        const SizedBox(height: 5),
        GestureDetector(
          onTap: () => _speak(speech),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: _buildCustomText(speech, fontSize: 20, isBold: true),
          ),
        ),
      ],
    );
  }
}