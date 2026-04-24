import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class WhatDidHomework2 extends StatefulWidget {
  const WhatDidHomework2({super.key});

  @override
  State<WhatDidHomework2> createState() => _WhatDidHomework2State();
}

class _WhatDidHomework2State extends State<WhatDidHomework2> with SingleTickerProviderStateMixin {
  final FlutterTts _flutterTts = FlutterTts();
  late TabController _tabController;

  // متغيرات للتحكم في التلوين التلقائي
  String? _currentlySpeakingText;
  int _currentStart = 0;
  int _currentEnd = 0;

  final List<Map<String, String>> _aliThumbnails = [
    {"emoji": "🕗", "text": "Ali went out at eight o'clock."},
    {"emoji": "🛒", "text": "First, he went to the supermarket."},
    {"emoji": "🍎🍌", "text": "He bought some apples and some bananas."},
    {"emoji": "🏥", "text": "After that, he went to the hospital."},
    {"emoji": "🍏", "text": "He gave the fruit to his friend."},
    {"emoji": "🏠", "text": "Then he went home."},
  ];

  final List<String> _days = ["Mon.", "Tue.", "Wed.", "Thur.", "Fri."];
  
  final List<Map<String, String>> _scheduleData = [
    {"emoji": "🍽️", "text": "Hassan went to the restaurant last Monday."},
    {"emoji": "🍏", "text": "Aisha gave some fruit last Monday."},
    {"emoji": "🧗", "text": "Najeeb went to the park last Monday."},
    {"emoji": "⚽", "text": "Hassan played football last Tuesday."},
    {"emoji": "📸", "text": "Aisha took some photos last Tuesday."},
    {"emoji": "📞", "text": "Najeeb talked on the phone last Tuesday."},
    {"emoji": "🌱", "text": "Hassan worked in the garden last Wednesday."},
    {"emoji": "📖", "text": "Aisha read a book last Wednesday."},
    {"emoji": "✍️", "text": "Najeeb wrote a letter last Wednesday."},
    {"emoji": "🎧", "text": "Hassan listened to the radio last Thursday."},
    {"emoji": "🦷", "text": "Aisha went to the dentist last Thursday."},
    {"emoji": "🛠️", "text": "Najeeb mended a car last Thursday."},
    {"emoji": "🕌", "text": "Hassan went to the mosque last Friday."},
    {"emoji": "📺", "text": "Aisha watched TV last Friday."},
    {"emoji": "🌊", "text": "Najeeb went to the seaside last Friday."},
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _initTts();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.40);

    _flutterTts.setProgressHandler((String text, int start, int end, String word) {
      // التأكد من أن الواجهة ما زالت موجودة وأن النص هو النص الحالي
      if (mounted && _currentlySpeakingText == text) {
        setState(() {
          _currentStart = start;
          _currentEnd = end;
        });
      }
    });

