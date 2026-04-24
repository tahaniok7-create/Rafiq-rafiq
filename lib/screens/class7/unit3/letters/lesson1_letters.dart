import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:video_player/video_player.dart'; // تأكد من إضافة المكتبة

class Lesson1Letters extends StatefulWidget {
  const Lesson1Letters({super.key});

  @override
  State<Lesson1Letters> createState() => _Lesson1LettersState();
}

class _Lesson1LettersState extends State<Lesson1Letters> with SingleTickerProviderStateMixin {
  final FlutterTts _flutterTts = FlutterTts();
  late TabController _tabController;
  String _activeWord = "";

  // --- بيانات التبويب الأول (صورة رقم 10) ---
  final List<Map<String, dynamic>> _tab1Data = [
    {
      'id': '1', 'sound': 'a',
      'words': [
        {'text': 'man', 'icon': Icons.person}, 
        {'text': 'fan', 'icon': Icons.air}, 
        {'text': 'can', 'icon': Icons.inventory}, 
        {'text': 'van', 'icon': Icons.local_shipping}, 
        {'text': 'hand', 'icon': Icons.front_hand}, 
        {'text': 'sand', 'icon': Icons.landscape}, 
      ]
    },
    {
      'id': '2', 'sound': 'a',
      'words': [
        {'text': 'ball', 'icon': Icons.sports_soccer}, 
        {'text': 'wall', 'icon': Icons.reorder}, 
        {'text': 'tall', 'icon': Icons.boy}, 
      ]
    },
    {
      'id': '3', 'sound': 'a-e',
      'words': [
        {'text': 'cake', 'icon': Icons.cake}, 
        {'text': 'gate', 'icon': Icons.door_sliding}, 
        {'text': 'date', 'icon': Icons.eco}, 
      ]
    },
    {
      'id': '', 'sound': '',
      'words': [
        {'text': 'cat', 'icon': Icons.pets}, 
        {'text': 'fall', 'icon': Icons.airline_seat_flat_angled}, 
        {'text': 'face', 'icon': Icons.face}, 
      ]
    }
  ];

