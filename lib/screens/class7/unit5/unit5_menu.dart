import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

// ✅ استيرادات الدروس (Lessons)
import 'lesson1/way_lesson1.dart';
import 'lesson2/ali_lesson2.dart';
import 'lesson3/time_lesson3.dart'; // إعادة الربط
import 'lesson4/what_lesson4.dart';
import 'lesson5/after_lesson5.dart'; 
import 'lesson6/me_lesson6.dart'; 

// ✅ استيرادات الواجبات (Homework)
import 'lesson1/way_homework1.dart';
import 'lesson2/ali_homework2.dart';
import 'lesson3/time_homework3.dart'; // إعادة الربط
import 'lesson4/what_homework4.dart';
import 'lesson5/after_homework5.dart'; 
import 'lesson6/me_homework6.dart';

// ✅ استيرادات المفردات (Vocabulary)
import 'lesson1/way_vocabulary1.dart';
import 'lesson2/ali_vocabulary2.dart';
import 'lesson3/time_vocabulary3.dart'; // إعادة الربط
import 'lesson4/what_vocabulary4.dart'; 
import 'lesson5/after_vocabulary.dart';
import 'lesson6/me_vocabulary6.dart'; 

// ✅ استيرادات الاختبارات (Quizzes)
import 'lesson1/way_quiz1.dart';
import 'lesson2/ali_quiz2.dart';
import 'lesson3/tim_quiz3.dart'; // إعادة الربط
import 'lesson4/what_quiz4.dart'; 
import 'lesson5/after_quiz5.dart'; 
import 'lesson6/me_quiz6.dart';

class Unit5MenuScreen extends StatefulWidget {
  final String lessonTitle;
  final Color themeColor;

  const Unit5MenuScreen({
    super.key,
    required this.lessonTitle,
    required this.themeColor,
  });

  @override
  State<Unit5MenuScreen> createState() => _Unit5MenuScreenState();
}

class _Unit5MenuScreenState extends State<Unit5MenuScreen> {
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

