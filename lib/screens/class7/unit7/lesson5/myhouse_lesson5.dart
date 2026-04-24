import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class MyHouseLesson5 extends StatefulWidget {
  const MyHouseLesson5({super.key});

  @override
  State<MyHouseLesson5> createState() => _MyHouseLesson5State();
}

class _MyHouseLesson5State extends State<MyHouseLesson5> {
  final FlutterTts _flutterTts = FlutterTts();
  
  // متغيرات التحكم في تلوين الكلمات
  String? _currentlySpeakingId;
  int? _start, _end;

  // نص الأغنية كما في الصورة
  final String songText = "I live in a house\nin London town.\nMy house has six rooms,\nsome up, some down.\nThree bedrooms, a bathroom,\nsome stairs and a hall,\na living room, kitchen,\nI think that's all.";

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.4); // سرعة هادئة لتناسب الطلاب

    // معالج تتبع الكلمات للتلوين
    _flutterTts.setProgressHandler((String text, int start, int end, String word) {
      setState(() {
        _start = start;
        _end = end;
      });
    });

    // عند الانتهاء من القراءة
    _flutterTts.setCompletionHandler(() {
      setState(() {
        _currentlySpeakingId = null;
        _start = null;
        _end = null;
      });
    });
  }

  Future<void> _speak(String id, String text) async {
    if (_currentlySpeakingId == id) {
      await _flutterTts.stop();
      setState(() => _currentlySpeakingId = null);
    } else {
      await _flutterTts.stop();
      setState(() => _currentlySpeakingId = id);
      await _flutterTts.speak(text);
    }
  }

  // دالة بناء النص الملون (كلمة بكلمة)
  Widget _buildHighlightedText(String id, String text) {
    if (_currentlySpeakingId != id || _start == null || _end == null) {
      return Text(
        text,
        style: const TextStyle(fontSize: 22, color: Colors.black, height: 1.6, fontWeight: FontWeight.w500),
      );
    }

    return RichText(
      text: TextSpan(
        style: const TextStyle(fontSize: 22, color: Colors.black, height: 1.6, fontWeight: FontWeight.w500),
        children: [
          TextSpan(text: text.substring(0, _start)),
          TextSpan(
            text: text.substring(_start!, _end!),
            style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold, backgroundColor: Colors.yellowAccent),
          ),
          TextSpan(text: text.substring(_end!)),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _flutterTts.stop(); // إيقاف النطق فوراً عند الخروج ✅
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Unit 7 - Lesson 5"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: Stack(
        children: [
          // 1. الخلفية (صورة المبنى)
          Positioned.fill(
            child: Image.network(
              'https://i.imgur.com/your_image_path.png', // استبدلها بـ Image.asset('assets/images/house_bg.png')
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(color: Colors.lightBlue.shade100),
            ),
          ),

          // 2. المحتوى (مربع النص)
          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.only(left: 20, top: 10),
                  child: Text("7.7  🎵 Sing a song.", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.indigo)),
                ),
                
                Center(
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
                    padding: const EdgeInsets.all(25),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.9), // مربع أبيض شفاف قليلاً كما في الصورة
                      borderRadius: BorderRadius.circular(5),
                      boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 10)],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text(
                          "My house",
                          style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Colors.black),
                        ),
                        const SizedBox(height: 20),
                        GestureDetector(
                          onTap: () => _speak("song", songText),
                          child: _buildHighlightedText("song", songText),
                        ),
                        const SizedBox(height: 10),
                        const Align(
                          alignment: Alignment.bottomRight,
                          child: Icon(Icons.music_note, color: Colors.grey),
                        )
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          
          // رقم الصفحة في الأسفل
          const Positioned(
            bottom: 20,
            right: 20,
            child: Text("48", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }
}