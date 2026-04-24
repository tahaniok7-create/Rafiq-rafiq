import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class VideoObjectScreen extends StatefulWidget {
  const VideoObjectScreen({super.key});

  @override
  State<VideoObjectScreen> createState() => _VideoObjectScreenState();
}

class _VideoObjectScreenState extends State<VideoObjectScreen> {
  late VideoPlayerController _controller;
  bool _isInitialized = false;

  @override
  void initState() {
    super.initState();
    // إعداد مشغل الفيديو من المسار المحلي
    _controller = VideoPlayerController.asset("assets/videos/greeting.mp4")
      ..initialize().then((_) {
        setState(() {
          _isInitialized = true;
        });
        _controller.play(); // تشغيل تلقائي عند الفتح
      });
  }

  @override
  void dispose() {
    _controller.dispose(); // تنظيف الذاكرة عند إغلاق الصفحة
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF9C4), // نفس الخلفية الصفراء المحببة للأطفال
      body: SafeArea(
        child: Column(
          children: [
            _buildTopBar(),
            Expanded(
              child: Center(
                child: Container(
                  margin: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(40),
                    border: Border.all(color: Colors.white, width: 8),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.orange.withValues(alpha: 0.1),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      )
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(32),
                    child: _isInitialized
                        ? AspectRatio(
                            aspectRatio: _controller.value.aspectRatio,
                            child: Stack(
                              alignment: Alignment.bottomCenter,
                              children: [
                                VideoPlayer(_controller),
                                _buildVideoControls(),
                                VideoProgressIndicator(
                                  _controller,
                                  allowScrubbing: true,
                                  colors: const VideoProgressColors(
                                    playedColor: Colors.orange,
                                    bufferedColor: Colors.grey,
                                    backgroundColor: Colors.black26,
                                  ),
                                ),
                              ],
                            ),
                          )
                        : const Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              CircularProgressIndicator(color: Colors.orange),
                              SizedBox(height: 20),
                              Text("Loading Video... 🎬",
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.orange)),
                            ],
                          ),
                  ),
                ),
              ),
            ),
            _buildFooter(),
          ],
        ),
      ),
    );
  }

  Widget _buildTopBar() {
    return Padding(
      padding: const EdgeInsets.all(15.0),
      child: Row(
        children: [
          Material(
            elevation: 4,
            shape: const CircleBorder(),
            child: CircleAvatar(
              backgroundColor: Colors.white,
              child: IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.orange),
                onPressed: () => Navigator.pop(context),
              ),
            ),
          ),
          const SizedBox(width: 15),
          const Text(
            "Fun Time! 📺",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.orange,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVideoControls() {
    return Center(
      child: IconButton(
        iconSize: 80,
        icon: Icon(
          _controller.value.isPlaying ? Icons.pause_circle : Icons.play_circle,
          color: Colors.white.withValues(alpha: 0.1),
        ),
        onPressed: () {
          setState(() {
            _controller.value.isPlaying ? _controller.pause() : _controller.play();
          });
        },
      ),
    );
  }

  Widget _buildFooter() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: const Text(
        "Watch and Learn! 🌈",
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: Colors.blueGrey,
        ),
      ),
    );
  }
}