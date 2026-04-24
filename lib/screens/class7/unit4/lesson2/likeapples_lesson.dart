import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:flutter_tts/flutter_tts.dart';

class LikeApplesLesson extends StatefulWidget {
  const LikeApplesLesson({super.key});

  @override
  State<LikeApplesLesson> createState() => _LikeApplesLessonState();
}

class _LikeApplesLessonState extends State<LikeApplesLesson> {
  late VideoPlayerController _controller;
  final FlutterTts _flutterTts = FlutterTts();
  bool _isInitialized = false;

  // متغيرات للتحكم في التلوين
  String? _currentlySpokenText;
  int _startOffset = 0;
  int _endOffset = 0;

  @override
  void initState() {
    super.initState();
    _initTts();
    _initVideo();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setPitch(1.1);
    _flutterTts.setSpeechRate(0.4);

    _flutterTts.setProgressHandler((String text, int start, int end, String word) {
      if (mounted) {
        setState(() {
          _currentlySpokenText = text;
          _startOffset = start;
          _endOffset = end;
        });
      }
    });

    _flutterTts.setCompletionHandler(() {
      if (mounted) {
        setState(() {
          _startOffset = 0;
          _endOffset = 0;
        });
      }
    });
  }

  void _initVideo() {
    try {
      _controller = VideoPlayerController.asset('assets/videos/video/food_song.mp4')
        ..initialize().then((_) {
          if (mounted) setState(() => _isInitialized = true);
        }).catchError((e) {
          // ✅ تم الإصلاح: إرجاع قيمة متوافقة مع FutureOr<Null>
          debugPrint("❌ Video Error: $e");
          return null; 
        });
    } catch (e) {
      debugPrint("⚠️ Unexpected Error: $e");
    }
  }

  Future<void> _speak(String text) async {
    await _flutterTts.speak(text);
  }

  Widget _buildHighlightedText(String text, {required bool isQuestion}) {
    if (_currentlySpokenText == text && _endOffset > 0) {
      return RichText(
        text: TextSpan(
          style: TextStyle(
            fontSize: isQuestion ? 16 : 18,
            fontWeight: isQuestion ? FontWeight.w500 : FontWeight.bold,
            color: isQuestion ? Colors.redAccent : Colors.black,
            fontStyle: isQuestion ? FontStyle.italic : FontStyle.normal,
            height: 1.4,
          ),
          children: [
            TextSpan(text: text.substring(0, _startOffset)),
            TextSpan(
              text: text.substring(_startOffset, _endOffset),
              style: const TextStyle(
                color: Colors.blue, 
                backgroundColor: Colors.yellowAccent,
              ),
            ),
            TextSpan(text: text.substring(_endOffset)),
          ],
        ),
      );
    }
    return Text(
      text,
      style: TextStyle(
        fontSize: isQuestion ? 16 : 18,
        fontWeight: isQuestion ? FontWeight.w500 : FontWeight.bold,
        color: isQuestion ? Colors.redAccent : Colors.black,
        fontStyle: isQuestion ? FontStyle.italic : FontStyle.normal,
        height: 1,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F9FF),
      appBar: AppBar(
        title: const Text("Sing a Song 🎵", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.redAccent,
        centerTitle: true,
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: 120),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  _buildSongCard("I like apples. I like dates.", "🍎🌴", Colors.orange.shade50, isHappy: true),
                  _buildQuestionCard("Do you like apples? Do you like dates?", "❓"),
                  _buildSongCard("Yes. I like apples and I like dates.", "🍎🌴", Colors.green.shade100, isHappy: true),
                  _buildQuestionCard("Do you like bananas? Do you like cakes?", "❓"),
                  _buildSongCard("No. I don't like bananas. And I don't like cakes.", "❌🍌🧁", Colors.blueGrey.shade50, isHappy: false),
                  _buildSongCard("I like apples. I like dates.", "🍎🌴", Colors.green.shade100, isHappy: true),
                ],
              ),
            ),
          ),
          _buildFloatingPlayButton(),
        ],
      ),
    );
  }

  Widget _buildFloatingPlayButton() {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        padding: const EdgeInsets.all(20),
        child: SizedBox(
          width: double.infinity,
          height: 60,
          child: ElevatedButton.icon(
            onPressed: () => _showVideoPlayer(context),
            icon: const Icon(Icons.play_circle_fill, size: 30),
            label: const Text("Watch Song Video"),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.redAccent,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSongCard(String text, String emojis, Color color, {required bool isHappy}) {
    return GestureDetector(
      onTap: () => _speak(text),
      child: Container(
        width: double.infinity,
        margin: const EdgeInsets.only(bottom: 15),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(30),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
        ),
        child: Row(
          children: [
            Text(isHappy ? "😊" : "😠", style: const TextStyle(fontSize: 40)),
            const SizedBox(width: 15),
            Expanded(child: _buildHighlightedText(text, isQuestion: false)),
            const SizedBox(width: 10),
            Text(emojis, style: const TextStyle(fontSize: 30)),
          ],
        ),
      ),
    );
  }

  Widget _buildQuestionCard(String text, String icon) {
    return GestureDetector(
      onTap: () => _speak(text),
      child: Container(
        margin: const EdgeInsets.only(bottom: 15),
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(25)),
        child: Row(
          children: [
            Text(icon, style: const TextStyle(fontSize: 25)),
            const SizedBox(width: 15),
            Expanded(child: _buildHighlightedText(text, isQuestion: true)),
          ],
        ),
      ),
    );
  }

  void _showVideoPlayer(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.black,
      builder: (context) => StatefulBuilder(
        builder: (context, setModalState) => SizedBox( // ✅ تم الإصلاح: استخدام SizedBox بدلاً من Container
          height: MediaQuery.of(context).size.height * 0.45,
          child: Column(
            children: [
              const SizedBox(height: 20),
              Expanded(
                child: Center(
                  child: _isInitialized
                      ? AspectRatio(aspectRatio: _controller.value.aspectRatio, child: VideoPlayer(_controller))
                      : const CircularProgressIndicator(color: Colors.white),
                ),
              ),
              IconButton(
                icon: Icon(_controller.value.isPlaying ? Icons.pause : Icons.play_arrow, color: Colors.white, size: 40),
                onPressed: () {
                  setModalState(() {
                    _controller.value.isPlaying ? _controller.pause() : _controller.play();
                  });
                },
              ),
              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    _flutterTts.stop();
    super.dispose();
  }
}