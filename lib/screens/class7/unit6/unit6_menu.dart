import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

// ---------------------------------------------------------
// 1. استيراد كافة الصفحات المرتبطة بالدروس
// ---------------------------------------------------------
import '../unit6/lesson1/athom_lesson1.dart'; 
import '../unit6/lesson1/athom_homework1.dart';
import '../unit6/lesson1/athom_vocabulary1.dart';
import '../unit6/lesson1/athom_quiz1.dart';

// استيراد صفحات الدرس الثاني (Where is it?)
import '../unit6/lesson2/where_lesson2.dart'; 
import '../unit6/lesson2/where_homework2.dart';
import '../unit6/lesson2/where_vocabulary2.dart';
import '../unit6/lesson2/where_quiz2.dart';

// استيراد صفحات الدرس الثالث (Hassan)
import '../unit6/lesson3/hassan_lesson3.dart'; 
import '../unit6/lesson3/hassan_homework3.dart';
import '../unit6/lesson3/hassan_vocabulary3.dart';
import '../unit6/lesson3/hassan_quiz3.dart'; 

// استيراد صفحات الدرس الرابع (Clothes)
import '../unit6/lesson4/clothes_lesson4.dart';
import '../unit6/lesson4/clothes_homework4.dart'; 
import '../unit6/lesson4/clothes_vocabulary4.dart';
import '../unit6/lesson4/clothes_quiz4.dart';

// استيراد صفحات الدرس الخامس (Like)
import '../unit6/lesson5/like_lesson5.dart';
import '../unit6/lesson5/like_homework5.dart';
import '../unit6/lesson5/like_vocabulary5.dart';
import '../unit6/lesson5/like_quiz5.dart';

// استيراد صفحات الدرس السادس (Favourite)
import '../unit6/lesson6/favourite_lesson6.dart'; 
import '../unit6/lesson6/favourite_homework6.dart';
import '../unit6/lesson6/favourite_quiz6.dart';
import '../unit6/lesson6/favourite_vocabulary6.dart';

// استيراد صفحات الدرس السابع (Salwa)
import '../unit6/lesson7/salwa_lesson7.dart';
import '../unit6/lesson7/salwa_homework7.dart';
import '../unit6/lesson7/salwa_vocabulary7.dart';
import '../unit6/lesson7/salwa_quiz7.dart'; // تم إضافة استيراد صفحة اختبار الدرس السابع ✅

class Unit6MenuScreen extends StatefulWidget {
  final String lessonTitle; 
  const Unit6MenuScreen({super.key, required this.lessonTitle});

  @override
  State<Unit6MenuScreen> createState() => _Unit6MenuScreenState();
}

