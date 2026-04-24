import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:video_player/video_player.dart';

class Lesson4Family extends StatefulWidget {
  const Lesson4Family({super.key});

  @override
  State<Lesson4Family> createState() => _Lesson4FamilyState();
}

class _Lesson4FamilyState extends State<Lesson4Family> with SingleTickerProviderStateMixin {
  final FlutterTts _flutterTts = FlutterTts();
  late TabController _tabController;
  
  String? _currentWord;
  int _currentWordIndex = -1;
  String _activeText = "";

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _initTts();
  }

  void _initTts() async {
    await _flutterTts.setLanguage("en-US");
    await _flutterTts.setSpeechRate(0.4);

    _flutterTts.setProgressHandler((String text, int start, int end, String word) {
      if (mounted) {
        setState(() {
          _currentWord = word;
          _currentWordIndex = start;
        });
      }
    });

    _flutterTts.setCompletionHandler(() {
      if (mounted) {
        setState(() {
          _currentWord = null;
          _currentWordIndex = -1;
        });
      }
    });
  }

  Future<void> _speak(String text) async {
    _activeText = text;
    await _flutterTts.stop();
    await _flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 176, 219, 241),
      appBar: AppBar(
        title: const Text("Unit 3: Family", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        bottom: TabBar(
          controller: _tabController,
          labelColor: Colors.blue[800],
          unselectedLabelColor: Colors.grey,
          indicatorColor: Colors.blue[800],
          tabs: const [
            Tab(text: "Fatma's Family"),
            Tab(text: "My Family and Me"),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildFatmaFamilyTab(),
          _buildMyFamilyPoemTab(), // هنا سيظهر الزر
        ],
      ),
    );
  }

  // --- التبويب الأول: عائلة فاطمة (بدون زر فيديو) ---
  Widget _buildFatmaFamilyTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          const Text("Fatma's family", style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
          const SizedBox(height: 25),
          Column(
            children: [
              GestureDetector(onTap: () => _speak("father"), child: _buildMemberIcon("father", Icons.person_outline, Colors.blue[800]!)),
              const SizedBox(height: 15),
              GestureDetector(onTap: () => _speak("mother"), child: _buildMemberIcon("mother", Icons.woman, Colors.pink[700]!)),
            ],
          ),
          const SizedBox(height: 25),
          const Divider(),
          Row(
            children: [
              GestureDetector(onTap: () => _speak("Fatma"), child: _buildMemberIcon("Fatma", Icons.face, Colors.orange)),
              const SizedBox(width: 15),
              Expanded(child: _buildSpeechBubble("I'm Fatma. That's my sister.", alignment: Alignment.centerLeft, color: Colors.blue[50]!)),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              GestureDetector(onTap: () => _speak("brother"), child: _buildMemberIcon("brother", Icons.boy, Colors.green)),
              GestureDetector(onTap: () => _speak("brother"), child: _buildMemberIcon("brother", Icons.boy, Colors.green)),
              GestureDetector(onTap: () => _speak("sister"), child: _buildMemberIcon("sister", Icons.girl, Colors.pink[300]!)),
            ],
          ),
          const SizedBox(height: 10),
          _buildSpeechBubble("These are my brothers.", alignment: Alignment.centerRight, color: Colors.green[50]!),
          const SizedBox(height: 35),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(color: Colors.yellow[100], borderRadius: BorderRadius.circular(10), border: Border.all(color: Colors.orange[200]!)),
            child: Column(
              children: [
                const Text("Grammar Box", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.brown)),
                const SizedBox(height: 10),
                GestureDetector(onTap: () => _speak("How many sisters has Fatma got?"), child: const Text("How many sisters has Fatma got?", style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold))),
                const Divider(color: Colors.orange),
                GestureDetector(onTap: () => _speak("How many brothers have you got?"), child: const Text("How many brothers have you got?", style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold))),
              ],
            ),
          ),
          const SizedBox(height: 25),
          const Text("Family Ages", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 15),
          _buildAgeTree(),
          const SizedBox(height: 30),
          _buildBottomSummary("Fuad and Hassan are Fatma's brothers."),
          const SizedBox(height: 10),
          _buildBottomSummary("Amna is Fatma's sister."),
        ],
      ),
    );
  }

  // --- التبويب الثاني: القصيدة مع زر الفيديو في الأسفل ---
  Widget _buildMyFamilyPoemTab() {
    const String poem = "My brothers are big\nand my sisters are small.\nMy mother is short\nand my father is tall.\nWe live in a white house\nnext to the sea.\nWe're all very happy,\nmy family and me.";
    
    return Stack(
      children: [
        Column(
          children: [
            Expanded(child: Container(color: const Color(0xFFE3F2FD))),
            Expanded(child: Container(color: const Color(0xFFFFF3E0))),
          ],
        ),
        Column(
          children: [
            Expanded(
              child: Center(
                child: Container(
                  margin: const EdgeInsets.all(20),
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(15)),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text("My family and me", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 15),
                      GestureDetector(onTap: () => _speak(poem), child: _buildHighlightedText(poem)),
                      const SizedBox(height: 20),
                      const Icon(Icons.family_restroom, size: 80, color: Colors.brown),
                    ],
                  ),
                ),
              ),
            ),
            // ✅ الزر يظهر هنا فقط في التبويب الثاني
            Padding(
              padding: const EdgeInsets.only(bottom: 30.0, left: 20, right: 20),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const FamilyVideoPlayer(
                          videoPath: 'assets/videos/video/My Family.mp4',
                        ),
                      ),
                    );
                  },
                  icon: const Icon(Icons.play_circle_fill, color: Colors.white),
                  label: const Text("WATCH FAMILY VIDEO", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange[700],
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                    elevation: 5,
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  // الدوال المساعدة (تظل كما هي)
  Widget _buildHighlightedText(String text) {
    List<String> words = text.split(RegExp(r'\s+'));
    int charCount = 0;
    return Wrap(
      alignment: WrapAlignment.center,
      children: words.map((word) {
        bool isCurrent = false;
        if (_currentWord != null && _activeText == text) {
          if (charCount <= _currentWordIndex && _currentWordIndex < charCount + word.length + 1) isCurrent = true;
        }
        charCount += word.length + 1;
        return Text("$word ", style: TextStyle(fontSize: 18, color: isCurrent ? Colors.red : Colors.black, fontWeight: isCurrent ? FontWeight.bold : FontWeight.normal));
      }).toList(),
    );
  }

  Widget _buildMemberIcon(String name, IconData icon, Color color) {
    return Column(children: [Icon(icon, size: 50, color: color), Text(name, style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: color))]);
  }

  Widget _buildSpeechBubble(String text, {required Alignment alignment, required Color color}) {
    return Align(alignment: alignment, child: GestureDetector(onTap: () => _speak(text), child: Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(15), border: Border.all(color: Colors.black12)), child: _buildHighlightedText(text))));
  }

  Widget _buildBottomSummary(String text) {
    return GestureDetector(onTap: () => _speak(text), child: Container(width: double.infinity, padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 15), decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(10), border: Border.all(color: Colors.black12)), child: Text(text, textAlign: TextAlign.center, style: const TextStyle(fontSize: 16, fontStyle: FontStyle.italic, color: Colors.black87))));
  }

  Widget _buildAgeTree() { return Wrap(spacing: 15, children: [_buildAgeItem("Fuad (12)", Colors.green), _buildAgeItem("Fatma (11)", Colors.orange), _buildAgeItem("Hassan (8)", Colors.green), _buildAgeItem("Amna (5)", Colors.pink)]); }
  Widget _buildAgeItem(String info, Color color) { return Text(info, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 16)); }

  @override
  void dispose() {
    _flutterTts.stop();
    _tabController.dispose();
    super.dispose();
  }
}

