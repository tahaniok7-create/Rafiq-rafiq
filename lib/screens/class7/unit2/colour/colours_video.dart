import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class ColoursVideoScreen extends StatefulWidget {
  const ColoursVideoScreen({super.key});

  @override
  State<ColoursVideoScreen> createState() => _ColoursVideoScreenState();
}

class _ColoursVideoScreenState extends State<ColoursVideoScreen> {
  late VideoPlayerController _controller;
  bool _isInitialized = false;

  @override
  void initState() {
    super.initState();
    // إعداد المشغل باستخدام المسار الذي حددته
    _controller = VideoPlayerController.asset("assets/videos/Color Song for Kids.mp4")
      ..initialize().then((_) {
        setState(() {
          _isInitialized = true;
        });
        _controller.play(); // تشغيل تلقائي
      }).catchError((error) {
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
      // خلفية متدرجة تعبر عن الألوان
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Colors.redAccent, Colors.orangeAccent, Colors.blueAccent, Colors.greenAccent],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              _buildTopBar(context),
              Expanded(
                child: Center(
                  child: _buildVideoFrame(),
                ),
              ),
              _buildControlPanel(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTopBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: Colors.white,
            child: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.purple),
              onPressed: () => Navigator.pop(context),
            ),
          ),
          const SizedBox(width: 15),
          const Text(
            "Color Song 🎵",
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              shadows: [Shadow(blurRadius: 10, color: Colors.black26)],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVideoFrame() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 15),
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: Colors.white, width: 5),
        boxShadow: const [BoxShadow(blurRadius: 15, color: Colors.black45)],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: _isInitialized
            ? AspectRatio(
                aspectRatio: _controller.value.aspectRatio,
                child: Stack(
                  alignment: Alignment.bottomCenter,
                  children: [
                    VideoPlayer(_controller),
                    _buildPlayPauseOverlay(),
                    VideoProgressIndicator(
                      _controller,
                      allowScrubbing: true,
                      colors: const VideoProgressColors(
                        playedColor: Colors.red,
                        bufferedColor: Colors.white24,
                        backgroundColor: Colors.black26,
                      ),
                    ),
                  ],
                ),
              )
            : const CircularProgressIndicator(color: Colors.white),
      ),
    );
  }

  Widget _buildPlayPauseOverlay() {
    return GestureDetector(
      onTap: () {
        setState(() {
          _controller.value.isPlaying ? _controller.pause() : _controller.play();
        });
      },
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        child: _controller.value.isPlaying
            ? const SizedBox.shrink()
            : const Icon(Icons.play_circle_fill, color: Colors.white, size: 80),
      ),
    );
  }

  Widget _buildControlPanel() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 25),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _controlButton(Icons.replay_10, () => _controller.seekTo(_controller.value.position - const Duration(seconds: 10))),
          const SizedBox(width: 20),
          FloatingActionButton(
            backgroundColor: Colors.white,
            onPressed: () {
              setState(() {
                _controller.value.isPlaying ? _controller.pause() : _controller.play();
              });
            },
            child: Icon(
              _controller.value.isPlaying ? Icons.pause : Icons.play_arrow,
              color: Colors.purple,
              size: 35,
            ),
          ),
          const SizedBox(width: 20),
          _controlButton(Icons.forward_10, () => _controller.seekTo(_controller.value.position + const Duration(seconds: 10))),
        ],
      ),
    );
  }

  Widget _controlButton(IconData icon, VoidCallback onPressed) {
    return IconButton(
      icon: Icon(icon, color: Colors.white, size: 30),
      onPressed: onPressed,
    );
  }
}