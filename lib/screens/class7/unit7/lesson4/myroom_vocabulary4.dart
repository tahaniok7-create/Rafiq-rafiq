import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class MyRoomVocabulary4 extends StatefulWidget {
  const MyRoomVocabulary4({super.key});

  @override
  State<MyRoomVocabulary4> createState() => _MyRoomVocabulary4State();
}

class _RoomDescription {
  final String owner;
  final String description;
  final IconData icon;
  final Color color;

  _RoomDescription({
    required this.owner,
    required this.description,
    required this.icon,
    required this.color,
  });
}

class _MyRoomVocabulary4State extends State<MyRoomVocabulary4> {
  final FlutterTts _flutterTts = FlutterTts();
  
  // متغيرات التحكم في النطق والتلوين
  String? _currentlySpeakingId;
  int? _start, _end;

  final List<_RoomDescription> _rooms = [
    _RoomDescription(owner: "Sara", description: "There is a pink bed and there are many dolls on the shelf.", icon: Icons.person, color: Colors.pink),
    _RoomDescription(owner: "Ali", description: "There is a big desk and there are three books next to the computer.", icon: Icons.computer, color: Colors.blue),
    _RoomDescription(owner: "Tom", description: "There is a football on the floor and there are posters on the wall.", icon: Icons.sports_soccer, color: Colors.green),
    _RoomDescription(owner: "Emma", description: "There is a piano behind the chair and there are music books on it.", icon: Icons.music_note, color: Colors.purple),
    _RoomDescription(owner: "Jack", description: "There are two armchairs and there is a small table in front of them.", icon: Icons.chair, color: Colors.orange),
    _RoomDescription(owner: "Mona", description: "There is a large mirror and there are some flowers next to it.", icon: Icons.auto_awesome, color: Colors.teal),
    _RoomDescription(owner: "Leo", description: "There is a blue rug and there are many toys in the box.", icon: Icons.toys, color: Colors.red),
    _RoomDescription(owner: "Huda", description: "There is a lamp on the table and there are two windows in the room.", icon: Icons.lightbulb, color: Colors.amber),
    _RoomDescription(owner: "Omar", description: "There is a bicycle next to the door and there is a helmet on the shelf.", icon: Icons.directions_bike, color: Colors.indigo),
    _RoomDescription(owner: "Lily", description: "There are some paintings on the wall and there is an easel in the corner.", icon: Icons.palette, color: Colors.cyan),
    _RoomDescription(owner: "Adam", description: "There is a bunk bed and there are two pillows on each bed.", icon: Icons.bed, color: Colors.brown),
    _RoomDescription(owner: "Nora", description: "There is a bookshelf behind the sofa and there are many stories in it.", icon: Icons.book, color: Colors.deepOrange),
    _RoomDescription(owner: "Zaid", description: "There is a telescope next to the window and there are stars on the ceiling.", icon: Icons.wb_sunny, color: Colors.blueGrey),
    _RoomDescription(owner: "Lina", description: "There is a cat sleeping on the rug and there is a ball of yarn.", icon: Icons.pets, color: Colors.pinkAccent),
    _RoomDescription(owner: "Sami", description: "There is a clock on the wall and there are some trophies on the shelf.", icon: Icons.timer, color: Colors.yellow.shade800),
    _RoomDescription(owner: "Dana", description: "There is a wardrobe next to the bed and there are many clothes inside.", icon: Icons.checkroom, color: Colors.lightGreen),
    _RoomDescription(owner: "Fadi", description: "There is a radio on the table and there are four cassettes next to it.", icon: Icons.radio, color: Colors.grey),
    _RoomDescription(owner: "Maya", description: "There is a small plant on the desk and there are some pens in the pot.", icon: Icons.eco, color: Colors.greenAccent),
    _RoomDescription(owner: "Ryan", description: "There is a map on the wall and there is a globe on the small table.", icon: Icons.public, color: Colors.blueAccent),
    _RoomDescription(owner: "Judy", description: "There is a dollhouse on the floor and there are tiny chairs inside.", icon: Icons.home, color: Colors.deepPurpleAccent),
  ];

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.45); // سرعة مناسبة للتعلم

    // تحديث مكان الكلمة الحالية لتلوينها
    _flutterTts.setProgressHandler((String text, int start, int end, String word) {
      setState(() {
        _start = start;
        _end = end;
      });
    });

    // عند انتهاء النطق أو توقفه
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
      setState(() {
        _currentlySpeakingId = null;
      });
    } else {
      await _flutterTts.stop();
      setState(() {
        _currentlySpeakingId = id;
      });
      await _flutterTts.speak(text);
    }
  }

  // بناء النص مع التلوين الديناميكي
  Widget _buildHighlightedText(String id, String text, Color highlightColor) {
    if (_currentlySpeakingId != id || _start == null || _end == null) {
      return Text(text, style: const TextStyle(fontSize: 16, height: 1.4));
    }

    return RichText(
      text: TextSpan(
        style: const TextStyle(fontSize: 16, height: 1.4, color: Colors.black),
        children: [
          TextSpan(text: text.substring(0, _start)),
          TextSpan(
            text: text.substring(_start!, _end!),
            style: TextStyle(
              color: highlightColor,
              fontWeight: FontWeight.bold,
              backgroundColor: highlightColor.withOpacity(0.1),
            ),
          ),
          TextSpan(text: text.substring(_end!)),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _flutterTts.stop(); // توقف القراءة فوراً عند الخروج من الصفحة ✅
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: const Text("Vocabulary Lab", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              "Tap a room to start reading word by word",
              style: TextStyle(fontSize: 15, color: Colors.blueGrey, fontWeight: FontWeight.w500),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              itemCount: _rooms.length,
              itemBuilder: (context, index) {
                final room = _rooms[index];
                bool isSpeaking = _currentlySpeakingId == room.owner;

                return AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.only(bottom: 15),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: isSpeaking ? room.color : Colors.transparent,
                      width: 2,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: room.color.withOpacity(0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(15),
                    leading: CircleAvatar(
                      backgroundColor: room.color.withOpacity(0.1),
                      child: Icon(room.icon, color: room.color),
                    ),
                    title: Text(
                      "${room.owner}'s Room",
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: _buildHighlightedText(room.owner, room.description, room.color),
                    ),
                    onTap: () => _speak(room.owner, room.description),
                    trailing: Icon(
                      isSpeaking ? Icons.pause_circle_filled : Icons.play_circle_fill,
                      color: isSpeaking ? room.color : Colors.grey.shade400,
                      size: 30,
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}