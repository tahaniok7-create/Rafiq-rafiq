import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class MyHouseVocabulary5 extends StatefulWidget {
  const MyHouseVocabulary5({super.key});

  @override
  State<MyHouseVocabulary5> createState() => _MyHouseVocabulary5State();
}

class _MyHouseVocabulary5State extends State<MyHouseVocabulary5> {
  final FlutterTts _flutterTts = FlutterTts();
  String? _currentlySpeakingId;
  int? _start, _end;

  // بيانات المنازل الثلاثة
  final List<Map<String, dynamic>> _houses = [
    {
      "id": "h1",
      "title": "Modern House",
      "emoji": "🏡",
      "desc": "This is a big modern house. It has a large living room and a swimming pool outside."
    },
    {
      "id": "h2",
      "title": "Traditional House",
      "emoji": "🏠",
      "desc": "This is a traditional house in London. It has many stairs and a small beautiful garden."
    },
    {
      "id": "h3",
      "title": "Small Cottage",
      "emoji": "🏚️",
      "desc": "This is a small cottage. It has only one bedroom and a kitchen next to the hall."
    },
  ];

  @override
  void initState() {
    super.initState();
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

  Widget _buildHighlightedText(String id, String text, {Color textColor = Colors.black87}) {
    if (_currentlySpeakingId != id || _start == null || _end == null) {
      return Text(text, style: TextStyle(fontSize: 16, color: textColor, height: 1.5));
    }
    return RichText(
      text: TextSpan(
        style: TextStyle(fontSize: 16, color: textColor, height: 1.5),
        children: [
          TextSpan(text: text.substring(0, _start)),
          TextSpan(
            text: text.substring(_start!, _end!),
            style: const TextStyle(color: Colors.blue, fontWeight: FontWeight.bold, backgroundColor: Colors.black12),
          ),
          TextSpan(text: text.substring(_end!)),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _flutterTts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text("House Vocabulary", style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Different Houses", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.indigo)),
            const SizedBox(height: 15),
            
            // عرض المنازل الثلاثة
            ..._houses.map((house) => _buildHouseCard(house)),

            const SizedBox(height: 30),
            const Text("Room Comparison", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.indigo)),
            const SizedBox(height: 15),

            // قسم المقارنة
            _buildComparisonSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildHouseCard(Map<String, dynamic> house) {
    bool isSpeaking = _currentlySpeakingId == house['id'];
    return Card(
      margin: const EdgeInsets.only(bottom: 15),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: ListTile(
        contentPadding: const EdgeInsets.all(15),
        leading: Text(house['emoji'], style: const TextStyle(fontSize: 40)),
        title: Text(house['title'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 8),
          child: _buildHighlightedText(house['id'], house['desc']),
        ),
        trailing: IconButton(
          icon: Icon(isSpeaking ? Icons.stop_circle : Icons.play_circle_fill, color: Colors.blue, size: 35),
          onPressed: () => _speak(house['id'], house['desc']),
        ),
      ),
    );
  }

  Widget _buildComparisonSection() {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 10)],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _roomHeader("Room A", Colors.orange),
              const Icon(Icons.compare_arrows, color: Colors.grey),
              _roomHeader("Room B", Colors.teal),
            ],
          ),
          const Divider(height: 30),
          _comparisonRow("comp1", "There is one lamp.", "There are two lamps.", "💡"),
          const SizedBox(height: 15),
          _comparisonRow("comp2", "The table is small.", "The table is very big.", "🔲"),
          const SizedBox(height: 15),
          _comparisonRow("comp3", "There are no pictures.", "There are four pictures.", "🖼️"),
        ],
      ),
    );
  }

  Widget _roomHeader(String title, Color color) {
    return Column(
      children: [
        CircleAvatar(backgroundColor: color.withOpacity(0.2), child: Icon(Icons.room_preferences, color: color)),
        const SizedBox(height: 5),
        Text(title, style: TextStyle(fontWeight: FontWeight.bold, color: color)),
      ],
    );
  }

  Widget _comparisonRow(String id, String textA, String textB, String icon) {
    return Row(
      children: [
        Text(icon, style: const TextStyle(fontSize: 20)),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            children: [
              GestureDetector(
                onTap: () => _speak("${id}A", textA),
                child: Container(
                  padding: const EdgeInsets.all(8),
                  width: double.infinity,
                  decoration: BoxDecoration(color: Colors.orange.shade50, borderRadius: BorderRadius.circular(8)),
                  child: _buildHighlightedText("${id}A", textA, textColor: Colors.orange.shade900),
                ),
              ),
              const SizedBox(height: 5),
              GestureDetector(
                onTap: () => _speak("${id}B", textB),
                child: Container(
                  padding: const EdgeInsets.all(8),
                  width: double.infinity,
                  decoration: BoxDecoration(color: Colors.teal.shade50, borderRadius: BorderRadius.circular(8)),
                  child: _buildHighlightedText("${id}B", textB, textColor: Colors.teal.shade900),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}