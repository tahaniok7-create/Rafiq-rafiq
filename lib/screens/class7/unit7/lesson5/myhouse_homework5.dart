import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class MyHouseHomework5 extends StatefulWidget {
  const MyHouseHomework5({super.key});

  @override
  State<MyHouseHomework5> createState() => _MyHouseHomework5State();
}

class _MyHouseHomework5State extends State<MyHouseHomework5> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final FlutterTts _flutterTts = FlutterTts();
  
  // متغيرات النطق والتلوين
  String? _currentlySpeakingText;
  int? _start, _end;

  // حالة الصفحة 61 (أين وضع الطالب الأثاث؟)
  Map<String, bool> placedItems = {
    "🛋️": false, // Sofa
    "🪑": false, // Armchairs
    "🛏️": false, // Cushions (represented by pillow)
    "🔲": false, // Table
    "💡": false, // Small Lamp
    "🔦": false, // Big Lamp
  };

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _initTts();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.4);
    _flutterTts.setProgressHandler((text, start, end, word) {
      setState(() {
        _start = start;
        _end = end;
      });
    });
    _flutterTts.setCompletionHandler(() {
      setState(() {
        _currentlySpeakingText = null;
        _start = null;
        _end = null;
      });
    });
  }

  Future<void> _speak(String text) async {
    await _flutterTts.stop();
    setState(() {
      _currentlySpeakingText = text;
    });
    await _flutterTts.speak(text);
  }

  @override
  void dispose() {
    _flutterTts.stop(); // إيقاف النطق عند الخروج ✅
    _tabController.dispose();
    super.dispose();
  }

  Widget _buildHighlightedText(String text, {Color defaultColor = Colors.black, double fontSize = 18}) {
    if (_currentlySpeakingText != text || _start == null || _end == null) {
      return Text(text, style: TextStyle(fontSize: fontSize, color: defaultColor));
    }
    return RichText(
      text: TextSpan(
        style: TextStyle(fontSize: fontSize, color: defaultColor),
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
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My House Homework"),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: "Page 61 (Draw)", icon: Icon(Icons.edit)),
            Tab(text: "Page 63 (Compare)", icon: Icon(Icons.compare)),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildPage61(),
          _buildPage63(),
        ],
      ),
    );
  }

  // --- تصميم الصفحة 61 (التفاعلية) ---
  Widget _buildPage61() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          const Text("7.5 Read and draw.", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          // منطقة الغرفة الذكية
          Container(
            height: 250,
            width: double.infinity,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.black, width: 2),
              color: Colors.grey.shade100,
            ),
            child: Stack(
              children: [
                const Center(child: Icon(Icons.window, size: 80, color: Colors.blueGrey)), // النافذة
                if (placedItems["🛋️"]!) Positioned(bottom: 20, left: 100, child: _roomItem("🛋️", "Sofa")),
                if (placedItems["🪑"]!) Positioned(bottom: 20, left: 40, child: _roomItem("🪑", "Armchair")),
                if (placedItems["🪑"]!) Positioned(bottom: 20, right: 40, child: _roomItem("🪑", "Armchair")),
                if (placedItems["🔲"]!) Positioned(bottom: 10, left: 120, child: _roomItem("🔲", "Table")),
                if (placedItems["💡"]!) Positioned(bottom: 60, left: 135, child: _roomItem("💡", "Small Lamp")),
                if (placedItems["🔦"]!) Positioned(top: 80, right: 80, child: _roomItem("🔦", "Big Lamp")),
              ],
            ),
          ),
          const SizedBox(height: 20),
          // قائمة الأثاث للاختيار
          Wrap(
            spacing: 20,
            children: placedItems.keys.map((emoji) {
              return ElevatedButton(
                onPressed: () {
                  setState(() => placedItems[emoji] = true);
                  String name = _getItemName(emoji);
                  _speak("Put the $name in the room.");
                },
                child: Text(emoji, style: const TextStyle(fontSize: 30)),
              );
            }).toList(),
          ),
          const SizedBox(height: 30),
          _instructionRow("Put the sofa in front of the window."),
          _instructionRow("Put the armchairs next to the sofa."),
          _instructionRow("Put the small lamp on the table."),
        ],
      ),
    );
  }

  Widget _roomItem(String emoji, String name) {
    return Column(
      children: [
        Text(emoji, style: const TextStyle(fontSize: 40)),
        Text(name, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
      ],
    );
  }

  String _getItemName(String emoji) {
    if (emoji == "🛋️") return "sofa";
    if (emoji == "🪑") return "armchair";
    if (emoji == "💡") return "small lamp";
    return "furniture";
  }

  Widget _instructionRow(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: GestureDetector(
        onTap: () => _speak(text),
        child: Row(
          children: [
            const Icon(Icons.play_circle_fill, color: Colors.indigo, size: 20),
            const SizedBox(width: 10),
            Expanded(child: _buildHighlightedText(text)),
          ],
        ),
      ),
    );
  }

  // --- تصميم الصفحة 63 (المقارنة) ---
  Widget _buildPage63() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text("7.7 Look and write.", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        const Text("What is different?", style: TextStyle(fontSize: 18, color: Colors.grey)),
        const SizedBox(height: 20),
        _compareRow("First Room (3 chairs 🪑)", "Second Room (2 chairs 🪑)", "There are three chairs at the table.", "There are two chairs at the table."),
        const Divider(height: 40),
        _compareRow("First Room (2 pictures 🖼️)", "Second Room (3 pictures 🖼️)", "There are two pictures on the wall.", "There are three pictures on the wall."),
        const Divider(height: 40),
        _compareRow("First Room (5 books 📚)", "Second Room (2 books 📚)", "There are five books on the table.", "There are two books on the table."),
      ],
    );
  }

  Widget _compareRow(String title1, String title2, String ans1, String ans2) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(child: Text(title1, style: const TextStyle(fontWeight: FontWeight.bold))),
            Expanded(child: Text(title2, style: const TextStyle(fontWeight: FontWeight.bold))),
          ],
        ),
        const SizedBox(height: 10),
        GestureDetector(
          onTap: () => _speak(ans1),
          child: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(border: Border.all(color: Colors.black12)),
            child: _buildHighlightedText(ans1, defaultColor: Colors.blue, fontSize: 16),
          ),
        ),
        const SizedBox(height: 5),
        GestureDetector(
          onTap: () => _speak(ans2),
          child: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(border: Border.all(color: Colors.black12)),
            child: _buildHighlightedText(ans2, defaultColor: Colors.red, fontSize: 16),
          ),
        ),
      ],
    );
  }
}