import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:chewie/chewie.dart';

class VideoPossessionScreen extends StatefulWidget {
  const VideoPossessionScreen({super.key});

  @override
  State<VideoPossessionScreen> createState() => _VideoPossessionScreenState();
}

class _VideoPossessionScreenState extends State<VideoPossessionScreen> {
  late VideoPlayerController _videoPlayerController;
  ChewieController? _chewieController;

  @override
  void initState() {
    super.initState();
    _initializePlayer();
  }

  Future<void> _initializePlayer() async {
    // 📁 المسار المحلي للفيديو كما حددته
    _videoPlayerController = VideoPlayerController.asset(
        'assets/videos/video/Have got_ has got Song.mp4');

    await _videoPlayerController.initialize();

    _chewieController = ChewieController(
      videoPlayerController: _videoPlayerController,
      autoPlay: true,
      looping: false,
      aspectRatio: _videoPlayerController.value.aspectRatio,
      allowFullScreen: true,
      allowPlaybackSpeedChanging: true,
      showControls: true,
      // تصميم واجهة التحكم
      materialProgressColors: ChewieProgressColors(
        playedColor: Colors.purple,
        handleColor: Colors.purpleAccent,
        backgroundColor: Colors.grey,
        bufferedColor: Colors.white.withValues(alpha: 0.1),
      ),
    );
    setState(() {});
  }

  @override
  void dispose() {
    // 🛑 تنظيف الذاكرة وإيقاف الفيديو فور الخروج
    _videoPlayerController.dispose();
    _chewieController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text("Grammar Song: Have got / Has got"),
        backgroundColor: Colors.purple[700],
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: _chewieController != null &&
                _chewieController!.videoPlayerController.value.isInitialized
            ? AspectRatio(
                aspectRatio: _videoPlayerController.value.aspectRatio,
                child: Chewie(controller: _chewieController!),
              )
            : const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(color: Colors.purple),
                  SizedBox(height: 20),
                  Text("Loading Video...", style: TextStyle(color: Colors.white)),
                ],
              ),
      ),
    );
  }
}