// كلاس مشغل الفيديو (يظل كما هو)
class FamilyVideoPlayer extends StatefulWidget {
  final String videoPath;
  const FamilyVideoPlayer({super.key, required this.videoPath});
  @override State<FamilyVideoPlayer> createState() => _FamilyVideoPlayerState();
}
class _FamilyVideoPlayerState extends State<FamilyVideoPlayer> {
  late VideoPlayerController _controller;
  @override void initState() {
    super.initState();
    _controller = VideoPlayerController.asset(widget.videoPath)..initialize().then((_) { setState(() {}); _controller.play(); });
  }
  @override Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0),
      body: Center(child: _controller.value.isInitialized ? AspectRatio(aspectRatio: _controller.value.aspectRatio, child: Stack(alignment: Alignment.bottomCenter, children: [VideoPlayer(_controller), VideoProgressIndicator(_controller, allowScrubbing: true)])) : const CircularProgressIndicator(color: Colors.orange)),
      floatingActionButton: FloatingActionButton(onPressed: () { setState(() { _controller.value.isPlaying ? _controller.pause() : _controller.play(); }); }, backgroundColor: Colors.orange, child: Icon(_controller.value.isPlaying ? Icons.pause : Icons.play_arrow)),
    );
  }
  @override void dispose() { _controller.dispose(); super.dispose(); }
}