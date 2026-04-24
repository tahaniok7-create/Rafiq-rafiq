import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class LikeLesson5 extends StatefulWidget {
  const LikeLesson5({super.key});

  @override
  State<LikeLesson5> createState() => _LikeLesson5State();
}

class _LikeLesson5State extends State<LikeLesson5> {
  final FlutterTts _flutterTts = FlutterTts();
  String? _activeText;

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setPitch(1.0);
    _flutterTts.setSpeechRate(0.5);

    _flutterTts.setCompletionHandler(() {
      setState(() {
        _activeText = null;
      });
    });
  }

  Future<void> _speak(String text) async {
    setState(() {
      _activeText = text;
    });
    await _flutterTts.stop();
    await _flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD), // خلفية هادئة مريحة للعين
      appBar: AppBar(
        title: const Text(
          "I like... I don't like...",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF6C5CE7), // لون متناسق مع هوية تطبيق رفيق
        elevation: 0,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 25),
        children: [
          _buildConversationRow(
            placeholderEmoji: '⚽',
            dialogs: [
              {"name": "Hassan: ", "text": "Do you want to play football?"},
              {"name": "Ali: ", "text": "Yes, please. I like playing football."},
            ],
          ),
          _buildConversationRow(
            placeholderEmoji: '📺',
            isImageRight: true,
            dialogs: [
              {"name": "Fatma: ", "text": "Do you want to come to the shop?"},
              {"name": "Salwa: ", "text": "No, thanks. I don't like shopping. I like watching TV."},
            ],
          ),
          _buildConversationRow(
            placeholderEmoji: '🚗',
            dialogs: [
              {"name": "Najeeb: ", "text": "Do you like washing the car?"},
              {"name": "Fuad: ", "text": "No, I don't."},
              {"name": "Najeeb: ", "text": "Oh!"},
              {"name": "Fuad: ", "text": "I don't like washing the car, but I like going to the beach in the car."},
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildConversationRow({
    required String placeholderEmoji,
    required List<Map<String, String>> dialogs,
    bool isImageRight = false,
  }) {
    Widget imageWidget = Container(
      width: 90,
      height: 90,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Center(
        child: Text(placeholderEmoji, style: const TextStyle(fontSize: 45)),
      ),
    );

    Widget textWidget = Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: Colors.grey.shade100),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: dialogs.map((d) {
            bool isActive = _activeText == d['text'];
            return GestureDetector(
              onTap: () => _speak(d['text']!),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
                margin: const EdgeInsets.only(bottom: 4),
                decoration: BoxDecoration(
                  color: isActive ? const Color(0xFF6C5CE7).withOpacity(0.1) : Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: RichText(
                  text: TextSpan(
                    style: const TextStyle(fontSize: 15, color: Colors.black, height: 1.5),
                    children: [
                      TextSpan(
                        text: d['name'],
                        style: const TextStyle(fontWeight: FontWeight.w900, color: Color(0xFF2D3436)),
                      ),
                      TextSpan(
                        text: d['text'],
                        style: TextStyle(
                          color: isActive ? const Color(0xFF6C5CE7) : Colors.black87,
                          fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );

    return Padding(
      padding: const EdgeInsets.only(bottom: 25.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: isImageRight 
            ? [textWidget, const SizedBox(width: 12), imageWidget] 
            : [imageWidget, const SizedBox(width: 12), textWidget],
      ),
    );
  }

  @override
  void dispose() {
    _flutterTts.stop();
    super.dispose();
  }
}