  void _goToPage(BuildContext context, String category) {
    final String title = widget.lessonTitle.toLowerCase();
    Widget? targetPage;

    // تم تعديل المنطق هنا ليعطي الأولوية لدرس الوقت ويمنع الخلط مع كلمة "me"
    if (category == "learn") {
      if (title.contains("time") || title.contains("lesson 3") || title.contains("clock") || title.contains("days")) {
        targetPage = const TimeLesson3();
      } else if (title.contains("me") || title.contains("lesson 6")) {
        targetPage = const MeLesson6(); 
      } else if (title.contains("after school") || title.contains("lesson 5")) {
        targetPage = const AfterLesson5();
      } else if (title.contains("way")) {
        targetPage = const WayLesson1();
      } else if (title.contains("ali") && !title.contains("tom")) {
        targetPage = const AliLesson2();
      } else if (title.contains("tom") || title.contains("lesson 4") || title.contains("what")) {
        targetPage = const WhatLesson4();
      }
    } 
    else if (category == "homework") {
      if (title.contains("time") || title.contains("lesson 3")) {
        targetPage = const TimeHomework3();
      } else if (title.contains("me") || title.contains("lesson 6")) {
        targetPage = const MeHomework6();
      } else if (title.contains("after school") || title.contains("lesson 5")) {
        targetPage = const AfterHomework5();
      } else if (title.contains("way")) {
        targetPage = const WayHomework1();
      } else if (title.contains("ali") && !title.contains("tom")) {
        targetPage = const AliHomework2();
      } else if (title.contains("tom") || title.contains("lesson 4") || title.contains("what")) {
        targetPage = const WhatHomework4();
      }
    }
    else if (category == "vocab") {
      if (title.contains("time") || title.contains("lesson 3")) {
        targetPage = const TimeVocabulary3();
      } else if (title.contains("me") || title.contains("lesson 6")) {
        targetPage = const MeVocabulary6(); 
      } else if (title.contains("after school") || title.contains("lesson 5")) {
        targetPage = const AfterVocabulary();
      } else if (title.contains("way")) {
        targetPage = const WayVocabulary1();
      } else if (title.contains("ali") && !title.contains("tom")) {
        targetPage = const AliVocabulary2();
      } else if (title.contains("tom") || title.contains("lesson 4") || title.contains("what")) {
        targetPage = const WhatVocabulary4();
      }
    }
    else if (category == "quiz") {
      if (title.contains("time") || title.contains("lesson 3")) {
        targetPage = const TimeQuiz3();
      } else if (title.contains("me") || title.contains("lesson 6")) {
        targetPage = const MeQuiz6();
      } else if (title.contains("after school") || title.contains("lesson 5")) {
        targetPage = const AfterQuiz5(); 
      } else if (title.contains("way")) {
        targetPage = const WayQuiz1();
      } else if (title.contains("ali") && !title.contains("tom")) {
        targetPage = const AliQuiz2();
      } else if (title.contains("tom") || title.contains("lesson 4") || title.contains("what")) {
        targetPage = const WhatQuiz4();
      }
    }

    if (targetPage != null) {
      Navigator.push(context, MaterialPageRoute(builder: (context) => targetPage!));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Under Development / قيد التطوير"), 
          backgroundColor: Colors.orangeAccent,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFBFDFF),
      body: Stack(
        children: [
          _buildBackgroundDecoration(),
          SafeArea(
            child: Column(
              children: [
                _buildCustomAppBar(context),
                const SizedBox(height: 10),
                Expanded(
                  child: ListView(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.fromLTRB(20, 10, 20, 20),
                    children: [
                      _buildMenuCard(context, "Listen & Learn", "Explore lesson stories", Icons.headset_mic_rounded, const Color(0xFF4A90E2), "learn"),
                      _buildMenuCard(context, "Vocabulary Lab", "Master daily habits", Icons.auto_awesome_motion_rounded, const Color(0xFFF5A623), "vocab"),
                      _buildMenuCard(context, "Smart Homework", "Show your skills", Icons.history_edu_rounded, const Color(0xFF7ED321), "homework"),
                      _buildMenuCard(context, "Knowledge Quiz", "Win challenge points", Icons.workspace_premium_rounded, const Color(0xFFD0021B), "quiz"),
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

  Widget _buildBackgroundDecoration() {
    return Positioned(
      top: -100,
      right: -50,
      child: Container(
        width: 300,
        height: 300,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            colors: [
              widget.themeColor.withOpacity(0.15),
              widget.themeColor.withOpacity(0.01),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCustomAppBar(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
              ),
              child: const Icon(Icons.arrow_back_ios_new_rounded, size: 18, color: Colors.black87),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("STUDENT COMPANION", style: TextStyle(color: widget.themeColor.withOpacity(0.6), fontWeight: FontWeight.w800, fontSize: 10, letterSpacing: 1.2)),
                Text(widget.lessonTitle, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: Color(0xFF1A1C1E))),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuCard(BuildContext context, String title, String sub, IconData icon, Color color, String type) {
    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            _speak(title);
            _goToPage(context, type);
          },
          borderRadius: BorderRadius.circular(24),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(color: color.withOpacity(0.08), blurRadius: 20, offset: const Offset(0, 8)),
              ],
              border: Border.all(color: Colors.white, width: 2),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [color.withOpacity(0.2), color.withOpacity(0.05)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Icon(icon, color: color, size: 30),
                ),
                const SizedBox(width: 18),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 17, color: Color(0xFF2D3436))),
                      const SizedBox(height: 2),
                      Text(sub, style: TextStyle(color: Colors.grey.shade500, fontSize: 13, fontWeight: FontWeight.w500)),
                    ],
                  ),
                ),
                Icon(Icons.arrow_forward_ios_rounded, color: Colors.grey.withOpacity(0.3), size: 18),
              ],
            ),
          ),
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