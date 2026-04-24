import 'package:flutter/material.dart'; // مكتبة عناصر الواجهات الأساسية
import 'package:video_player/video_player.dart'; // مكتبة تشغيل الفيديو من Flutter

class AlphabetVideoScreen extends StatefulWidget {
  const AlphabetVideoScreen({super.key});

  @override
  State<AlphabetVideoScreen> createState() => _AlphabetVideoScreenState();
}

class _AlphabetVideoScreenState extends State<AlphabetVideoScreen> {
  VideoPlayerController? _controller; // تعريف المتحكم في تشغيل الفيديو
  
  // قاعدة بيانات مصغرة تحتوي على تفاصيل الفيديوهات (العنوان، المسار، الأيقونة)
  final List<Map<String, String>> videoList = [
    {"title": "ABC Alphabet Song", "path": "assets/videos/ABC.mp4", "icon": "🔤"},
    {"title": "Learning word", "path": "assets/videos/acb.mp4", "icon": "🎨"},
  ];

  int _currentIndex = -1; // متغير لتخزين ترتيب الفيديو الذي يعمل حالياً (-1 يعني لا شيء يعمل)

  @override
  void dispose() {
    _controller?.dispose(); // تفريغ ذاكرة المتحكم عند إغلاق الشاشة لمنع استهلاك الموارد
    super.dispose();
  }

  // الدالة الأساسية لتجهيز وتشغيل الفيديو
  void _playVideo(int index) {
    if (_currentIndex == index) return; // إذا ضغط المستخدم على فيديو يعمل حالياً، لا تفعل شيئاً

    _controller?.dispose(); // حذف المتحكم السابق قبل بدء تشغيل فيديو جديد
    
    setState(() {
      _currentIndex = index; // تحديث الرقم التعريفي للفيديو الحالي
      // إنشاء متحكم جديد يشير إلى ملف الفيديو في أصول التطبيق (assets)
      _controller = VideoPlayerController.asset(videoList[index]['path']!)
        ..initialize().then((_) {
          // بمجرد انتهاء التحميل الأولي للفيديو
          setState(() {}); // تحديث الواجهة لإظهار إطار الفيديو
          _controller!.play(); // بدء التشغيل تلقائياً
        });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA), // لون خلفية رمادي فاتح جداً
      appBar: AppBar(
        title: const Text("Video Library 🎬", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.redAccent, // تلوين شريط التطبيق بالأحمر
        centerTitle: true, // موازنة العنوان في المنتصف
        elevation: 0, // إزالة الظل أسفل الشريط
      ),
      body: Column(
        children: [
          // القسم الأول: منطقة عرض مشغل الفيديو
          Container(
            width: double.infinity, // أقصى عرض متاح
            height: 250, // ارتفاع ثابت لمنطقة المشغل
            margin: const EdgeInsets.all(10), // هوامش خارجية
            decoration: BoxDecoration(
              color: Colors.black, // خلفية سوداء للمشغل
              borderRadius: BorderRadius.circular(20), // زوايا دائرية
            ),
            child: ClipRRect( // لقص أطراف الفيديو لتتناسب مع زوايا الحاوية الدائرية
              borderRadius: BorderRadius.circular(20),
              child: _controller != null && _controller!.value.isInitialized
                  ? Stack( // إذا تم تجهيز الفيديو، اعرض المشغل مع أدوات التحكم فوقه
                      alignment: Alignment.bottomCenter,
                      children: [
                        AspectRatio( // للحفاظ على أبعاد الفيديو الأصلية
                          aspectRatio: _controller!.value.aspectRatio,
                          child: VideoPlayer(_controller!),
                        ),
                        _buildControls(), // دالة بناء أزرار التشغيل والإيقاف
                        // شريط التقدم الذي يوضح زمن الفيديو
                        VideoProgressIndicator(_controller!, allowScrubbing: true),
                      ],
                    )
                  : const Center( // إذا لم يتم اختيار فيديو بعد، اعرض رسالة ترحيبية
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.play_circle_outline, color: Colors.white, size: 50),
                          SizedBox(height: 10),
                          Text("Select a video to play", style: TextStyle(color: Colors.white)),
                        ],
                      ),
                    ),
            ),
          ),

          // القسم الثاني: عنوان قائمة التشغيل
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Row(
              children: [
                Icon(Icons.video_library, color: Colors.redAccent),
                SizedBox(width: 10),
                Text("Playlist", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          
          // القسم الثالث: القائمة القابلة للتمرير التي تحتوي على الفيديوهات
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              itemCount: videoList.length,
              itemBuilder: (context, index) {
                bool isPlaying = _currentIndex == index; // هل هذا العنصر هو الذي يعمل حالياً؟
                return Card( // حاوية بيضاء لكل عنصر في القائمة
                  elevation: isPlaying ? 4 : 1, // زيادة الظل للفيديو المشغل
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  color: isPlaying ? Colors.red[50] : Colors.white, // تغيير اللون للخلفية إذا كان يعمل
                  child: ListTile(
                    leading: Container( // دائرة الأيقونة
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: isPlaying ? Colors.redAccent : Colors.grey[200],
                        shape: BoxShape.circle,
                      ),
                      child: Text(videoList[index]['icon']!, style: const TextStyle(fontSize: 20)),
                    ),
                    title: Text(
                      videoList[index]['title']!,
                      style: TextStyle(
                        fontWeight: isPlaying ? FontWeight.bold : FontWeight.normal,
                        color: isPlaying ? Colors.redAccent : Colors.black87,
                      ),
                    ),
                    subtitle: const Text("Local Video Player"),
                    trailing: Icon( // أيقونة الحالة في نهاية السطر
                      isPlaying ? Icons.pause_circle_filled : Icons.play_arrow_rounded,
                      color: isPlaying ? Colors.redAccent : Colors.grey,
                    ),
                    onTap: () => _playVideo(index), // استدعاء دالة التشغيل عند الضغط
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // ويدجت أزرار التحكم (تشغيل/إيقاف مؤقت) تظهر فوق الفيديو
  Widget _buildControls() {
    return Container(
      color: Colors.black26, // طبقة شبه شفافة سوداء خلف الزر
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          IconButton(
            icon: Icon(
              _controller!.value.isPlaying ? Icons.pause : Icons.play_arrow,
              color: Colors.white,
              size: 30,
            ),
            onPressed: () {
              setState(() {
                // تبديل الحالة بين التشغيل والإيقاف
                _controller!.value.isPlaying ? _controller!.pause() : _controller!.play();
              });
            },
          ),
        ],
      ),
    );
  }
}