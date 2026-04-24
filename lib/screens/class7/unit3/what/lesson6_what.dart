import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class Lesson6What extends StatefulWidget {
  const Lesson6What({super.key});

  @override
  State<Lesson6What> createState() => _Lesson6WhatState();
}

class _Lesson6WhatState extends State<Lesson6What> {
  final FlutterTts _flutterTts = FlutterTts();
  
  // متغيرات للتحكم في تلوين الكلمات
  String? _currentlyReadingText;
  int? _currentWordStart;
  int? _currentWordEnd;

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() async {
    await _flutterTts.setLanguage("en-US");
    await _flutterTts.setSpeechRate(0.4);

    // تفعيل خاصية تتبع الكلمات (Highlighting)
    _flutterTts.setProgressHandler((String text, int start, int end, String word) {
      setState(() {
        _currentWordStart = start;
        _currentWordEnd = end;
      });
    });

    _flutterTts.setCompletionHandler(() {
      setState(() {
        _currentlyReadingText = null;
        _currentWordStart = null;
        _currentWordEnd = null;
      });
    });
  }

  Future<void> _speak(String text) async {
    setState(() {
      _currentlyReadingText = text;
    });
    await _flutterTts.stop();
    await _flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Unit 3: What is it?", 
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            const Text("3.13    Read and match.", 
              style: TextStyle(color: Colors.grey, fontSize: 14)),
            const SizedBox(height: 20),

            // لغز 1: الطائر
            _buildRiddleCard(
              "1",
              "It hasn't got hands.\nIt can sing and\nit can hop.",
              "bird",
              "🐦",
              Colors.blue.shade100,
              TextAlign.left,
            ),

            // لغز 2: الجمل
            _buildRiddleCard(
              "2",
              "It has got 4 legs.\nIt can run fast.\nYou can ride it.",
              "camel",
              "🐪",
              Colors.yellow.shade100,
              TextAlign.right,
            ),

            // لغز 3: القطة
            _buildRiddleCard(
              "3",
              "It has got 4 legs.\nIt can run fast and\nit can climb.",
              "cat",
              "🐈",
              Colors.orange.shade100,
              TextAlign.left,
            ),

            // لغز 4: السمكة
            _buildRiddleCard(
              "4",
              "It hasn't got legs.\nIt can't walk,\nbut it can swim.",
              "fish",
              "🐠",
              Colors.cyan.shade100,
              TextAlign.right,
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildRiddleCard(String num, String text, String animalName, String emoji, Color bgColor, TextAlign align) {
    bool isReadingThis = _currentlyReadingText == text;

    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: bgColor.withOpacity(0.3),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: isReadingThis ? Colors.blue : Colors.transparent, width: 2),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (align == TextAlign.left) _buildAnimalThumb(emoji, animalName),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: align == TextAlign.left ? CrossAxisAlignment.start : CrossAxisAlignment.end,
              children: [
                CircleAvatar(
                  radius: 12,
                  backgroundColor: Colors.white,
                  child: Text(num, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                ),
                const SizedBox(height: 10),
                GestureDetector(
                  onTap: () => _speak(text),
                  child: _buildHighlightedText(text, isReadingThis),
                ),
              ],
            ),
          ),
          const SizedBox(width: 15),
          if (align == TextAlign.right) _buildAnimalThumb(emoji, animalName),
        ],
      ),
    );
  }

  Widget _buildAnimalThumb(String emoji, String name) {
    return Column(
      children: [
        Text(emoji, style: const TextStyle(fontSize: 50)),
        Text(name, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.blueGrey)),
      ],
    );
  }

  // الـ Widget المسؤول عن تلوين الكلمة الحالية
  Widget _buildHighlightedText(String text, bool isReading) {
    if (!isReading || _currentWordStart == null) {
      return Text(text, style: const TextStyle(fontSize: 18, height: 1.5, fontWeight: FontWeight.w500));
    }

    return RichText(
      text: TextSpan(
        style: const TextStyle(fontSize: 18, color: Colors.black, height: 1.5, fontWeight: FontWeight.w500),
        children: [
          TextSpan(text: text.substring(0, _currentWordStart)),
          TextSpan(
            text: text.substring(_currentWordStart!, _currentWordEnd),
            style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold, backgroundColor: Colors.yellowAccent),
          ),
          TextSpan(text: text.substring(_currentWordEnd!)),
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