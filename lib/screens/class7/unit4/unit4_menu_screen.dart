import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

// ✅ استيراد صفحة الاختبار الجديدة للدرس الرابع
import 'package:rafiq/screens/class7/unit4/lesson4/thinks_quiz4.dart'; 

// ✅ استيرادات الدروس (Lessons)
import 'package:rafiq/screens/class7/unit4/lesson1/i_like_lesson1.dart'; 
import 'package:rafiq/screens/class7/unit4/lesson2/likeapples_lesson.dart';
import 'package:rafiq/screens/class7/unit4/lesson3/doyou_lesson3.dart';
import 'package:rafiq/screens/class7/unit4/lesson4/thinks_lesson4.dart'; 
import 'package:rafiq/screens/class7/unit4/lesson5/bobwant_lesson5.dart'; 
import 'package:rafiq/screens/class7/unit4/lesson6/can_lesson6.dart'; 
import 'package:rafiq/screens/class7/unit4/lesson7/shop_lesson7.dart';

// ✅ استيرادات الواجبات (Homework)
import 'package:rafiq/screens/class7/unit4/lesson1/i_like_homework1.dart'; 
import 'package:rafiq/screens/class7/unit4/lesson2/likeapples_homework.dart'; 
import 'package:rafiq/screens/class7/unit4/lesson3/doyou_homework3.dart'; 
import 'package:rafiq/screens/class7/unit4/lesson4/thinks_homework4.dart'; 
import 'package:rafiq/screens/class7/unit4/lesson5/bobwant_homework5.dart'; 
import 'package:rafiq/screens/class7/unit4/lesson6/can_homework6.dart';
import 'package:rafiq/screens/class7/unit4/lesson7/shop_homework7.dart';

// ✅ استيرادات المفردات والاختبارات الأخرى
import 'package:rafiq/screens/class7/unit4/lesson1/i_like_vocablary1.dart';
import 'package:rafiq/screens/class7/unit4/lesson1/i_like_quiz1.dart';
import 'package:rafiq/screens/class7/unit4/lesson2/likeapples_vocabulary.dart';
import 'package:rafiq/screens/class7/unit4/lesson2/likeapples_quiz.dart';
import 'package:rafiq/screens/class7/unit4/lesson3/doyou_vocabulary3.dart';
import 'package:rafiq/screens/class7/unit4/lesson3/doyou_quiz3.dart'; 
import 'package:rafiq/screens/class7/unit4/lesson4/thinks_vocabulary4.dart'; 
import 'package:rafiq/screens/class7/unit4/lesson5/bobwant_quiz5.dart';
import 'package:rafiq/screens/class7/unit4/lesson5/bobwant_vocabulary5.dart';
import 'package:rafiq/screens/class7/unit4/lesson6/can_vocabulary6.dart'; 
import 'package:rafiq/screens/class7/unit4/lesson6/can_quiz6.dart'; 
import 'package:rafiq/screens/class7/unit4/lesson7/shop_vocabulary.dart';
import 'package:rafiq/screens/class7/unit4/lesson7/shop_quiz7.dart';

class Unit4MenuScreen extends StatefulWidget {
  final String lessonTitle;
  final Color themeColor;

  const Unit4MenuScreen({
    super.key,
    required this.lessonTitle,
    required this.themeColor,
  });

  @override
  State<Unit4MenuScreen> createState() => _Unit4MenuScreenState();
}

