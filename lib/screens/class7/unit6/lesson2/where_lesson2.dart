import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class  WhereLesson2 extends StatefulWidget {
  const  WhereLesson2({super.key});

  @override
  State< WhereLesson2> createState() => _WhereAliLesson2State();
}

class _WhereAliLesson2State extends State< WhereLesson2> {
  final FlutterTts _flutterTts = FlutterTts();
  int? _activeCardIndex;

  final List<Map<String, dynamic>> _locations = [
    {
      "title": "At the beach",
      "dialog": "Hassan: Where’s Ali?\nAhmed: He’s at the beach. He’s swimming.",
      "icon": Icons.beach_access_rounded,
      "color": Colors.blue,
    },
    {
      "title": "In the park",
      "dialog": "Hassan: Where’s Ali?\nFuad: He’s in the park. He’s playing football.",
      "icon": Icons.park_rounded,
      "color": Colors.green,
    },
    {
      "title": "At the supermarket",
      "dialog": "Hassan: Where’s Ali?\nNajeeb: He’s at the supermarket. He’s buying rice.",
      "icon": Icons.shopping_cart_rounded,
      "color": Colors.orange,
    },
    {
      "title": "At home",
      "dialog": "Hassan: Where’s Ali?\nSaleh: He’s at home. He’s watching TV.",
      "icon": Icons.home_rounded,
      "color": Colors.purple,
    },
  ];

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.4); // سرعة هادئة للمبتدئين
    _flutterTts.setPitch(1.1);

    _flutterTts.setStartHandler(() {
      setState(() {});
    });

    _flutterTts.setCompletionHandler(() {
      setState(() {
        _activeCardIndex = null;
      });
    });
  }

  Future<void> _speak(String text, int index) async {
    await _flutterTts.stop();
    setState(() {
      _activeCardIndex = index;
    });
    await _flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F2F5),
      appBar: AppBar(
        title: const Text("Where's Ali?", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF6C5CE7),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () {
            _flutterTts.stop();
            Navigator.pop(context);
          },
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _locations.length,
        itemBuilder: (context, index) {
          bool isActive = _activeCardIndex == index;
          var loc = _locations[index];

          return AnimatedContainer(
            duration: const Duration(milliseconds: 500),
            margin: const EdgeInsets.only(bottom: 20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(25),
              border: Border.all(
                color: isActive ? loc['color'] : Colors.transparent,
                width: 3,
              ),
              boxShadow: [
                BoxShadow(
                  color: isActive ? loc['color'].withOpacity(0.3) : Colors.black12,
                  blurRadius: 15,
                  offset: const Offset(0, 8),
                )
              ],
            ),
            child: InkWell(
              onTap: () => _speak(loc['dialog'], index),
              borderRadius: BorderRadius.circular(25),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // أيقونة المكان
                    Container(
                      padding: const EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        color: loc['color'].withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(loc['icon'], color: loc['color'], size: 40),
                    ),
                    const SizedBox(width: 20),
                    // نصوص الحوار
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: loc['color'],
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              loc['title'],
                              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14),
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            loc['dialog'],
                            style: TextStyle(
                              fontSize: 18,
                              height: 1.6,
                              fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
                              color: isActive ? loc['color'] : const Color(0xFF2D3436),
                            ),
                          ),
                          if (isActive)
                            const Padding(
                              padding: EdgeInsets.only(top: 10),
                              child: LinearProgressIndicator(minHeight: 2),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _speak("Where is Ali? Look at the pictures and listen.", -1),
        label: const Text("Listen All"),
        icon: const Icon(Icons.play_circle_fill_rounded),
        backgroundColor: const Color(0xFF6C5CE7),
      ),
    );
  }

  @override
  void dispose() {
    _flutterTts.stop();
    super.dispose();
  }
}