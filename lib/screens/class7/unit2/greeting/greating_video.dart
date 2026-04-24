import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class GreetingVideoScreen extends StatefulWidget {
  const GreetingVideoScreen({super.key});

  @override
  State<GreetingVideoScreen> createState() => _GreetingVideoScreenState();
}

class _GreetingVideoScreenState extends State<GreetingVideoScreen> {
  late VideoPlayerController _controller;
  bool _isError = false;

  @override
  void initState() {
    super.initState();
    // إعداد المشغل للمسار المحلي للتحيات
    // ملاحظة: تأكد من مطابقة المسار والاسم تماماً كما في المجلد
    _controller = VideoPlayerController.asset('asset/videos/video/greeting song.mp4')
      ..initialize().then((_) {
        setState(() {}); 
        _controller.play();
      }).catchError((error) {
        setState(() {
          _isError = true;
        });
        debugPrint("Video Error: $error");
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
      backgroundColor: const Color(0xFFE8F5E9), // خلفية خضراء فاتحة مريحة
      appBar: AppBar(
        title: const Text("Greetings Song 🤝", 
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: Colors.green,
        centerTitle: true,
        elevation: 0,
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),
          
          // مشغل الفيديو
          Center(
            child: Container(
              width: MediaQuery.of(context).size.width * 0.92,
              height: 230,
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(20),
                boxShadow: const [
                  BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, 5))
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: _isError
                    ? const Center(child: Text("Oops! Video not found.", style: TextStyle(color: Colors.white)))
                    : _controller.value.isInitialized
                        ? Stack(
                            alignment: Alignment.bottomCenter,
                            children: [
                              AspectRatio(
                                aspectRatio: _controller.value.aspectRatio,
                                child: VideoPlayer(_controller),
                              ),
                              _buildSimpleControls(),
                              VideoProgressIndicator(_controller, allowScrubbing: true),
                            ],
                          )
                        : const Center(child: CircularProgressIndicator(color: Colors.green)),
              ),
            ),
          ),

          const SizedBox(height: 30),

          // بطاقة معلومات الدرس
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(25),
              ),
              child: Column(
                children: [
                  const Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: Colors.green,
                        child: Icon(Icons.waving_hand, color: Colors.white),
                      ),
                      SizedBox(width: 15),
                      Text("Say Hello!", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const SizedBox(height: 15),
                  Text(
                    "Watch the video and learn how to greet your teachers and friends in English!",
                    style: TextStyle(color: Colors.grey[700], fontSize: 16, height: 1.5),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
          
          const Spacer(),
          // زر العودة بشكل أنيق
          Padding(
            padding: const EdgeInsets.only(bottom: 30),
            child: ElevatedButton.icon(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.check_circle),
              label: const Text("I Finished Watching!"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSimpleControls() {
    return Container(
      color: Colors.black26,
      height: 50,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          IconButton(
            icon: Icon(
              _controller.value.isPlaying ? Icons.pause : Icons.play_arrow,
              color: Colors.white,
              size: 30,
            ),
            onPressed: () {
              setState(() {
                _controller.value.isPlaying ? _controller.pause() : _controller.play();
              });
            },
          ),
        ],
      ),
    );
  }
}