class _Unit6MenuScreenState extends State<Unit6MenuScreen> {
  final FlutterTts _flutterTts = FlutterTts();

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setPitch(1.0);
    _flutterTts.setSpeechRate(0.5);
  }

  Future<void> _speak(String text) async {
    await _flutterTts.stop();
    await _flutterTts.speak(text);
  }

  // --- دالة التوجيه الذكية المحدثة ---
  void _navigateTo(BuildContext context, String type) {
    final String title = widget.lessonTitle.toLowerCase();

    // 0. منطق الدرس السابع (Salwa / Lesson 7) ✅
    if (title.contains("salwa") || title.contains("lesson 7")) {
      switch (type) {
        case "lesson":
          Navigator.push(context, MaterialPageRoute(builder: (context) => const SalwaLesson7()));
          return;
        case "homework":
          Navigator.push(context, MaterialPageRoute(builder: (context) => const SalwaHomework7()));
          return;
        case "vocab":
          Navigator.push(context, MaterialPageRoute(builder: (context) => const SalwaVocabulary7()));
          return;
        case "quiz": // ربط زر الاختبار لدرس Salwa ✅
          Navigator.push(context, MaterialPageRoute(builder: (context) => const SalwaQuiz7()));
          return;
      }
    }

    // 1. منطق الدرس السادس (Favourite / Lesson 6)
    else if (title.contains("favourite") || title.contains("lesson 6")) {
      switch (type) {
        case "lesson":
          Navigator.push(context, MaterialPageRoute(builder: (context) => const FavouriteLesson6()));
          return;
        case "homework":
          Navigator.push(context, MaterialPageRoute(builder: (context) => const FavouriteHomework6()));
          return;
        case "vocab":
          Navigator.push(context, MaterialPageRoute(builder: (context) => const FavouriteVocabulary6()));
          return;
        case "quiz":
          Navigator.push(context, MaterialPageRoute(builder: (context) => const FavouriteQuiz6()));
          return;
      }
    }

    // 2. منطق الدرس الخامس (Like / Lesson 5) 
    else if (title.contains("like") || title.contains("lesson 5")) {
      switch (type) {
        case "lesson":
          Navigator.push(context, MaterialPageRoute(builder: (context) => const LikeLesson5()));
          return;
        case "homework":
          Navigator.push(context, MaterialPageRoute(builder: (context) => const LikeHomework5()));
          return;
        case "vocab":
          Navigator.push(context, MaterialPageRoute(builder: (context) => const LikeVocabulary5()));
          return;
        case "quiz":
          Navigator.push(context, MaterialPageRoute(builder: (context) => const LikeQuiz5()));
          return;
      }
    }

    // 3. منطق الدرس الرابع (Clothes / Lesson 4) 
    else if (title.contains("clothes") || title.contains("lesson 4")) {
      switch (type) {
        case "lesson":
          Navigator.push(context, MaterialPageRoute(builder: (context) => const ClothesLesson4()));
          return;
        case "homework": 
          Navigator.push(context, MaterialPageRoute(builder: (context) => const ClothesHomework4()));
          return;
        case "vocab":
          Navigator.push(context, MaterialPageRoute(builder: (context) => const ClothesVocabulary4()));
          return;
        case "quiz":
          Navigator.push(context, MaterialPageRoute(builder: (context) => const ClothesQuiz4()));
          return;
      }
    }

    // 4. منطق الدرس الثالث (Hassan / Lesson 3) 
    else if (title.contains("hassan") || title.contains("lesson 3")) {
      switch (type) {
        case "lesson":
          Navigator.push(context, MaterialPageRoute(builder: (context) => const HassanLesson3()));
          return;
        case "homework":
          Navigator.push(context, MaterialPageRoute(builder: (context) => const HassanHomework3()));
          return;
        case "vocab":
          Navigator.push(context, MaterialPageRoute(builder: (context) => const HassanVocabulary3()));
          return;
        case "quiz":
          Navigator.push(context, MaterialPageRoute(builder: (context) => const HassanQuiz3()));
          return;
      }
    }

    // 5. منطق الدرس الثاني (Where is it? / Lesson 2)
    else if (title.contains("where") || title.contains("lesson 2")) {
      switch (type) {
        case "lesson":
          Navigator.push(context, MaterialPageRoute(builder: (context) => const WhereLesson2()));
          return;
        case "homework":
          Navigator.push(context, MaterialPageRoute(builder: (context) => const WhereHomework2()));
          return;
        case "vocab":
          Navigator.push(context, MaterialPageRoute(builder: (context) => const WhereVocabulary2()));
          return;
        case "quiz":
          Navigator.push(context, MaterialPageRoute(builder: (context) => const WhereQuiz2()));
          return;
      }
    }

    // 6. منطق الدرس الأول (At Home / Lesson 1)
    else if (title.contains("at home") || title.contains("lesson 1")) {
      switch (type) {
        case "lesson":
          Navigator.push(context, MaterialPageRoute(builder: (context) => const AtHomeLesson1()));
          return;
        case "homework":
          Navigator.push(context, MaterialPageRoute(builder: (context) => const AtHomeHomework1()));
          return;
        case "vocab":
          Navigator.push(context, MaterialPageRoute(builder: (context) => const AtHomeVocabulary1()));
          return;
        case "quiz":
          Navigator.push(context, MaterialPageRoute(builder: (context) => const AtHomeQuiz1()));
          return;
      }
    }

    // المنطق الافتراضي للرسائل
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Coming Soon / قيد التطوير"),
        backgroundColor: Color(0xFF6366F1),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F5F9),
      body: Stack(
        children: [
          _buildHeader(),
          SafeArea(
            child: Column(
              children: [
                _buildAppBar(context),
                const SizedBox(height: 20),
                Expanded(
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.fromLTRB(25, 40, 25, 20),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(50),
                        topRight: Radius.circular(50),
                      ),
                    ),
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          _buildMenuButton(context, "Lesson Content", "Classroom Study", Icons.menu_book_rounded, const Color(0xFF6366F1), "lesson"),
                          _buildMenuButton(context, "Smart Homework", "Practice Now", Icons.edit_note_rounded, const Color(0xFF10B981), "homework"),
                          _buildMenuButton(context, "Vocabulary Lab", "Words & Audio", Icons.psychology_rounded, const Color(0xFFF59E0B), "vocab"),
                          _buildMenuButton(context, "Knowledge Quiz", "Test Yourself", Icons.emoji_events_rounded, const Color(0xFFEF4444), "quiz"),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuButton(BuildContext context, String title, String sub, IconData icon, Color color, String type) {
    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [BoxShadow(color: color.withOpacity(0.1), blurRadius: 10)],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            _speak(title);
            _navigateTo(context, type);
          },
          borderRadius: BorderRadius.circular(25),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(15)),
                  child: Icon(icon, color: color, size: 28),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF1E293B))),
                      Text(sub, style: TextStyle(fontSize: 12, color: Colors.grey.shade500)),
                    ],
                  ),
                ),
                const Icon(Icons.arrow_forward_ios_rounded, color: Colors.black12, size: 18),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      height: MediaQuery.of(context).size.height * 0.35,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF1E293B), Color(0xFF334155)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white),
          ),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("UNIT 06", style: TextStyle(color: Colors.white60, fontSize: 12, fontWeight: FontWeight.bold)),
              Text(widget.lessonTitle, style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
            ],
          )
        ],
      ),
    );
  }

  @override
  void dispose() {
    _flutterTts.stop();
    super.dispose();
  }
}