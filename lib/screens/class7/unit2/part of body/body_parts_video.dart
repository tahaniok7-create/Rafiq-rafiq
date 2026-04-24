import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class BodyPartsVideoScreen extends StatefulWidget {
  const BodyPartsVideoScreen({super.key});

  @override
  State<BodyPartsVideoScreen> createState() => _BodyPartsVideoScreenState();
}

class _BodyPartsVideoScreenState extends State<BodyPartsVideoScreen> {
  late VideoPlayerController _controller;
  bool _isError = false;

  @override
  void initState() {
    super.initState();
    // جلب الفيديو من المسار المحلي المذكور
    _controller = VideoPlayerController.asset("videos/video/party_body.mp4")
      ..initialize().then((_) {
        setState(() {}); // تحديث الواجهة عند اكتمال التحميل
      }).catchError((error) {
        debugPrint("Video Error: $error");
        setState(() {
          _isError = true;
        });
      });
  }

  @override
  void dispose() {
    _controller.dispose(); // تنظيف الذاكرة وإغلاق وحدة التحكم
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A1A2E), // خلفية داكنة تناسب الفيديوهات
      appBar: AppBar(
        title: const Text("Body Parts Song 🎵", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.purpleAccent,
        centerTitle: true,
        elevation: 0,
      ),
      body: Center(
        child: _isError
            ? _buildErrorWidget()
            : _controller.value.isInitialized
                ? Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // ✅ التحكم في حجم الفيديو (عرض وطول محدد)
                      Container(
                        width: MediaQuery.of(context).size.width * 0.92, // عرض متناسق
                        height: 250, // طول ثابت للفيديو
                        decoration: BoxDecoration(
                          color: Colors.black,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.purpleAccent.withValues(alpha: 0.1),
                              blurRadius: 15,
                              spreadRadius: 2,
                            )
                          ],
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            AspectRatio(
                              aspectRatio: _controller.value.aspectRatio,
                              child: VideoPlayer(_controller),
                            ),
                            // ✅ زر التشغيل/الإيقاف الشفاف فوق الفيديو
                            _buildPlayPauseOverlay(),
                          ],
                        ),
                      ),
                      const SizedBox(height: 25),
                      // شريط التقدم الزمني
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 25),
                        child: VideoProgressIndicator(
                          _controller,
                          allowScrubbing: true,
                          colors: const VideoProgressColors(
                            playedColor: Colors.purpleAccent,
                            bufferedColor: Colors.white24,
                            backgroundColor: Colors.white10,
                          ),
                        ),
                      ),
                      const SizedBox(height: 30),
                      // زر إعادة التشغيل
                      ElevatedButton.icon(
                        onPressed: () {
                          _controller.seekTo(Duration.zero);
                          _controller.play();
                          setState(() {});
                        },
                        icon: const Icon(Icons.replay_rounded),
                        label: const Text("Restart Song", style: TextStyle(fontSize: 16)),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.purpleAccent,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                        ),
                      ),
                    ],
                  )
                : const CircularProgressIndicator(color: Colors.purpleAccent),
      ),
    );
  }

  // ✅ واجهة زر التشغيل التفاعلية فوق الفيديو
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
            ? const SizedBox.shrink() // يختفي الزر تماماً عند التشغيل لرؤية واضحة
            : Container(
                key: const ValueKey("play_btn"),
                color: Colors.black45,
                child: const Center(
                  child: Icon(Icons.play_circle_outline_rounded, color: Colors.white, size: 90),
                ),
              ),
      ),
    );
  }

  // ✅ واجهة عرض الخطأ (تم تصحيح الأيقونة والـ const)
  Widget _buildErrorWidget() {
    return const Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.videocam_off_rounded, color: Colors.redAccent, size: 70),
        SizedBox(height: 15),
        Text(
          "Video file not found!",
          style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 5),
        Text(
          "Check path: videos/video/party_body.mp4\nin your pubspec.yaml file.",
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.white60, fontSize: 14),
        ),
      ],
    );
  }
}