class _Unit4MenuScreenState extends State<Unit4MenuScreen> {
  final FlutterTts _flutterTts = FlutterTts();

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setPitch(1.1);
    _flutterTts.setSpeechRate(0.4);
  }

  Future<void> _speak(String text) async {
    await _flutterTts.speak(text);
  }

  void _handleNavigation(BuildContext context, String type) {
    debugPrint("Navigating to: $type for ${widget.lessonTitle}");

    // ✅ زر المفردات (Vocabulary Lab)
    if (type == "vocabulary") {
      if (widget.lessonTitle.contains("I like apples")) {
        Navigator.push(context, MaterialPageRoute(builder: (context) => const LikeApplesVocabulary()));
      } 
      else if (widget.lessonTitle.contains("Do you want")) {
        Navigator.push(context, MaterialPageRoute(builder: (context) => const DoYouVocabulary3()));
      }
      else if (widget.lessonTitle.contains("Things to drink") || widget.lessonTitle.contains("Lesson 4")) {
        Navigator.push(context, MaterialPageRoute(builder: (context) => const ThinksVocabulary4()));
      }
      else if (widget.lessonTitle.contains("Bob want") || widget.lessonTitle.contains("Lesson 5")) {
        Navigator.push(context, MaterialPageRoute(builder: (context) => const BobWantVocabulary5()));
      }
      else if (widget.lessonTitle.contains("Can I have") || widget.lessonTitle.contains("Lesson 6")) {
        Navigator.push(context, MaterialPageRoute(builder: (context) => const CanVocabulary6())); 
      }
      else if (widget.lessonTitle.contains("Anne at the shop") || widget.lessonTitle.contains("Lesson 7")) {
        Navigator.push(context, MaterialPageRoute(builder: (context) => const ShopVocabulary())); 
      }
      else {
        Navigator.push(context, MaterialPageRoute(builder: (context) => const ILikeVocabulary1()));
      }
      return;
    }

    // ✅ زر الواجبات (Smart Homework)
    if (type == "homework") {
      if (widget.lessonTitle.contains("I like apples")) {
        Navigator.push(context, MaterialPageRoute(builder: (context) => const LikeApplesHomework()));
      } 
      else if (widget.lessonTitle.contains("Do you want")) {
        Navigator.push(context, MaterialPageRoute(builder: (context) => const DoYouHomework3()));
      } 
      else if (widget.lessonTitle.contains("Things to drink") || widget.lessonTitle.contains("Lesson 4")) {
        Navigator.push(context, MaterialPageRoute(builder: (context) => const ThinksHomework4()));
      }
      else if (widget.lessonTitle.contains("Bob want") || widget.lessonTitle.contains("Lesson 5")) {
        Navigator.push(context, MaterialPageRoute(builder: (context) => const BobWantHomework5()));
      }
      else if (widget.lessonTitle.contains("Can I have") || widget.lessonTitle.contains("Lesson 6")) {
        Navigator.push(context, MaterialPageRoute(builder: (context) => const CanHomework6()));
      }
      else if (widget.lessonTitle.contains("Anne at the shop") || widget.lessonTitle.contains("Lesson 7")) {
        Navigator.push(context, MaterialPageRoute(builder: (context) => const ShopHomework7()));
      }
      else {
        Navigator.push(context, MaterialPageRoute(builder: (context) => const ILikeHomework1()));
      }
      return; 
    }

    // ✅ زر الاختبار (Knowledge Quiz) - تم التحديث للدرس الرابع هنا
    if (type == "quiz") {
      if (widget.lessonTitle.contains("I like apples")) {
        Navigator.push(context, MaterialPageRoute(builder: (context) => const LikeApplesQuiz()));
      } 
      else if (widget.lessonTitle.contains("Do you want")) {
        Navigator.push(context, MaterialPageRoute(builder: (context) => const DoYouQuiz3())); 
      }
      else if (widget.lessonTitle.contains("Things to drink") || widget.lessonTitle.contains("Lesson 4")) {
        Navigator.push(context, MaterialPageRoute(builder: (context) => const ThinksQuiz4())); // 🆕 الربط الجديد لصفحة الاختبار
      }
      else if (widget.lessonTitle.contains("Bob want") || widget.lessonTitle.contains("Lesson 5")) {
        Navigator.push(context, MaterialPageRoute(builder: (context) => const BobWantQuiz5())); 
      }
      else if (widget.lessonTitle.contains("Can I have") || widget.lessonTitle.contains("Lesson 6")) {
        Navigator.push(context, MaterialPageRoute(builder: (context) => const CanQuiz6()));
      }
      else if (widget.lessonTitle.contains("Anne at the shop") || widget.lessonTitle.contains("Lesson 7")) {
        Navigator.push(context, MaterialPageRoute(builder: (context) => const ShopQuiz7()));
      }
      else {
        Navigator.push(context, MaterialPageRoute(builder: (context) => const ILikeQuiz1()));
      }
      return;
    }

    // ✅ زر التعلم (Listen & Learn)
    if (type == "learn") {
      if (widget.lessonTitle.contains("I like") && !widget.lessonTitle.contains("apples")) {
        Navigator.push(context, MaterialPageRoute(builder: (context) => const ILikeLesson1()));
      } 
      else if (widget.lessonTitle.contains("I like apples")) {
        Navigator.push(context, MaterialPageRoute(builder: (context) => const LikeApplesLesson()));
      } 
      else if (widget.lessonTitle.contains("Do you want")) {
        Navigator.push(context, MaterialPageRoute(builder: (context) => const DoYouLesson3()));
      }
      else if (widget.lessonTitle.contains("Things to drink") || widget.lessonTitle.contains("Lesson 4")) {
        Navigator.push(context, MaterialPageRoute(builder: (context) => const ThinksLesson4()));
      }
      else if (widget.lessonTitle.contains("Bob want") || widget.lessonTitle.contains("Lesson 5")) {
        Navigator.push(context, MaterialPageRoute(builder: (context) => const BobWantLesson5()));
      }
      else if (widget.lessonTitle.contains("Can I have") || widget.lessonTitle.contains("Lesson 6")) {
        Navigator.push(context, MaterialPageRoute(builder: (context) => const CanLesson6()));
      }
      else if (widget.lessonTitle.contains("Anne at the shop") || widget.lessonTitle.contains("Lesson 7")) {
        Navigator.push(context, MaterialPageRoute(builder: (context) => const ShopLesson7()));
      }
      else {
        _showComingSoon(context);
      }
    }
  }

  void _showComingSoon(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Coming Soon: This activity is under development!"),
        backgroundColor: Colors.orangeAccent,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          _buildAnimatedBackground(),
          SafeArea(
            child: Column(
              children: [
                _buildModernAppBar(context),
                const SizedBox(height: 20),
                Expanded(
                  child: ListView(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.symmetric(horizontal: 25),
                    children: [
                      _buildCreativeItem(
                        context: context,
                        title: "Listen & Learn",
                        subtitle: "Enjoy the food story",
                        icon: Icons.auto_awesome_motion_rounded,
                        color: Colors.blueAccent,
                        type: "learn",
                      ),
                      _buildCreativeItem(
                        context: context,
                        title: "Vocabulary Lab",
                        subtitle: "Speak and learn words",
                        icon: Icons.extension_rounded,
                        color: Colors.orangeAccent,
                        type: "vocabulary",
                      ),
                      _buildCreativeItem(
                        context: context,
                        title: "Smart Homework",
                        subtitle: "Show your talent",
                        icon: Icons.draw_rounded,
                        color: Colors.greenAccent.shade700,
                        type: "homework", 
                      ),
                      _buildCreativeItem(
                        context: context,
                        title: "Knowledge Quiz",
                        subtitle: "Are you a champion?",
                        icon: Icons.emoji_events_rounded,
                        color: Colors.redAccent,
                        type: "quiz", 
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAnimatedBackground() {
    return Positioned(
      top: -50,
      left: -50,
      child: Container(
        width: 300,
        height: 300,
        decoration: BoxDecoration(
          color: widget.themeColor.withOpacity(0.1),
          shape: BoxShape.circle,
        ),
      ),
    );
  }

  Widget _buildModernAppBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
              ),
              child: const Icon(Icons.arrow_back_ios_new, size: 20),
            ),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Unit 4 Activity", style: TextStyle(color: widget.themeColor, fontWeight: FontWeight.bold, fontSize: 14)),
                Text(widget.lessonTitle, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: Color(0xFF2D3436))),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCreativeItem({
    required BuildContext context,
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required String type,
  }) {
    return GestureDetector(
      onTap: () {
        _speak(title);
        _handleNavigation(context, type);
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 25),
        height: 90,
        child: Stack(
          alignment: Alignment.centerLeft,
          children: [
            Container(
              margin: const EdgeInsets.only(left: 30),
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(color: color.withOpacity(0.15), blurRadius: 20, offset: const Offset(0, 10)),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.only(left: 55, right: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: Color(0xFF2D3436))),
                        Text(subtitle, style: TextStyle(fontSize: 12, color: Colors.grey.shade500)),
                      ],
                    ),
                    Icon(Icons.play_circle_fill_rounded, color: color, size: 28),
                  ],
                ),
              ),
            ),
            Container(
              width: 65,
              height: 65,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [color, color.withOpacity(0.8)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(22),
                boxShadow: [
                  BoxShadow(color: color.withOpacity(0.4), blurRadius: 10, offset: const Offset(0, 4)),
                ],
              ),
              child: Icon(icon, color: Colors.white, size: 30),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _flutterTts.stop();
    super.dispose();
  }
}