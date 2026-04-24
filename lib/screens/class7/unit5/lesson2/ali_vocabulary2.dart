import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class AliVocabulary2 extends StatefulWidget {
  const AliVocabulary2({super.key});

  @override
  State<AliVocabulary2> createState() => _AliVocabulary2State();
}

class _AliVocabulary2State extends State<AliVocabulary2> {
  final FlutterTts flutterTts = FlutterTts();
  int? _currentWordStart, _currentWordEnd;
  int _playingIndex = -1;

  // القصص بلسان المتكلم لتغطية اليوم كاملاً
  final List<Map<String, String>> stories = [
    {
      "name": "Ahmed",
      "story": "I get up at six o'clock. I have breakfast, then I go to school. I come home at two o'clock and do my homework."
    },
    {
      "name": "Sara",
      "story": "I wake up early. I go to school by bus. In the afternoon, I play with my friends. I go to bed at nine o'clock."
    },
    {
      "name": "Omar",
      "story": "I have a busy day. I go to the mosque, then I go to school. I eat lunch with my family and watch TV in the evening."
    },
    {
      "name": "Laila",
      "story": "I get up at seven. I drink milk and eat eggs. I go to school, then I help my mother in the kitchen after school."
    },
    {
      "name": "Zaid",
      "story": "I love my day. I go to school, then I play football in the park. I wash my face and brush my teeth before sleep."
    },
    {
      "name": "Mona",
      "story": "I get up and make my bed. I go to school and study English. At night, I read a nice story and go to sleep."
    },
    {
      "name": "Hassan",
      "story": "I get up at five. I pray and have breakfast. I go to school by car. I come home and play computer games."
    },
    {
      "name": "Fatima",
      "story": "I have breakfast at seven. I go to school and see my teachers. I come home, eat fruit, and do my homework."
    },
    {
      "name": "Khaled",
      "story": "I get up early. I go to school, then I visit my grandfather. I eat dinner and go to bed at eight o'clock."
    },
    {
      "name": "Amal",
      "story": "I wake up at six. I get dressed and go to school. I come back home and draw beautiful pictures in my room."
    },
  ];

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    flutterTts.setLanguage("en-US");
    flutterTts.setSpeechRate(0.4); // تبطئ السرعة قليلاً لتناسب الطلاب

    flutterTts.setProgressHandler((String text, int start, int end, String word) {
      setState(() {
        _currentWordStart = start;
        _currentWordEnd = end;
      });
    });

    flutterTts.setCompletionHandler(() {
      setState(() {
        _playingIndex = -1;
        _currentWordStart = null;
        _currentWordEnd = null;
      });
    });
  }

  Future<void> _speak(String text, int index) async {
    if (_playingIndex == index) {
      await flutterTts.stop();
      setState(() => _playingIndex = -1);
    } else {
      setState(() {
        _playingIndex = index;
      });
      await flutterTts.speak(text);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: const Text("My Full Day Stories"),
        backgroundColor: Colors.orangeAccent,
        centerTitle: true,
        elevation: 0,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: stories.length,
        itemBuilder: (context, index) {
          return _buildStoryCard(index);
        },
      ),
    );
  }

  Widget _buildStoryCard(int index) {
    String text = stories[index]['story']!;
    bool isPlaying = _playingIndex == index;

    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.orange[400],
              child: Text(stories[index]['name']![0], 
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
            title: Text(
              "${stories[index]['name']}'s Routine",
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            trailing: CircleAvatar(
              backgroundColor: isPlaying ? Colors.red[50] : Colors.orange[50],
              child: IconButton(
                icon: Icon(isPlaying ? Icons.stop : Icons.play_arrow),
                color: isPlaying ? Colors.red : Colors.orange[700],
                onPressed: () => _speak(text, index),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 16, right: 16, bottom: 20),
            child: RichText(
              textAlign: TextAlign.start,
              text: TextSpan(
                children: _buildTextSpans(text, isPlaying),
                style: const TextStyle(
                  color: Color(0xFF334155),
                  fontSize: 17,
                  height: 1.6,
                  fontFamily: 'Roboto',
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<TextSpan> _buildTextSpans(String text, bool isPlaying) {
    if (!isPlaying || _currentWordStart == null) {
      return [TextSpan(text: text)];
    }

    return [
      TextSpan(text: text.substring(0, _currentWordStart)),
      TextSpan(
        text: text.substring(_currentWordStart!, _currentWordEnd),
        style: const TextStyle(
          backgroundColor: Colors.yellow,
          color: Colors.blue,
          fontWeight: FontWeight.bold,
          fontSize: 19,
        ),
      ),
      TextSpan(text: text.substring(_currentWordEnd!)),
    ];
  }

  @override
  void dispose() {
    flutterTts.stop();
    super.dispose();
  }
}