import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:video_player/video_player.dart';

class PresentVocabulary1 extends StatefulWidget {
  const PresentVocabulary1({super.key});

  @override
  State<PresentVocabulary1> createState() => _PresentVocabulary1State();
}

class _PresentVocabulary1State extends State<PresentVocabulary1> {
  final FlutterTts _flutterTts = FlutterTts();
  VideoPlayerController? _videoController;
  bool _isVideoInitialized = false;
  bool _showVideoPlayer = false;
  int? _selectedIndex;

  // قائمة 50 فعل منتظم
  final List<Map<String, String>> regularVerbs = [
    {"v1": "play", "v2": "played", "v3": "played", "tr": "يلعب"},
    {"v1": "walk", "v2": "walked", "v3": "walked", "tr": "يمشي"},
    {"v1": "visit", "v2": "visited", "v3": "visited", "tr": "يزور"},
    {"v1": "watch", "v2": "watched", "v3": "watched", "tr": "يشاهد"},
    {"v1": "clean", "v2": "cleaned", "v3": "cleaned", "tr": "ينظف"},
    {"v1": "help", "v2": "helped", "v3": "helped", "tr": "يساعد"},
    {"v1": "cook", "v2": "cooked", "v3": "cooked", "tr": "يطبخ"},
    {"v1": "work", "v2": "worked", "v3": "worked", "tr": "يعمل"},
    {"v1": "stay", "v2": "stayed", "v3": "stayed", "tr": "يبقي"},
    {"v1": "look", "v2": "looked", "v3": "looked", "tr": "ينظر"},
    {"v1": "listen", "v2": "listened", "v3": "listened", "tr": "يستمع"},
    {"v1": "open", "v2": "opened", "v3": "opened", "tr": "يفتح"},
    {"v1": "close", "v2": "closed", "v3": "closed", "tr": "يغلق"},
    {"v1": "start", "v2": "started", "v3": "started", "tr": "يبدأ"},
    {"v1": "finish", "v2": "finished", "v3": "finished", "tr": "ينهي"},
    {"v1": "talk", "v2": "talked", "v3": "talked", "tr": "يتحدث"},
    {"v1": "call", "v2": "called", "v3": "called", "tr": "يتصل"},
    {"v1": "ask", "v2": "asked", "v3": "asked", "tr": "يسأل"},
    {"v1": "answer", "v2": "answered", "v3": "answered", "tr": "يجيب"},
    {"v1": "live", "v2": "lived", "v3": "lived", "tr": "يعيش"},
    {"v1": "love", "v2": "loved", "v3": "loved", "tr": "يحب"},
    {"v1": "use", "v2": "used", "v3": "used", "tr": "يستخدم"},
    {"v1": "wait", "v2": "waited", "v3": "waited", "tr": "ينتظر"},
    {"v1": "travel", "v2": "traveled", "v3": "traveled", "tr": "يسافر"},
    {"v1": "smile", "v2": "smiled", "v3": "smiled", "tr": "يبتسم"},
    {"v1": "laugh", "v2": "laughed", "v3": "laughed", "tr": "يضحك"},
    {"v1": "dance", "v2": "danced", "v3": "danced", "tr": "يرقص"},
    {"v1": "learn", "v2": "learned", "v3": "learned", "tr": "يتعلم"},
    {"v1": "need", "v2": "needed", "v3": "needed", "tr": "يحتاج"},
    {"v1": "want", "v2": "wanted", "v3": "wanted", "tr": "يريد"},
    {"v1": "change", "v2": "changed", "v3": "changed", "tr": "يغير"},
    {"v1": "happen", "v2": "happened", "v3": "happened", "tr": "يحدث"},
    {"v1": "follow", "v2": "followed", "v3": "followed", "tr": "يتبع"},
    {"v1": "stop", "v2": "stopped", "v3": "stopped", "tr": "يتوقف"},
    {"v1": "move", "v2": "moved", "v3": "moved", "tr": "ينقل/يتحرك"},
    {"v1": "show", "v2": "showed", "v3": "showed", "tr": "يوضح"},
    {"v1": "try", "v2": "tried", "v3": "tried", "tr": "يحاول"},
    {"v1": "save", "v2": "saved", "v3": "saved", "tr": "يحفظ"},
    {"v1": "plan", "v2": "planned", "v3": "planned", "tr": "يخطط"},
    {"v1": "jump", "v2": "jumped", "v3": "jumped", "tr": "يقفز"},
    {"v1": "push", "v2": "pushed", "v3": "pushed", "tr": "يدفع"},
    {"v1": "pull", "v2": "pulled", "v3": "pulled", "tr": "يسحب"},
    {"v1": "miss", "v2": "missed", "v3": "missed", "tr": "يفتقد"},
    {"v1": "enjoy", "v2": "enjoyed", "v3": "enjoyed", "tr": "يستمتع"},
    {"v1": "rain", "v2": "rained", "v3": "rained", "tr": "تمطر"},
    {"v1": "climb", "v2": "climbed", "v3": "climbed", "tr": "يتسلق"},
    {"v1": "paint", "v2": "painted", "v3": "painted", "tr": "يلون"},
    {"v1": "brush", "v2": "brushed", "v3": "brushed", "tr": "يمشط/ينظف"},
    {"v1": "check", "v2": "checked", "v3": "checked", "tr": "يفحص"},
    {"v1": "kiss", "v2": "kissed", "v3": "kissed", "tr": "يقبل"},
  ];

