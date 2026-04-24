import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class TakeCareLessonScreen extends StatefulWidget {
  const TakeCareLessonScreen({super.key});

  @override
  State<TakeCareLessonScreen> createState() => _TakeCareLessonScreenState();
}

class _TakeCareLessonScreenState extends State<TakeCareLessonScreen> {
  final FlutterTts _flutterTts = FlutterTts();
  
  String? _currentlySpeakingText;
  int? _startSpeakingOffset;
  int? _endSpeakingOffset;

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.4); 
    _flutterTts.setPitch(1.0);

    _flutterTts.setProgressHandler((String text, int start, int end, String word) {
      setState(() {
        _currentlySpeakingText = text;
        _startSpeakingOffset = start;
        _endSpeakingOffset = end;
      });
    });

    _flutterTts.setCompletionHandler(() {
      setState(() {
        _currentlySpeakingText = null;
        _startSpeakingOffset = null;
        _endSpeakingOffset = null;
      });
    });
  }

  Future<void> _speak(String text) async {
    await _flutterTts.stop();
    if (text.isNotEmpty) {
      await _flutterTts.speak(text);
    }
  }

  @override
  void dispose() {
    _flutterTts.stop();
    super.dispose();
  }

  Widget _buildHighlightableText(String text, TextStyle baseStyle) {
    if (_currentlySpeakingText == text && _startSpeakingOffset != null && _endSpeakingOffset != null) {
      return Text.rich(
        TextSpan(
          children: [
            TextSpan(text: text.substring(0, _startSpeakingOffset), style: baseStyle),
            TextSpan(
              text: text.substring(_startSpeakingOffset!, _endSpeakingOffset),
              style: baseStyle.copyWith(color: Colors.red, fontWeight: FontWeight.bold),
            ),
            TextSpan(text: text.substring(_endSpeakingOffset!), style: baseStyle),
          ],
        ),
        textAlign: TextAlign.center,
      );
    } else {
      return Text(text, style: baseStyle, textAlign: TextAlign.center);
    }
  }

  @override
  Widget build(BuildContext context) {
    const Color greySignBg = Color(0xFFD1D5DB);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const BackButton(color: Colors.black),
        title: const Text("Unit 2.3 - Take Care", style: TextStyle(color: Colors.black54, fontSize: 14)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("2.3 Look, read and answer. Write. WB Page 16", style: TextStyle(color: Colors.blueGrey, fontSize: 12)),
                Text("7", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 15)),
              ],
            ),
            const SizedBox(height: 10),
            const Text(
              "Take care! ⚠️",
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.w900, color: Colors.black),
            ),
            const SizedBox(height: 30),

            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("🎩👤", style: TextStyle(fontSize: 60)),
                const SizedBox(width: 10),
                Expanded(
                  child: _buildSpeechBubble(
                    "Read this. 📖\nDo it. ✅", 
                    _speak,
                    isLeftAction: true
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: greySignBg,
                borderRadius: BorderRadius.circular(15),
                boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, 5))],
              ),
              child: Column(
                children: [
                  GestureDetector(
                    onTap: () => _speak("Take care when you cross the street."),
                    child: _buildHighlightableText(
                      "Take care when you cross the street. 🚶‍♂️🛣️",
                      const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87),
                    ),
                  ),
                  const SizedBox(height: 25),
                  GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: 3,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 20,
                    childAspectRatio: 0.75,
                    children: [
                      _buildSignItem("Stop!", "🛑👤", Colors.red, _speak),
                      _buildSignItem("Look left.", "👈👀", Colors.red, _speak),
                      _buildSignItem("Look right.", "👀👉", Colors.red, _speak),
                      _buildSignItem("Look left\nagain.", "🔄👈👀", Colors.red, _speak),
                      _buildSignItem("Walk.", "🟢🚶‍♂️", Colors.green, _speak),
                      _buildSignItem("Don't run!\nIt's dangerous.", "🚫🏃‍♂️⚠️", Colors.deepOrange, _speak, isWarning: true),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const CircleAvatar(
                  radius: 40,
                  backgroundColor: Colors.amberAccent,
                  child: Text("👦🏾", style: TextStyle(fontSize: 50)), 
                ),
                Column(
                  children: [
                     _buildSpeechBubble("Did he do it? 🤔", _speak, isLeftAction: false),
                    const SizedBox(height: 10),
                    const Text("🎩✨", style: TextStyle(fontSize: 40)), 
                  ],
                ),
              ],
            ),
            const SizedBox(height: 20),

            GestureDetector(
              onTap: () => _speak("I walked up the street. I stopped. I looked left. I looked right. I looked left again. I walked across the street. I didn't run."),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: Colors.grey.shade400),
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(25),
                    topRight: Radius.circular(25),
                    bottomLeft: Radius.circular(25),
                    bottomRight: Radius.circular(5),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildLine("I walked up the street. 🛣️"),
                    _buildLine("I stopped. 🛑"),
                    _buildLine("I looked left. 👀👈"),
                    _buildLine("I looked right. 👀👉"),
                    _buildLine("I looked left again. 🔄👀"),
                    _buildLine("I walked across the street. 🚶‍♂️"),
                    _buildLine("I didn't run. 🚫🏃‍♂️"),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 50),
          ],
        ),
      ),
    );
  }

  Widget _buildLine(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3.0),
      child: _buildHighlightableText(text, const TextStyle(fontSize: 16, color: Colors.black87)),
    );
  }

  Widget _buildSpeechBubble(String text, Function(String) onTap, {required bool isLeftAction}) {
    return GestureDetector(
      onTap: () => onTap(text),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(15),
            topRight: const Radius.circular(15),
            bottomLeft: isLeftAction ? const Radius.circular(0) : const Radius.circular(15),
            bottomRight: isLeftAction ? const Radius.circular(15) : const Radius.circular(0),
          ),
        ),
        child: Text(text, style: const TextStyle(fontSize: 15), textAlign: TextAlign.center),
      ),
    );
  }

  Widget _buildSignItem(String label, String icon, Color color, Function(String) onTap, {bool isWarning = false}) {
    return GestureDetector(
      onTap: () => onTap(label.replaceAll('\n', ' ')),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: isWarning ? Colors.white : color.withOpacity(0.1),
              shape: BoxShape.circle,
              border: isWarning ? Border.all(color: Colors.red, width: 2) : null,
            ),
            child: Text(icon, style: const TextStyle(fontSize: 35)),
          ),
          const SizedBox(height: 5),
          _buildHighlightableText(
            label,
            TextStyle(fontSize: 12, color: isWarning ? Colors.red : Colors.black, fontWeight: isWarning ? FontWeight.bold : FontWeight.normal),
          ),
        ],
      ),
    );
  }
}