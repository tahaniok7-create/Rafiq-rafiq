import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class TomLesson7 extends StatefulWidget {
  const TomLesson7({super.key});

  @override
  State<TomLesson7> createState() => _TomLesson7State();
}

class _TomLesson7State extends State<TomLesson7> {
  final FlutterTts _flutterTts = FlutterTts();
  
  // متغيرات للتحكم في التلوين
  String? _currentlySpokenText;
  int _startOffset = 0;
  int _endOffset = 0;

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.4);

    // معالج تتبع تقدم النطق
    _flutterTts.setProgressHandler((String text, int start, int end, String word) {
      setState(() {
        _currentlySpokenText = text;
        _startOffset = start;
        _endOffset = end;
      });
    });

    // إعادة التعيين عند الانتهاء أو التوقف
    _flutterTts.setCompletionHandler(() {
      setState(() {
        _currentlySpokenText = null;
      });
    });
  }

  Future<void> _speak(String text) async {
    await _flutterTts.stop();
    setState(() {
      _currentlySpokenText = text;
      _startOffset = 0;
      _endOffset = 0;
    });
    await _flutterTts.speak(text);
  }

  // ودجت مخصصة لعرض النص مع التلوين
  Widget _buildHighlightedText(String text, {required TextStyle style, Color highlightColor = Colors.yellow}) {
    if (_currentlySpokenText != text) {
      return Text(text, style: style);
    }

    return RichText(
      text: TextSpan(
        children: [
          TextSpan(text: text.substring(0, _startOffset), style: style),
          TextSpan(
            text: text.substring(_startOffset, _endOffset),
            style: style.copyWith(backgroundColor: highlightColor, color: Colors.black, fontWeight: FontWeight.bold),
          ),
          TextSpan(text: text.substring(_endOffset), style: style),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F4F8),
      appBar: AppBar(
        title: const Text("Tom, Anne and Bill"),
        backgroundColor: Colors.indigo.shade900,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildIntroductionCard(),
            const SizedBox(height: 20),
            _buildSceneHeader("Scene 1: Looking for the bicycle"),
            _buildChatBubble("Tom", "Anne, where's my bicycle?", isMe: true),
            _buildChatBubble("Anne", "It was there.", isMe: false),
            _buildChatBubble("Tom", "Where?", isMe: true),
            _buildChatBubble("Anne", "It was next to the window. It's not there now.", isMe: false),
            const SizedBox(height: 20),
            _buildSceneHeader("Scene 2: Where is Bill?"),
            _buildChatBubble("Tom", "But I saw it.", isMe: true),
            _buildChatBubble("Anne", "Oh, I know. Bill's got it.", isMe: false),
            _buildChatBubble("Tom", "Why?", isMe: true),
            const SizedBox(height: 20),
            _buildStoryText("He went to the shop. He was thirsty."),
            _buildChatBubble("Tom", "Bill, why have you got my bicycle?", isMe: true),
            _buildChatBubble("Bill", "I can't walk. Look.", isMe: false),
            const SizedBox(height: 20),
            _buildSceneHeader("Scene 4: The Drink"),
            _buildChatBubble("Tom", "Oh, I'm sorry.", isMe: true),
            _buildChatBubble("Anne", "Have a 7-up.", isMe: false),
            _buildChatBubble("Bill", "Thanks.", isMe: false),
            _buildChatBubble("Tom", "Thanks.", isMe: true),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  // تحديث كارت المقدمة لدعم التلوين
  Widget _buildIntroductionCard() {
    String intro = "Tom wants his bicycle. Where is it?";
    return GestureDetector(
      onTap: () => _speak(intro),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.amber.shade100,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: Colors.amber.shade700, width: 2),
        ),
        child: Column(
          children: [
            const Icon(Icons.directions_bike, color: Colors.amber, size: 40),
            const SizedBox(height: 10),
            _buildHighlightedText(intro, 
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black),
              highlightColor: Colors.amberAccent
            ),
            const SizedBox(height: 5),
            const Text("(Tap to listen)", style: TextStyle(fontSize: 12, color: Colors.grey)),
          ],
        ),
      ),
    );
  }

  // تحديث فقاعة المحادثة لدعم التلوين
  Widget _buildChatBubble(String sender, String text, {required bool isMe}) {
    return GestureDetector(
      onTap: () => _speak(text),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          mainAxisAlignment: isMe ? MainAxisAlignment.start : MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (isMe) _buildAvatar(sender),
            const SizedBox(width: 8),
            Flexible(
              child: Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: isMe ? Colors.white : Colors.indigo.shade50,
                  borderRadius: BorderRadius.only(
                    topLeft: const Radius.circular(20),
                    topRight: const Radius.circular(20),
                    bottomLeft: Radius.circular(isMe ? 0 : 20),
                    bottomRight: Radius.circular(isMe ? 20 : 0),
                  ),
                  boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 5)],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(sender, style: TextStyle(fontWeight: FontWeight.bold, color: isMe ? Colors.red : Colors.indigo)),
                    const SizedBox(height: 5),
                    _buildHighlightedText(text, 
                      style: const TextStyle(fontSize: 18, color: Colors.black87),
                      highlightColor: Colors.yellowAccent
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 8),
            if (!isMe) _buildAvatar(sender),
          ],
        ),
      ),
    );
  }

  // تحديث نص السرد لدعم التلوين
  Widget _buildStoryText(String text) {
    return GestureDetector(
      onTap: () => _speak(text),
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 15),
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border(left: BorderSide(color: Colors.indigo.shade900, width: 5)),
        ),
        child: _buildHighlightedText(text, 
          style: const TextStyle(fontSize: 18, fontStyle: FontStyle.italic, color: Colors.black87),
          highlightColor: Colors.lightBlueAccent.withOpacity(0.5)
        ),
      ),
    );
  }

  Widget _buildAvatar(String name) {
    return CircleAvatar(backgroundColor: Colors.grey.shade300, child: Text(name[0], style: const TextStyle(color: Colors.black)));
  }

  Widget _buildSceneHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          const Expanded(child: Divider(thickness: 2)),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Text(title, style: TextStyle(color: Colors.indigo.shade900, fontWeight: FontWeight.bold)),
          ),
          const Expanded(child: Divider(thickness: 2)),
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