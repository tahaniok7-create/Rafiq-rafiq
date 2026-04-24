import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class HassanLesson3 extends StatefulWidget {
  const HassanLesson3({super.key});

  @override
  State<HassanLesson3> createState() => _HassanLesson3State();
}

class _HassanLesson3State extends State<HassanLesson3> {
  final FlutterTts _flutterTts = FlutterTts();
  
  String? _currentWord;
  int? _highlightedLineIndex;
  bool _isPlayingAll = false; 

  final List<String> songLyrics = [
    "Where, oh where, is he, is he?",
    "Where, oh where, is he?",
    "Is he here, is he there?",
    "Is he really anywhere?",
    "Tell me, where, oh where, is he?",
    "", 
    "Is he sitting in the park?",
    "No, it's late. It's getting dark.",
    "Tell me, where, oh where, is he?",
    "Is he sitting by the sea?",
    "Is he watching the TV?",
    "Tell me, where, oh where, can he be?"
  ];

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.38); 
    _flutterTts.setPitch(1.0);

    // معالج تلوين الكلمات
    _flutterTts.setProgressHandler((String text, int start, int end, String word) {
      if (mounted) {
        setState(() {
          _currentWord = word.replaceAll(RegExp(r'[?.,]'), '');
        });
      }
    });

    _flutterTts.setCompletionHandler(() {
      if (mounted) {
        setState(() {
          _currentWord = null;
          if (!_isPlayingAll) _highlightedLineIndex = null;
        });
      }
    });
  }

  // نطق سطر واحد (عند الضغط اليدوي)
  Future<void> _speakSingleLine(String text, int index) async {
    if (text.isEmpty || _isPlayingAll) return;
    
    await _flutterTts.stop();
    setState(() {
      _highlightedLineIndex = index;
    });
    await _flutterTts.speak(text);
  }

  // تشغيل الأغنية كاملة بشكل مرتب ومتسلسل ✅
  Future<void> _playFullSong() async {
    if (_isPlayingAll) return;

    setState(() => _isPlayingAll = true);
    
    for (int i = 0; i < songLyrics.length; i++) {
      if (!mounted || !_isPlayingAll) break;

      if (songLyrics[i].isNotEmpty) {
        setState(() {
          _highlightedLineIndex = i;
          _currentWord = ""; 
        });

        await _flutterTts.speak(songLyrics[i]);

        // انتظار ذكي: نحسب الوقت بناءً على عدد الحروف وسرعة الـ TTS
        // لضمان انتهاء الصوت قبل الانتقال للسطر التالي
        int estimatedDuration = (songLyrics[i].length * 95).toInt(); 
        await Future.delayed(Duration(milliseconds: estimatedDuration));
        
        // فاصل مريح بين الأسطر
        await Future.delayed(const Duration(milliseconds: 300));
      } else {
        // وقت إضافي عند وجود سطر فارغ (بين المقاطع)
        await Future.delayed(const Duration(milliseconds: 700));
      }
    }

    if (mounted) {
      setState(() {
        _isPlayingAll = false;
        _highlightedLineIndex = null;
        _currentWord = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: NetworkImage('https://i.pinimg.com/originals/84/0d/7a/840d7a646098056241a376510829d275.jpg'),
            fit: BoxFit.cover,
            opacity: 0.2,
          ),
          color: Color(0xFFFBF8FF),
        ),
        child: CustomScrollView(
          slivers: [
            SliverAppBar(
              expandedHeight: 100,
              pinned: true,
              backgroundColor: Colors.white.withOpacity(0.9),
              elevation: 0,
              flexibleSpace: const FlexibleSpaceBar(
                title: Text("6.5 Sing a song.", 
                  style: TextStyle(color: Colors.purple, fontSize: 16, fontWeight: FontWeight.bold)),
                centerTitle: true,
              ),
              leading: IconButton(
                icon: const Icon(Icons.arrow_back_ios, color: Colors.purple),
                onPressed: () {
                  _flutterTts.stop();
                  Navigator.pop(context);
                },
              ),
            ),

            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                child: Container(
                  padding: const EdgeInsets.all(25),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.95),
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 15)],
                    border: Border.all(color: Colors.purple.withOpacity(0.1), width: 2),
                  ),
                  child: Column(
                    children: [
                      const Text(
                        "Where's Hassan?",
                        style: TextStyle(
                          fontSize: 28, 
                          fontWeight: FontWeight.bold, 
                          fontFamily: 'serif',
                          color: Colors.indigo
                        ),
                      ),
                      const SizedBox(height: 25),
                      ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: songLyrics.length,
                        itemBuilder: (context, index) {
                          if (songLyrics[index].isEmpty) return const SizedBox(height: 20);
                          return _buildInteractiveLine(songLyrics[index], index);
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _isPlayingAll ? () {
          _flutterTts.stop();
          setState(() => _isPlayingAll = false);
        } : _playFullSong,
        label: Text(_isPlayingAll ? "Stop Song" : "Play Full Song"),
        icon: Icon(_isPlayingAll ? Icons.stop_circle_rounded : Icons.play_arrow_rounded),
        backgroundColor: _isPlayingAll ? Colors.redAccent : Colors.purple[400],
      ),
    );
  }

  Widget _buildInteractiveLine(String line, int lineIndex) {
    List<String> words = line.split(' ');
    bool isLineActive = _highlightedLineIndex == lineIndex;

    return GestureDetector(
      onTap: () => _speakSingleLine(line, lineIndex),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Wrap(
          alignment: WrapAlignment.center,
          children: words.map((word) {
            String cleanWord = word.replaceAll(RegExp(r'[?.,]'), '');
            bool isCurrentWord = isLineActive && _currentWord == cleanWord;

            return AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 150),
              style: TextStyle(
                fontSize: 21,
                fontFamily: 'serif',
                fontWeight: isCurrentWord ? FontWeight.bold : FontWeight.w400,
                color: isCurrentWord ? Colors.red : (isLineActive ? Colors.black : Colors.black54),
              ),
              child: Text("$word "),
            );
          }).toList(),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _flutterTts.stop();
    super.dispose();
  }
}