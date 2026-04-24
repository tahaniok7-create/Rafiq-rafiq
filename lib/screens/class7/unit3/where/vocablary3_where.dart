import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:video_player/video_player.dart';

class Vocablary3Where extends StatefulWidget {
  const Vocablary3Where({super.key});

  @override
  State<Vocablary3Where> createState() => _Vocablary3WhereState();
}

class _Vocablary3WhereState extends State<Vocablary3Where> {
  final FlutterTts _tts = FlutterTts();

  @override
  void initState() {
    super.initState();
    _tts.setLanguage("en-US");
    _tts.setSpeechRate(0.4);
  }

  void _speak(String text) async {
    await _tts.stop();
    await _tts.speak(text);
  }

  final List<Map<String, String>> arabicCountries = [
    {"name": "Egypt", "flag": "🇪🇬"}, {"name": "Jordan", "flag": "🇯🇴"},
    {"name": "Iraq", "flag": "🇮🇶"}, {"name": "Yemen", "flag": "🇾🇪"},
    {"name": "Saudi Arabia", "flag": "🇸🇦"}, {"name": "Palestine", "flag": "🇵🇸"},
    {"name": "Syria", "flag": "🇸🇾"}, {"name": "Lebanon", "flag": "🇱🇧"},
    {"name": "United Arab Emirates", "flag": "🇦🇪"}, {"name": "Kuwait", "flag": "🇰🇼"},
    {"name": "Oman", "flag": "🇴🇲"}, {"name": "Qatar", "flag": "🇶🇦"},
    {"name": "Bahrain", "flag": "🇧🇭"}, {"name": "Morocco", "flag": "🇲🇦"},
    {"name": "Algeria", "flag": "🇩🇿"}, {"name": "Tunisia", "flag": "🇹🇳"},
    {"name": "Libya", "flag": "🇱🇾"}, {"name": "Sudan", "flag": "🇸🇩"},
    {"name": "Mauritania", "flag": "🇲🇷"}, {"name": "Somalia", "flag": "🇸🇴"},
  ];

  final List<Map<String, String>> europeanCountries = [
    {"name": "England", "flag": "🇬🇧"}, {"name": "France", "flag": "🇫🇷"},
    {"name": "Germany", "flag": "🇩🇪"}, {"name": "Italy", "flag": "🇮🇹"},
    {"name": "Spain", "flag": "🇪🇸"}, {"name": "Portugal", "flag": "🇵🇹"},
    {"name": "Netherlands", "flag": "🇳🇱"}, {"name": "Belgium", "flag": "🇧🇪"},
    {"name": "Switzerland", "flag": "🇨🇭"}, {"name": "Austria", "flag": "🇦🇹"},
    {"name": "Sweden", "flag": "🇸🇪"}, {"name": "Norway", "flag": "🇳🇴"},
    {"name": "Denmark", "flag": "🇩🇰"}, {"name": "Finland", "flag": "🇫🇮"},
    {"name": "Greece", "flag": "🇬🇷"}, {"name": "Turkey", "flag": "🇹🇷"},
    {"name": "Poland", "flag": "🇵🇱"}, {"name": "Ireland", "flag": "🇮🇪"},
    {"name": "Czech Republic", "flag": "🇨🇿"}, {"name": "Hungary", "flag": "🇭🇺"},
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: const Color(0xFFF5F7FA),
        appBar: AppBar(
          title: const Text("Countries Vocabulary", style: TextStyle(fontWeight: FontWeight.bold)),
          backgroundColor: const Color.fromARGB(255, 140, 154, 232),
          centerTitle: true,
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.public), text: "Arab World"),
              Tab(icon: Icon(Icons.euro), text: "Europe"),
            ],
            indicatorColor: Colors.orange,
            indicatorWeight: 4,
          ),
        ),
        body: TabBarView(
          children: [
            _buildCountryGrid(arabicCountries, Colors.green.shade50, Colors.green.shade700),
            _buildCountryGrid(europeanCountries, Colors.blue.shade50, Colors.blue.shade700),
          ],
        ),

        // --- الزر الثابت في الأسفل ---
        persistentFooterAlignment: AlignmentDirectional.center,
        persistentFooterButtons: [
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const VideoPlayerScreen(
                    videoPath: 'assets/videos/video/Where are you from_ Song(720P_HD).mp4',
                  ),
                ),
              );
            },
            child: Container(
              width: MediaQuery.of(context).size.width * 0.4, // عرض الزر 80% من الشاشة
              height: 40,
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [Colors.orange, Colors.deepOrange]),
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(
                    color: Colors.orange.withOpacity(0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.play_circle_fill, color: Colors.white, size: 24),
                  SizedBox(width: 10),
                  Text(
                    "WATCH LESSON VIDEO",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 10,
                      letterSpacing: 1.1,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCountryGrid(List<Map<String, String>> countries, Color bgColor, Color textColor) {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 15,
        mainAxisSpacing: 15,
        childAspectRatio: 1.7,
      ),
      itemCount: countries.length,
      itemBuilder: (context, index) {
        final country = countries[index];
        return InkWell(
          onTap: () => _speak(country['name']!),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: bgColor, width: 2),
              boxShadow: [
                BoxShadow(
                  color: textColor.withOpacity(0.05),
                  blurRadius: 5,
                  offset: const Offset(0, 2),
                )
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(country['flag']!, style: const TextStyle(fontSize: 32)),
                const SizedBox(height: 5),
                Text(
                  country['name']!,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: textColor,
                  ),
                ),
                const Icon(Icons.volume_up, size: 12, color: Colors.grey),
              ],
            ),
          ),
        );
      },
    );
  }
}

// كلاس الفيديو يظل كما هو
class VideoPlayerScreen extends StatefulWidget {
  final String videoPath;
  const VideoPlayerScreen({super.key, required this.videoPath});

  @override
  State<VideoPlayerScreen> createState() => _VideoPlayerScreenState();
}

class _VideoPlayerScreenState extends State<VideoPlayerScreen> {
  late VideoPlayerController _controller;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.asset(widget.videoPath)
      ..initialize().then((_) {
        setState(() {});
        _controller.play();
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0),
      body: Center(
        child: _controller.value.isInitialized
            ? AspectRatio(
                aspectRatio: _controller.value.aspectRatio,
                child: Stack(
                  alignment: Alignment.bottomCenter,
                  children: [
                    VideoPlayer(_controller),
                    VideoProgressIndicator(_controller, allowScrubbing: true),
                  ],
                ),
              )
            : const CircularProgressIndicator(color: Colors.orange),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.orange,
        onPressed: () {
          setState(() {
            _controller.value.isPlaying ? _controller.pause() : _controller.play();
          });
        },
        child: Icon(_controller.value.isPlaying ? Icons.pause : Icons.play_arrow),
      ),
    );
  }
}