  // قائمة 50 فعل شاذ
  final List<Map<String, String>> irregularVerbs = [
    {"v1": "go", "v2": "went", "v3": "gone", "tr": "يذهب"},
    {"v1": "come", "v2": "came", "v3": "come", "tr": "يأتي"},
    {"v1": "eat", "v2": "ate", "v3": "eaten", "tr": "يأكل"},
    {"v1": "drink", "v2": "drank", "v3": "drunk", "tr": "يشرب"},
    {"v1": "see", "v2": "saw", "v3": "seen", "tr": "يرى"},
    {"v1": "hear", "v2": "heard", "v3": "heard", "tr": "يسمع"},
    {"v1": "do", "v2": "did", "v3": "done", "tr": "يفعل"},
    {"v1": "have", "v2": "had", "v3": "had", "tr": "يملك"},
    {"v1": "be (am/is)", "v2": "was", "v3": "been", "tr": "يكون"},
    {"v1": "be (are)", "v2": "were", "v3": "been", "tr": "يكونون"},
    {"v1": "write", "v2": "wrote", "v3": "written", "tr": "يكتب"},
    {"v1": "read", "v2": "read", "v3": "read", "tr": "يقرأ"},
    {"v1": "speak", "v2": "spoke", "v3": "spoken", "tr": "يتحدث"},
    {"v1": "take", "v2": "took", "v3": "taken", "tr": "يأخذ"},
    {"v1": "give", "v2": "gave", "v3": "given", "tr": "يعطي"},
    {"v1": "buy", "v2": "bought", "v3": "bought", "tr": "يشتري"},
    {"v1": "sell", "v2": "sold", "v3": "sold", "tr": "يبيع"},
    {"v1": "make", "v2": "made", "v3": "made", "tr": "يصنع"},
    {"v1": "break", "v2": "broke", "v3": "broken", "tr": "يكسر"},
    {"v1": "build", "v2": "built", "v3": "built", "tr": "يبني"},
    {"v1": "run", "v2": "ran", "v3": "run", "tr": "يجري"},
    {"v1": "swim", "v2": "swam", "v3": "swum", "tr": "يسبح"},
    {"v1": "drive", "v2": "drove", "v3": "driven", "tr": "يقود"},
    {"v1": "ride", "v2": "rode", "v3": "ridden", "tr": "يركب"},
    {"v1": "sleep", "v2": "slept", "v3": "slept", "tr": "ينام"},
    {"v1": "wake", "v2": "woke", "v3": "woken", "tr": "يستيقظ"},
    {"v1": "get", "v2": "got", "v3": "gotten", "tr": "يحصل"},
    {"v1": "know", "v2": "knew", "v3": "known", "tr": "يعرف"},
    {"v1": "think", "v2": "thought", "v3": "thought", "tr": "يفكر"},
    {"v1": "bring", "v2": "brought", "v3": "brought", "tr": "يحضر"},
    {"v1": "catch", "v2": "caught", "v3": "caught", "tr": "يمسك"},
    {"v1": "fly", "v2": "flew", "v3": "flown", "tr": "يطير"},
    {"v1": "forget", "v2": "forgot", "v3": "forgotten", "tr": "ينسى"},
    {"v1": "send", "v2": "sent", "v3": "sent", "tr": "يرسل"},
    {"v1": "spend", "v2": "spent", "v3": "spent", "tr": "يقضي"},
    {"v1": "win", "v2": "won", "v3": "won", "tr": "يفوز"},
    {"v1": "lose", "v2": "lost", "v3": "lost", "tr": "يخسر"},
    {"v1": "fall", "v2": "fell", "v3": "fallen", "tr": "يسقط"},
    {"v1": "feel", "v2": "felt", "v3": "felt", "tr": "يشعر"},
    {"v1": "find", "v2": "found", "v3": "found", "tr": "يجد"},
    {"v1": "keep", "v2": "kept", "v3": "kept", "tr": "يحتفظ"},
    {"v1": "leave", "v2": "left", "v3": "left", "tr": "يغادر"},
    {"v1": "pay", "v2": "paid", "v3": "paid", "tr": "يدفع"},
    {"v1": "say", "v2": "said", "v3": "said", "tr": "يقول"},
    {"v1": "steal", "v2": "stole", "v3": "stolen", "tr": "يسرق"},
    {"v1": "tell", "v2": "told", "v3": "told", "tr": "يخبر"},
    {"v1": "understand", "v2": "understood", "v3": "understood", "tr": "يفهم"},
    {"v1": "wear", "v2": "wore", "v3": "worn", "tr": "يرتدي"},
    {"v1": "sing", "v2": "sang", "v3": "sung", "tr": "يغني"},
    {"v1": "choose", "v2": "chose", "v3": "chosen", "tr": "يختار"},
  ];

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.8); // تم التسريع لزيادة الحيوية
  }

  void _toggleVideo() {
    if (_videoController == null) {
      _videoController = VideoPlayerController.asset("assets/videos/video/english verbs song.mp4")
        ..initialize().then((_) {
          setState(() {
            _isVideoInitialized = true;
            _showVideoPlayer = true;
            _videoController!.play();
          });
        }).catchError((error) {
          debugPrint("Video Error: $error");
        });
    } else {
      setState(() {
        _showVideoPlayer = !_showVideoPlayer;
        _showVideoPlayer ? _videoController!.play() : _videoController!.pause();
      });
    }
  }

  Future<void> _speakVerb(Map<String, String> verb, int index) async {
    setState(() => _selectedIndex = index);
    await _flutterTts.stop();
    await _flutterTts.speak("${verb['v1']}, ${verb['v2']}, ${verb['v3']}");
  }

  @override
  void dispose() {
    _videoController?.dispose();
    _flutterTts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: const Color(0xFFF8FAFC),
        appBar: AppBar(
          title: const Text("Verb Bank (100 Verbs)", style: TextStyle(fontWeight: FontWeight.bold)),
          elevation: 0,
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          bottom: const TabBar(
            tabs: [Tab(text: "Regular (50)"), Tab(text: "Irregular (50)")],
            indicatorColor: Colors.indigo,
            labelColor: Colors.indigo,
            unselectedLabelColor: Colors.grey,
            labelStyle: TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
        body: Column(
          children: [
            _buildVideoSection(),
            Expanded(
              child: TabBarView(
                children: [
                  _buildVerbList(regularVerbs, Colors.blue, 0),
                  _buildVerbList(irregularVerbs, Colors.orange, 1000),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildVideoSection() {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 400),
      margin: const EdgeInsets.all(16),
      height: _showVideoPlayer ? 220 : 60,
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(15),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 10)],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(15),
        child: Stack(
          children: [
            if (_showVideoPlayer && _isVideoInitialized)
              VideoPlayer(_videoController!)
            else
              const Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.play_circle_outline, color: Colors.white70),
                    SizedBox(width: 8),
                    Text("Watch Verb Song", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            Positioned(
              right: 10,
              top: _showVideoPlayer ? 10 : 5,
              child: IconButton(
                icon: Icon(_showVideoPlayer ? Icons.close : Icons.expand_more, color: Colors.white, size: 24),
                onPressed: _toggleVideo,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildVerbList(List<Map<String, String>> verbs, Color color, int offset) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: verbs.length,
      itemBuilder: (context, index) {
        final verb = verbs[index];
        bool isSelected = _selectedIndex == (index + offset);
        return GestureDetector(
          onTap: () => _speakVerb(verb, index + offset),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isSelected ? color.withOpacity(0.08) : Colors.white,
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: isSelected ? color : Colors.grey.shade200, width: 1.5),
              boxShadow: isSelected ? [] : [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 5, offset: const Offset(0, 2))],
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _verbCell("Present", verb['v1']!, isSelected, color),
                    Icon(Icons.chevron_right, size: 16, color: color.withOpacity(0.3)),
                    _verbCell("Past", verb['v2']!, isSelected, color),
                    Icon(Icons.chevron_right, size: 16, color: color.withOpacity(0.3)),
                    _verbCell("Participle", verb['v3']!, isSelected, color),
                  ],
                ),
                const Divider(height: 24, thickness: 0.5),
                Text(
                  verb['tr']!,
                  style: TextStyle(
                    color: isSelected ? color : Colors.grey.shade600,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    fontFamily: 'Tajawal', // اختيار خط عربي إذا كان متوفراً
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _verbCell(String label, String word, bool selected, Color color) {
    return Expanded(
      child: Column(
        children: [
          Text(label, style: TextStyle(fontSize: 9, color: selected ? color.withOpacity(0.7) : Colors.grey, letterSpacing: 0.5)),
          const SizedBox(height: 4),
          Text(
            word,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: selected ? color : Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}