import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class ClothesHomework4 extends StatefulWidget {
  const ClothesHomework4({super.key});

  @override
  State<ClothesHomework4> createState() => _ClothesHomework4State();
}

class _ClothesHomework4State extends State<ClothesHomework4> {
  final FlutterTts _flutterTts = FlutterTts();
  
  // متغيرات لتتبع حالة النطق والتلوين
  int? _start, _end;
  String? _currentlySpeakingSentence;

  final List<Map<String, String>> _crosswordData = [
    {"word": "DRESS", "emoji": "👗"},
    {"word": "TROUSERS", "emoji": "👖"},
    {"word": "SKIRT", "emoji": "👚"},
    {"word": "SWEATER", "emoji": "🧥"},
    {"word": "SHIRT", "emoji": "👕"},
    {"word": "BELT", "emoji": "🎗️"}
  ];

  final List<bool> _showSolution = List.filled(6, false);

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.5);

    // معالج تتبع تقدم النطق لتلوين الكلمات
    _flutterTts.setProgressHandler((String text, int start, int end, String word) {
      if (mounted) {
        setState(() {
          _start = start;
          _end = end;
        });
      }
    });

    // إعادة تعيين الحالة عند انتهاء النطق
    _flutterTts.setCompletionHandler(() {
      if (mounted) {
        setState(() {
          _currentlySpeakingSentence = null;
          _start = null;
          _end = null;
        });
      }
    });
  }

  Future<void> _speak(String text) async {
    await _flutterTts.stop();
    if (mounted) {
      setState(() {
        _currentlySpeakingSentence = text;
        _start = null; // تصفير المؤشرات قبل بدء الجملة الجديدة
        _end = null;
      });
    }
    await _flutterTts.speak(text);
  }

  // بناء النص مع ميزة التلوين (Highlighting) مع معالجة أخطاء الـ Range
  Widget _buildHighlightedText(String text, bool isErrorSentence) {
    // التحقق من صحة المؤشرات قبل محاولة القص (Substring)
    bool isInvalidRange = _start == null || 
                          _end == null || 
                          _start! < 0 || 
                          _end! > text.length || 
                          _start! >= _end!;

    if (_currentlySpeakingSentence != text || isInvalidRange) {
      return Text(
        isErrorSentence ? "❌ $text" : "✅ $text",
        style: TextStyle(
          fontSize: isErrorSentence ? 15 : 16,
          color: isErrorSentence ? Colors.redAccent : const Color(0xFF00B894),
          fontWeight: isErrorSentence ? FontWeight.normal : FontWeight.bold,
          fontStyle: isErrorSentence ? FontStyle.italic : FontStyle.normal,
        ),
      );
    }

    return RichText(
      text: TextSpan(
        style: TextStyle(
          fontSize: isErrorSentence ? 15 : 16,
          fontStyle: isErrorSentence ? FontStyle.italic : FontStyle.normal,
          fontFamily: 'Roboto',
        ),
        children: [
          TextSpan(
            text: isErrorSentence ? "❌ " : "✅ ",
            style: TextStyle(color: isErrorSentence ? Colors.redAccent : const Color(0xFF00B894)),
          ),
          TextSpan(
            text: text.substring(0, _start),
            style: TextStyle(color: isErrorSentence ? Colors.redAccent : const Color(0xFF00B894)),
          ),
          TextSpan(
            text: text.substring(_start!, _end),
            style: const TextStyle(
              color: Colors.black, 
              fontWeight: FontWeight.bold, 
              backgroundColor: Colors.yellowAccent,
            ),
          ),
          TextSpan(
            text: text.substring(_end!),
            style: TextStyle(color: isErrorSentence ? Colors.redAccent : const Color(0xFF00B894)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F2F5),
      appBar: AppBar(
        title: const Text("Unit 6: Smart Homework", 
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: const Color(0xFF00B894),
        centerTitle: true,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionTitle("Exercise B: Read and Correct", Icons.edit_note_rounded),
            _buildCorrectionExercise(),
            const SizedBox(height: 35),
            _buildSectionTitle("Exercise C: Word Tree", Icons.grid_view_rounded),
            _buildCrosswordSection(),
            const SizedBox(height: 50),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10, left: 5),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF00B894), size: 28),
          const SizedBox(width: 10),
          Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF2D3436))),
        ],
      ),
    );
  }

  Widget _buildCorrectionExercise() {
    final sentences = [
      {"q": "fuad and hassan are fatmas brothers", "a": "Fuad and Hassan are Fatma's brothers."},
      {"q": "whats the time please", "a": "What's the time, please?"},
      {"q": "fatma wants some rice some bread and some cheese", "a": "Fatma wants some rice, some bread and some cheese."},
      {"q": "ali doesnt like apples but he likes dates", "a": "Ali doesn't like apples, but he likes dates."},
    ];

    return Column(
      children: sentences.map((item) {
        return GestureDetector(
          onTap: () => _speak(item['a']!), 
          child: Container(
            width: double.infinity,
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10)],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHighlightedText(item['q']!, true),
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 8.0),
                  child: Divider(height: 1),
                ),
                _buildHighlightedText(item['a']!, false),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildCrosswordSection() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 15)],
      ),
      child: Column(
        children: [
          const Text("Tap a row to reveal the word and hear it!", 
            style: TextStyle(color: Colors.grey, fontSize: 13, fontWeight: FontWeight.w500)),
          const SizedBox(height: 25),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _crosswordData.length,
            itemBuilder: (context, index) {
              String word = _crosswordData[index]['word']!;
              String emoji = _crosswordData[index]['emoji']!;

              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Row(
                  children: [
                    SizedBox(
                      width: 40,
                      child: Column(
                        children: [
                          CircleAvatar(
                            radius: 12, 
                            backgroundColor: const Color(0xFF00B894).withOpacity(0.1),
                            child: Text("${index + 1}", style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Color(0xFF00B894))),
                          ),
                          const SizedBox(height: 4),
                          Text(emoji, style: const TextStyle(fontSize: 20)),
                        ],
                      ),
                    ),
                    const SizedBox(width: 15),
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          setState(() => _showSolution[index] = true);
                          _speak(word);
                        },
                        child: Wrap(
                          spacing: 5,
                          runSpacing: 5,
                          children: word.split('').map((letter) {
                            return Container(
                              width: 32,
                              height: 32,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: _showSolution[index] ? const Color(0xFF00B894) : Colors.grey.shade100,
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  color: _showSolution[index] ? const Color(0xFF00B894) : Colors.grey.shade300,
                                  width: 1.5,
                                ),
                              ),
                              child: Text(
                                _showSolution[index] ? letter : "",
                                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
          const SizedBox(height: 25),
          TextButton.icon(
            onPressed: () => setState(() => _showSolution.fillRange(0, 6, false)),
            icon: const Icon(Icons.refresh_rounded, color: Colors.orange),
            label: const Text("Reset Puzzle", style: TextStyle(color: Colors.orange, fontWeight: FontWeight.bold)),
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