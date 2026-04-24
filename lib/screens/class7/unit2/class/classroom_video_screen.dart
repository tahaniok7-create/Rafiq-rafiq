import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class ClassroomVideoScreen extends StatefulWidget {
  const ClassroomVideoScreen({super.key});

  @override
  State<ClassroomVideoScreen> createState() => _ClassroomVideoScreenState();
}

class _ClassroomVideoScreenState extends State<ClassroomVideoScreen> {
  late VideoPlayerController _controller;
  bool _isError = false;

  @override
  void initState() {
    super.initState();
    // جلب فيديو حروف الجر الخاص بدرس الفصل
    // ملاحظة: تأكد من مطابقة المسافات والحروف الكبيرة في pubspec.yaml
    _controller = VideoPlayerController.asset(
        "videos/video/Prepositions Song _ In_ on_ under.mp4")
      ..initialize().then((_) {
        setState(() {}); // تحديث الشاشة عند جاهزية الفيديو
      }).catchError((error) {
        debugPrint("Video Error: $error");
        setState(() {
          _isError = true;
        });
      });
  }

  @override
  void dispose() {
    _controller.dispose(); // تحرير الموارد عند إغلاق الصفحة
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A), // خلفية ليلية هادئة
      appBar: AppBar(
        title: const Text("Classroom Song 🏫", 
            style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.orangeAccent,
        foregroundColor: Colors.white,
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
                      // إطار الفيديو
                      Container(
                        width: MediaQuery.of(context).size.width * 0.95,
                        height: 230,
                        decoration: BoxDecoration(
                          color: Colors.black,
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(color: Colors.orangeAccent, width: 2),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.orangeAccent.withValues(alpha: 0.1),
                              blurRadius: 10,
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
                            _buildPlayPauseOverlay(),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),
                      // شريط التقدم
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: VideoProgressIndicator(
                          _controller,
                          allowScrubbing: true,
                          colors: const VideoProgressColors(
                            playedColor: Colors.orangeAccent,
                            bufferedColor: Colors.white24,
                            backgroundColor: Colors.white10,
                          ),
                        ),
                      ),
                      const SizedBox(height: 30),
                      // أزرار التحكم السفلية
                      _buildBottomControls(),
                    ],
                  )
                : const CircularProgressIndicator(color: Colors.orangeAccent),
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
            : Container(
                color: Colors.black45,
                child: const Center(
                  child: Icon(Icons.play_circle_fill_rounded, 
                      color: Colors.white, size: 80),
                ),
              ),
      ),
    );
  }

  Widget _buildBottomControls() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ElevatedButton.icon(
          onPressed: () {
            _controller.seekTo(Duration.zero);
            _controller.play();
            setState(() {});
          },
          icon: const Icon(Icons.replay_rounded),
          label: const Text("Replay"),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.orangeAccent,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          ),
        ),
      ],
    );
  }

  Widget _buildErrorWidget() {
    return const Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.video_library_sharp, color: Colors.orangeAccent, size: 60),
        SizedBox(height: 15),
        Text(
          "Video Not Found",
          style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
        ),
        Padding(
          padding: EdgeInsets.all(20),
          child: Text(
            "",
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white60),
          ),
        ),
      ],
    );
  }
}