    _flutterTts.setCompletionHandler(() {
      if (mounted) {
        setState(() {
          _currentlySpeakingText = null;
          _currentStart = 0;
          _currentEnd = 0;
        });
      }
    });
  }

  Future<void> _speak(String text) async {
    await _flutterTts.stop();
    if (mounted) {
      setState(() {
        _currentlySpeakingText = text;
        _currentStart = 0;
        _currentEnd = 0;
      });
    }
    await _flutterTts.speak(text);
  }

  @override
  void dispose() {
    _flutterTts.stop();
    _tabController.dispose();
    super.dispose();
  }

  // دالة الحماية لمنع "الشاشة الحمراء"
  Widget _buildHighlightedText(String fullText, {double fontSize = 14, FontWeight fontWeight = FontWeight.normal, Color defaultColor = Colors.black87}) {
    // شرط الحماية: إذا لم يكن هذا النص المطلوب أو كانت القيم خارج النطاق
    if (_currentlySpeakingText != fullText || 
        _currentEnd > fullText.length || 
        _currentStart < 0 || 
        _currentStart > _currentEnd) {
      return Text(
        fullText, 
        textAlign: TextAlign.center,
        style: TextStyle(color: defaultColor, fontSize: fontSize, fontWeight: fontWeight),
      );
    }

    return RichText(
      textAlign: TextAlign.center,
      text: TextSpan(
        style: TextStyle(color: defaultColor, fontSize: fontSize, fontWeight: fontWeight),
        children: [
          TextSpan(text: fullText.substring(0, _currentStart)),
          TextSpan(
            text: fullText.substring(_currentStart, _currentEnd),
            style: const TextStyle(
              color: Colors.red, 
              fontWeight: FontWeight.bold, 
              backgroundColor: Colors.yellowAccent,
            ),
          ),
          TextSpan(text: fullText.substring(_currentEnd)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F5F9),
      appBar: AppBar(
        title: const Text("Unit 8: Homework", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF0F172A),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.indigoAccent,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.grey,
          tabs: const [Tab(text: "Ali's Day"), Tab(text: "Last Week")],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [_buildAliDayPage(), _buildLastWeekPage()],
      ),
    );
  }

  Widget _buildAliDayPage() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Center(child: Text("A: What did Ali do yesterday?", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.indigo))),
          const SizedBox(height: 15),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2, 
              crossAxisSpacing: 10, 
              mainAxisSpacing: 10, 
              childAspectRatio: 1.5
            ),
            itemCount: _aliThumbnails.length,
            itemBuilder: (context, index) {
              final item = _aliThumbnails[index];
              return GestureDetector(
                onTap: () => _speak(item['text']!),
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(item['emoji']!, style: const TextStyle(fontSize: 32)),
                      const SizedBox(height: 8),
                      _buildHighlightedText(item['text']!, fontSize: 10, fontWeight: FontWeight.w600),
                    ],
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 25),
          const Text("B: Write the words.", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.indigo)),
          const SizedBox(height: 10),
          _buildInteractiveStory(),
        ],
      ),
    );
  }

  Widget _buildLastWeekPage() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Center(child: Text("B: Ask and answer.", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold))),
          const SizedBox(height: 20),
          Row(children: [const SizedBox(width: 50), _buildHeaderName("Hassan"), _buildHeaderName("Aisha"), _buildHeaderName("Najeeb")]),
          const SizedBox(height: 10),
          for (int i = 0; i < _days.length; i++)
            Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: Row(
                children: [
                  SizedBox(width: 50, child: Text(_days[i], style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.indigo))),
                  _buildScheduleCard(_scheduleData[i * 3]),
                  _buildScheduleCard(_scheduleData[i * 3 + 1]),
                  _buildScheduleCard(_scheduleData[i * 3 + 2]),
                ],
              ),
            ),
          const SizedBox(height: 25),
          const Divider(thickness: 1.5),
          const Text("C: Write.", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.indigo)),
          const SizedBox(height: 10),
          _buildSolutionRow("Hassan", "went to the restaurant", "last Monday"),
          _buildSolutionRow("Aisha", "read a book", "last Wednesday"),
          _buildSolutionRow("Najeeb", "mended a car", "last Thursday"),
          const SizedBox(height: 30),
        ],
      ),
    );
  }

  Widget _buildInteractiveStory() {
    const String story = "Ali went out at eight o'clock. First he went to the supermarket. He bought some apples and some bananas. After that he went to the hospital. He gave the fruit to his friend. Then he went home.";
    return GestureDetector(
      onTap: () => _speak(story),
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15)),
        child: _buildHighlightedText(story, fontSize: 15),
      ),
    );
  }

  Widget _buildScheduleCard(Map<String, String> item) {
    return Expanded(
      child: GestureDetector(
        onTap: () => _speak(item['text']!),
        child: Container(
          height: 110,
          margin: const EdgeInsets.symmetric(horizontal: 4),
          decoration: BoxDecoration(
            color: Colors.white, 
            borderRadius: BorderRadius.circular(10), 
            border: Border.all(color: Colors.grey.withOpacity(0.2))
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(item['emoji']!, style: const TextStyle(fontSize: 28)),
              const SizedBox(height: 5),
              Padding(
                padding: const EdgeInsets.all(2.0),
                child: _buildHighlightedText(item['text']!, fontSize: 8),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSolutionRow(String name, String action, String time) {
    String fullSentence = "$name $action $time.";
    return GestureDetector(
      onTap: () => _speak(fullSentence),
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
        child: Row(
          children: [
            const Icon(Icons.edit, size: 14, color: Colors.indigo),
            const SizedBox(width: 10),
            Expanded(child: _buildHighlightedText(fullSentence, fontSize: 14)),
            const Icon(Icons.volume_up, size: 14, color: Colors.grey),
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderName(String name) => Expanded(child: Center(child: Text(name, style: const TextStyle(fontWeight: FontWeight.bold))));
}