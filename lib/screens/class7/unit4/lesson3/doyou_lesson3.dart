import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:video_player/video_player.dart';

class DoYouLesson3 extends StatefulWidget {
  const DoYouLesson3({super.key});

  @override
  State<DoYouLesson3> createState() => _DoYouLesson3State();
}

class _DoYouLesson3State extends State<DoYouLesson3> {
  final FlutterTts _flutterTts = FlutterTts();
  late VideoPlayerController _videoController;
  bool _isVideoInitialized = false;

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
    _flutterTts.setPitch(1.0);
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
    _videoController = VideoPlayerController.asset('assets/videos/video/Present Simple.mp4')
      ..initialize().then((_) {
        if (mounted) setState(() => _isVideoInitialized = true);
      }).catchError((e) {
        debugPrint("Video Error: $e");
        return null; 
      });
  }

  Future<void> _speak(String text) async {
    await _flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: const Color(0xFFE1F5FE), // لون الكتاب الأصلي
        appBar: AppBar(
          title: const Text("Unit 4 - Lesson 3", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
          backgroundColor: Colors.white,
          elevation: 2,
          bottom: const TabBar(
            labelColor: Colors.blueAccent,
            unselectedLabelColor: Colors.grey,
            indicatorWeight: 3,
            tabs: [
              Tab(icon: Icon(Icons.menu_book_rounded), text: "Conversation"),
              Tab(icon: Icon(Icons.auto_awesome_rounded), text: "Grammar Master"),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildReadingTab(),
            _buildGrammarTab(),
          ],
        ),
      ),
    );
  }

  // --- شاشة القراءة (التصميم الأصلي المطور) ---
  Widget _buildReadingTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          _buildCompactHeaderTable(),
          const SizedBox(height: 25),
          _buildConversationSection(
            question: "Do you want a date?",
            answer: "Yes, please. I like dates.",
            imageLeft: "🧒",
            imageRight: "👦",
            fruitIcon: "🟤",
          ),
          const Divider(height: 40, thickness: 1, indent: 50, endIndent: 50),
          _buildConversationSection(
            question: "Do you want an apple?",
            answer: "No, thanks. I don't like apples.",
            imageLeft: "👧",
            imageRight: "🧒",
            fruitIcon: "🍎",
          ),
        ],
      ),
    );
  }

  // --- شاشة القاعدة الاحترافية (Grammar Lab) ---
  Widget _buildGrammarTab() {
    return Stack(
      children: [
        SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSectionHeader("Indefinite Articles: A vs AN", Icons.stars_rounded),
              
              _buildGrammarCard(
                title: "1. The Rule 📏",
                english: "Use 'a' or 'an' for ONE singular thing.",
                arabic: "نستخدم a أو an لشيء واحد مفرد فقط.",
              ),

              _buildGrammarCard(
                title: "2. Use 'A' 🅰️",
                english: "Before Consonants (b, c, d, f, g...).",
                arabic: "قبل الحروف الساكنة.",
                examples: [
                  {"en": "A car 🚗", "ar": "سيارة"},
                  {"en": "A book 📚", "ar": "كتاب"},
                  {"en": "A teacher 👩‍🏫", "ar": "معلمة"},
                ],
              ),

              _buildGrammarCard(
                title: "3. Use 'AN' 🅾️",
                english: "Before Vowels (a, e, i, o, u).",
                arabic: "قبل حروف العلة (أصوات العلة).",
                examples: [
                  {"en": "An apple 🍎", "ar": "تفاحة"},
                  {"en": "An orange 🍊", "ar": "برتقالة"},
                  {"en": "An elephant 🐘", "ar": "فيل"},
                  {"en": "An umbrella ☂️", "ar": "مظلة"},
                ],
              ),

              _buildGrammarCard(
                title: "4. Pro Tip! 💡",
                english: "It is about the SOUND, not the letter.",
                arabic: "العبرة بالصوت وليس بالحرف الأول.",
                examples: [
                  {"en": "An hour ⏱️", "ar": "ساعة (حرف H صامت)"},
                ],
              ),
            ],
          ),
        ),
        _buildFloatingVideoButton(),
      ],
    );
  }

  // --- مكونات واجهة المستخدم المخصصة ---

  Widget _buildSectionHeader(String title, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Icon(icon, color: Colors.blueAccent),
          const SizedBox(width: 8),
          Text(title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.blueGrey)),
        ],
      ),
    );
  }

  Widget _buildGrammarCard({required String title, required String english, required String arabic, List<Map<String, String>>? examples}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.blueAccent, fontSize: 18)),
          const SizedBox(height: 8),
          _buildHighlightableText(english, arabic),
          if (examples != null) ...[
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 8.0),
              child: Divider(color: Colors.black12),
            ),
            ...examples.map((ex) => Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: _buildHighlightableText(ex['en']!, ex['ar']!),
            )),
          ]
        ],
      ),
    );
  }

  Widget _buildHighlightableText(String english, String arabic) {
    bool isSpeaking = _currentlySpokenText == english;
    return GestureDetector(
      onTap: () => _speak(english),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          isSpeaking && _endOffset > 0
              ? RichText(
                  text: TextSpan(
                    style: const TextStyle(fontSize: 16, color: Colors.black87, fontWeight: FontWeight.w500),
                    children: [
                      TextSpan(text: english.substring(0, _startOffset)),
                      TextSpan(
                        text: english.substring(_startOffset, _endOffset),
                        style: const TextStyle(backgroundColor: Colors.yellow, color: Colors.black, fontWeight: FontWeight.bold),
                      ),
                      TextSpan(text: english.substring(_endOffset)),
                    ],
                  ),
                )
              : Text(english, style: const TextStyle(fontSize: 16, color: Colors.black87, fontWeight: FontWeight.w500)),
          Text(arabic, style: TextStyle(fontSize: 12, color: Colors.grey.shade400, fontStyle: FontStyle.italic)),
        ],
      ),
    );
  }

  Widget _buildCompactHeaderTable() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15), border: Border.all(color: Colors.blue.withOpacity(0.1))),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _badge("a", "date 🟤"),
          _badge("an", "apple 🍎"),
          _badge("an", "orange 🍊"),
        ],
      ),
    );
  }

  Widget _badge(String article, String noun) {
    return Column(
      children: [
        Text(article, style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 20)),
        Text(noun, style: const TextStyle(fontWeight: FontWeight.w600)),
      ],
    );
  }

  Widget _buildConversationSection({required String question, required String answer, required String imageLeft, required String imageRight, required String fruitIcon}) {
    return Column(
      children: [
        GestureDetector(
          onTap: () => _speak(question),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Container(
              padding: const EdgeInsets.all(12),
              margin: const EdgeInsets.only(left: 20, right: 60),
              decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20), bottomRight: Radius.circular(20))),
              child: _buildHighlightableText(question, "هل تريد...؟"),
            ),
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(imageLeft, style: const TextStyle(fontSize: 70)),
            Padding(padding: const EdgeInsets.symmetric(horizontal: 15), child: Text(fruitIcon, style: const TextStyle(fontSize: 30))),
            Text(imageRight, style: const TextStyle(fontSize: 70)),
          ],
        ),
        GestureDetector(
          onTap: () => _speak(answer),
          child: Align(
            alignment: Alignment.centerRight,
            child: Container(
              padding: const EdgeInsets.all(12),
              margin: const EdgeInsets.only(right: 20, left: 60),
              decoration: BoxDecoration(color: Colors.green.shade50, borderRadius: const BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20), bottomLeft: Radius.circular(20))),
              child: _buildHighlightableText(answer, "نعم / لا"),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildFloatingVideoButton() {
    return Positioned(
      bottom: 20,
      left: 20,
      right: 20,
      child: ElevatedButton.icon(
        onPressed: _showVideoModal,
        icon: const Icon(Icons.play_circle_filled, size: 28),
        label: const Text("Watch Grammar Video", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.redAccent,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 15),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
          elevation: 5,
        ),
      ),
    );
  }

  void _showVideoModal() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.black,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(25))),
      builder: (context) => StatefulBuilder(
        builder: (context, setModalState) => SizedBox(
          height: MediaQuery.of(context).size.height * 0.45,
          child: Column(
            children: [
              const SizedBox(height: 10),
              Container(width: 40, height: 5, decoration: BoxDecoration(color: Colors.white30, borderRadius: BorderRadius.circular(10))),
              Expanded(
                child: _isVideoInitialized
                    ? Center(child: AspectRatio(aspectRatio: _videoController.value.aspectRatio, child: VideoPlayer(_videoController)))
                    : const Center(child: CircularProgressIndicator(color: Colors.white)),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 20),
                child: FloatingActionButton(
                  backgroundColor: Colors.white,
                  child: Icon(_videoController.value.isPlaying ? Icons.pause : Icons.play_arrow, color: Colors.black),
                  onPressed: () => setModalState(() => _videoController.value.isPlaying ? _videoController.pause() : _videoController.play()),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _flutterTts.stop();
    _videoController.dispose();
    super.dispose();
  }
}