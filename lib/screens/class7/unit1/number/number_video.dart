import 'package:flutter/material.dart'; // استيراد مكتبة واجهة المستخدم الأساسية
import 'package:video_player/video_player.dart'; // استيراد مكتبة تشغيل الفيديوهات

class NumberVideoScreen extends StatefulWidget {
  const NumberVideoScreen({super.key});

  @override
  State<NumberVideoScreen> createState() => _NumberVideoScreenState();
}

class _NumberVideoScreenState extends State<NumberVideoScreen> {
  late VideoPlayerController _controller; // تعريف متحكم الفيديو (سيتم تهيئته لاحقاً)
  bool _isError = false; // متغير لمراقبة وجود أخطاء في تحميل الفيديو

  @override
  void initState() {
    super.initState();
    // إعداد المشغل وربطه بملف الفيديو الموجود في مجلد الأصول (Assets)
    _controller = VideoPlayerController.asset('videos/video/number.mp4')
      ..initialize().then((_) {
        // بمجرد انتهاء التحميل والإعداد بنجاح:
        setState(() {}); // تحديث الواجهة لعرض أول إطار من الفيديو
        _controller.play(); // بدء التشغيل تلقائياً فور الجاهزية
      }).catchError((error) {
        // في حال فشل تحميل الفيديو (مثلاً المسار غير صحيح):
        setState(() {
          _isError = true; // تفعيل وضع الخطأ لإظهار رسالة للمستخدم
        });
        debugPrint("Video Player Error: $error"); // طباعة الخطأ في وحدة التحكم للمبرمج
      });
  }

  @override
  void dispose() {
    _controller.dispose(); // إغلاق المشغل وتحرير الذاكرة عند مغادرة الصفحة
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF3E0), // اختيار لون خلفية برتقالي باهت (دافئ)
      appBar: AppBar(
        title: const Text("Learning Numbers 1️⃣2️⃣3️⃣", 
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: Colors.orangeAccent, // تلوين شريط التطبيق بالبرتقالي الزاهي
        centerTitle: true, // وضع العنوان في منتصف الشريط
        elevation: 0, // إلغاء الظل لجعل التصميم مسطحاً وحديثاً
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white), // أيقونة العودة (نظام iOS)
          onPressed: () => Navigator.pop(context), // العودة للشاشة السابقة عند الضغط
        ),
      ),
      body: Column(
        children: [
          const SizedBox(height: 20), // مسافة علوية
          
          // منطقة مشغل الفيديو وتصميمه
          Container(
            width: MediaQuery.of(context).size.width * 0.95, // عرض الفيديو يأخذ 95% من عرض الشاشة
            height: 250, // تحديد ارتفاع ثابت لمنطقة التشغيل
            decoration: BoxDecoration(
              color: Colors.black, // خلفية سوداء تظهر قبل تحميل الفيديو
              borderRadius: BorderRadius.circular(25), // زوايا دائرية ناعمة للحاوية
              boxShadow: const [
                BoxShadow(color: Colors.black26, blurRadius: 10, offset: Offset(0, 5)) // ظل أسفل الفيديو
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(25), // قص الفيديو ليتناسب مع زوايا الحاوية الدائرية
              child: _isError
                  ? const Center(child: Text("Video not found!\nCheck your assets path.", 
                      textAlign: TextAlign.center, style: TextStyle(color: Colors.white)))
                  : _controller.value.isInitialized
                      ? Stack( // استخدام Stack لوضع أزرار التحكم فوق الفيديو
                          alignment: Alignment.center,
                          children: [
                            AspectRatio( // الحفاظ على تناسب أبعاد الفيديو (16:9 غالباً)
                              aspectRatio: _controller.value.aspectRatio,
                              child: VideoPlayer(_controller),
                            ),
                            // إضافة زر تشغيل/إيقاف شفاف في منتصف الشاشة
                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  // إذا كان يعمل يوقفه، وإذا كان متوقفاً يشغله
                                  _controller.value.isPlaying ? _controller.pause() : _controller.play();
                                });
                              },
                              child: CircleAvatar(
                                radius: 30,
                                backgroundColor: Colors.black26, // لون خلفية الزر شبه شفاف
                                child: Icon(
                                  _controller.value.isPlaying ? Icons.pause : Icons.play_arrow,
                                  color: Colors.white,
                                  size: 40,
                                ),
                              ),
                            ),
                            // شريط التقدم البرتقالي أسفل الفيديو مباشرة
                            Positioned(
                              bottom: 0,
                              left: 0,
                              right: 0,
                              child: VideoProgressIndicator(_controller, allowScrubbing: true),
                            ),
                          ],
                        )
                      : const Center(child: CircularProgressIndicator(color: Colors.orangeAccent)), // مؤشر تحميل يدور
            ),
          ),

          const SizedBox(height: 30), // مسافة بين الفيديو والمعلومات

          // حاوية معلومات الدرس
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white, // خلفية بيضاء لصندوق النص
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Column(
                children: [
                  Row(
                    children: [
                      Icon(Icons.stars, color: Colors.orange), // أيقونة النجمة التزيينية
                      SizedBox(width: 10),
                      Text("Counting Fun", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    ],
                  ),
                  SizedBox(height: 10),
                  Text(
                    "Watch the video and try to count the numbers out loud with your friend Rafiq!",
                    style: TextStyle(color: Colors.grey, fontSize: 15),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}