  // --- بيانات التبويب الثاني (صورة رقم 11) ---
  final List<Map<String, dynamic>> _tab2Data = [
    {
      'id': '4', 'sound': 'e',
      'words': [
        {'text': 'red', 'icon': Icons.brush, 'color': Colors.red}, 
        {'text': 'bed', 'icon': Icons.bed}, 
        {'text': 'ten', 'icon': Icons.ten_k}, 
      ]
    },
    {
      'id': '5', 'sound': 'i',
      'words': [
        {'text': 'in', 'icon': Icons.all_inbox}, 
        {'text': 'bin', 'icon': Icons.delete}, 
        {'text': 'pin', 'icon': Icons.push_pin}, 
      ]
    },
    {
      'id': '6', 'sound': 'i-e',
      'words': [
        {'text': 'white', 'icon': Icons.circle_outlined}, 
        {'text': 'nine', 'icon': Icons.filter_9}, 
        {'text': 'bike', 'icon': Icons.pedal_bike}, 
      ]
    },
    {
      'id': '7', 'sound': 'o',
      'words': [
        {'text': 'on', 'icon': Icons.upload}, 
        {'text': 'dog', 'icon': Icons.pets}, 
        {'text': 'box', 'icon': Icons.unarchive}, 
      ]
    },
    {
      'id': '8', 'sound': 'u',
      'words': [
        {'text': 'bus', 'icon': Icons.directions_bus}, 
        {'text': 'sun', 'icon': Icons.light_mode, 'color': Colors.orange}, 
        {'text': 'up', 'icon': Icons.arrow_upward}, 
      ]
    },
    {
      'id': '', 'sound': '',
      'words': [
        {'text': 'hen', 'icon': Icons.flutter_dash}, 
        {'text': 'sit', 'icon': Icons.chair}, 
        {'text': 'bite', 'icon': Icons.restaurant}, 
      ]
    },
    {
      'id': '', 'sound': '',
      'words': [
        {'text': 'shop', 'icon': Icons.store}, 
        {'text': 'run', 'icon': Icons.directions_run}, 
      ]
    }
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.4);
  }

  Future<void> _speak(String text) async {
    setState(() => _activeWord = text);
    await _flutterTts.speak(text);
    await Future.delayed(const Duration(milliseconds: 500));
    if (mounted) setState(() => _activeWord = "");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ignore: deprecated_member_use
      backgroundColor: const Color(0xFFFFD1DC).withOpacity(0.5),
      appBar: AppBar(
        title: const Text("Letters and sounds", 
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.black,
          labelColor: Colors.black,
          unselectedLabelColor: Colors.black54,
          tabs: const [
            Tab(text: "Page 10"),
            Tab(text: "Page 11"),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildPageList(_tab1Data),
          _buildPageList(_tab2Data, isPage11: true), // تم تمرير بارامتر لمعرفة الصفحة 11
        ],
      ),
    );
  }

  // تم تحديث الدالة لتقبل زر الفيديو
  Widget _buildPageList(List<Map<String, dynamic>> data, {bool isPage11 = false}) {
    return ListView(
      padding: const EdgeInsets.all(10),
      children: [
        ...data.map((soundData) => _buildSoundRow(soundData)).toList(),
        if (isPage11) // إذا كانت الصفحة 11، أضف زر الفيديو في النهاية
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: ElevatedButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const VideoPlayerScreen(assetPath: 'assets/videos/video/sond.mp4')),
                );
              },
              icon: const Icon(Icons.play_circle_fill, size: 30),
              label: const Text("Watch Video", style: TextStyle(fontSize: 18)),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 15),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildSoundRow(Map<String, dynamic> data) {
    return Column(
      children: [
        if (data['sound'].isNotEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (data['id'].isNotEmpty) 
                    Text("${data['id']}   ", style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 2),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.black),
                    color: Colors.white,
                  ),
                  child: Text(data['sound'], style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          ),
        Wrap(
          children: (data['words'] as List).map((word) => _buildWordCard(word)).toList(),
        ),
        const SizedBox(height: 10),
      ],
    );
  }

  Widget _buildWordCard(Map<String, dynamic> word) {
    bool isActive = _activeWord == word['text'];
    double width = (MediaQuery.of(context).size.width - 40) / 3;

    return GestureDetector(
      onTap: () => _speak(word['text']),
      child: Container(
        width: width,
        height: width *0.6, 
        decoration: BoxDecoration(
          // ignore: deprecated_member_use
          color: isActive ? Colors.yellow.withOpacity(0.4) : Colors.white,
          border: Border.all(color: Colors.black, width: 0.8),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(word['icon'], size: 35, color: word['color'] ?? Colors.black87),
            const SizedBox(height: 2),
            Text(
              word['text'],
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }
}

// صفحة بسيطة لتشغيل الفيديو
class VideoPlayerScreen extends StatefulWidget {
  final String assetPath;
  const VideoPlayerScreen({super.key, required this.assetPath});

  @override
  State<VideoPlayerScreen> createState() => _VideoPlayerScreenState();
}

class _VideoPlayerScreenState extends State<VideoPlayerScreen> {
  late VideoPlayerController _controller;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.asset(widget.assetPath)
      ..initialize().then((_) {
        setState(() {});
        _controller.play();
      });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.black, foregroundColor: Colors.white),
      backgroundColor: Colors.black,
      body: Center(
        child: _controller.value.isInitialized
            ? AspectRatio(
                aspectRatio: _controller.value.aspectRatio,
                child: VideoPlayer(_controller),
              )
            : const CircularProgressIndicator(),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            _controller.value.isPlaying ? _controller.pause() : _controller.play();
          });
        },
        child: Icon(_controller.value.isPlaying ? Icons.pause : Icons.play_arrow),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}