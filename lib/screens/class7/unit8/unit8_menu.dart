import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

// استيراد الدروس والملحقات
import 'package:rafiq/screens/class7/unit8/lesson1/present_lesson1.dart'; 
import 'package:rafiq/screens/class7/unit8/lesson2/whatdid_lesson2.dart'; 
import 'package:rafiq/screens/class7/unit8/lesson3/wereyou_lesson3.dart'; 
import 'package:rafiq/screens/class7/unit8/lesson4/restaurant_lesson4.dart'; 
import 'package:rafiq/screens/class7/unit8/lesson5/park_lesson5.dart'; 
import 'package:rafiq/screens/class7/unit8/lesson6/school_lesson6.dart'; 
import 'package:rafiq/screens/class7/unit8/lesson7/tom_lesson7.dart'; 
// استيراد الدرس الثامن والملحقات الجديدة
import 'package:rafiq/screens/class7/unit8/lesson8/grammar_lesson8.dart'; 
import 'package:rafiq/screens/class7/unit8/lesson8/grammar_homework8.dart'; 
import 'package:rafiq/screens/class7/unit8/lesson8/grammar_vocabulary8.dart'; 
import 'package:rafiq/screens/class7/unit8/lesson8/grammar_quiz8.dart'; // <--- تم إضافة استيراد الاختبار الجديد هنا

import 'package:rafiq/screens/class7/unit8/lesson1/present_homework1.dart';
import 'package:rafiq/screens/class7/unit8/lesson2/whatdid_homework2.dart'; 
import 'package:rafiq/screens/class7/unit8/lesson3/wereyou_homework3.dart'; 
import 'package:rafiq/screens/class7/unit8/lesson4/restaurant_homework4.dart'; 
import 'package:rafiq/screens/class7/unit8/lesson5/park_homework5.dart'; 
import 'package:rafiq/screens/class7/unit8/lesson6/school_homework6.dart'; 
import 'package:rafiq/screens/class7/unit8/lesson7/tom_homework7.dart'; 

import 'package:rafiq/screens/class7/unit8/lesson3/wereyou_vocabulary3.dart'; 
import 'package:rafiq/screens/class7/unit8/lesson1/present_vocabulary1.dart';
import 'package:rafiq/screens/class7/unit8/lesson2/whatdid_vocabulary2.dart'; 
import 'package:rafiq/screens/class7/unit8/lesson4/restaurant_vocabulary4.dart'; 
import 'package:rafiq/screens/class7/unit8/lesson5/park_vocabulary5.dart'; 
import 'package:rafiq/screens/class7/unit8/lesson6/school_vocabulary6.dart'; 
import 'package:rafiq/screens/class7/unit8/lesson7/tom_vocabulary7.dart'; 

import 'package:rafiq/screens/class7/unit8/lesson1/present_quiz1.dart';
import 'package:rafiq/screens/class7/unit8/lesson2/whatdid_quiz2.dart'; 
import 'package:rafiq/screens/class7/unit8/lesson3/wereyou_quiz3.dart';
import 'package:rafiq/screens/class7/unit8/lesson4/restaurant_quiz4.dart'; 
import 'package:rafiq/screens/class7/unit8/lesson5/park_quiz5.dart'; 
import 'package:rafiq/screens/class7/unit8/lesson6/school_quiz6.dart'; 
import 'package:rafiq/screens/class7/unit8/lesson7/tom_quiz7.dart'; 

class Unit8MenuScreen extends StatefulWidget {
  final int lessonNumber;
  final String lessonTitle;

  const Unit8MenuScreen({
    super.key,
    required this.lessonNumber,
    required this.lessonTitle,
  });

  @override
  State<Unit8MenuScreen> createState() => _Unit8MenuScreenState();
}

class _Unit8MenuScreenState extends State<Unit8MenuScreen> {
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

  void _navigateToLesson(BuildContext context) {
    _flutterTts.stop();
    Widget targetLesson;
    
    if (widget.lessonNumber == 8) {
      targetLesson = const GrammarLesson8();
    } else if (widget.lessonNumber == 7) {
      targetLesson = const TomLesson7();
    } else if (widget.lessonNumber == 6) {
      targetLesson = const SchoolLesson6();
    } else if (widget.lessonNumber == 5) {
      targetLesson = const ParkLesson5();
    } else if (widget.lessonNumber == 4) {
      targetLesson = const RestaurantLesson4();
    } else if (widget.lessonNumber == 3) {
      targetLesson = const WereYouYesterdayLesson();
    } else if (widget.lessonNumber == 2) {
      targetLesson = const WhatDidTheyDoLesson();
    } else {
      targetLesson = const PresentPastLesson();
    }

    Navigator.push(context, MaterialPageRoute(builder: (context) => targetLesson));
  }

  void _navigateToHomework(BuildContext context) {
    _flutterTts.stop();
    Widget targetHomework;

    if (widget.lessonNumber == 8) {
      targetHomework = const GrammarHomework8(); 
    } else if (widget.lessonNumber == 7) {
      targetHomework = const TomHomework7();
    } else if (widget.lessonNumber == 6) {
      targetHomework = const SchoolHomework6();
    } else if (widget.lessonNumber == 5) {
      targetHomework = const ParkHomework5(); 
    } else if (widget.lessonNumber == 4) {
      targetHomework = const RestaurantHomework4(); 
    } else if (widget.lessonNumber == 3) {
      targetHomework = const WereYouHomework3();
    } else if (widget.lessonNumber == 2) {
      targetHomework = const WhatDidHomework2();
    } else {
      targetHomework = const PresentHomework1();
    }
    Navigator.push(context, MaterialPageRoute(builder: (context) => targetHomework));
  }

  void _navigateToVocabulary(BuildContext context) {
    _flutterTts.stop();
    Widget targetVocabulary;

    if (widget.lessonNumber == 8) {
      targetVocabulary = const GrammarVocabulary8(); 
    } else if (widget.lessonNumber == 7) {
      targetVocabulary = const TomVocabulary7();
    } else if (widget.lessonNumber == 6) {
      targetVocabulary = const SchoolVocabulary6(); 
    } else if (widget.lessonNumber == 5) {
      targetVocabulary = const ParkVocabulary5(); 
    } else if (widget.lessonNumber == 4) {
      targetVocabulary = const RestaurantVocabulary4(); 
    } else if (widget.lessonNumber == 3) {
      targetVocabulary = const WereYouVocabulary3();
    } else if (widget.lessonNumber == 2) {
      targetVocabulary = const WhatDidVocabulary2();
    } else {
      targetVocabulary = const PresentVocabulary1();
    }
    Navigator.push(context, MaterialPageRoute(builder: (context) => targetVocabulary));
  }

  void _navigateToQuiz(BuildContext context) {
    _flutterTts.stop();
    Widget targetQuiz;

    // --- تحديث الربط للاختبار للدرس الثامن هنا ---
    if (widget.lessonNumber == 8) {
      targetQuiz = const GrammarQuiz8(); // الربط بصفحة الاختبار الجديدة
    } else if (widget.lessonNumber == 7) {
      targetQuiz = const TomQuiz7();
    } else if (widget.lessonNumber == 6) {
      targetQuiz = const SchoolQuiz6(); 
    } else if (widget.lessonNumber == 5) {
      targetQuiz = const ParkQuiz5();
    } else if (widget.lessonNumber == 4) {
      targetQuiz = const RestaurantQuiz4(); 
    } else if (widget.lessonNumber == 3) {
      targetQuiz = const WereYouQuiz3();
    } else if (widget.lessonNumber == 2) {
      targetQuiz = const WhatDidQuiz2();
    } else {
      targetQuiz = const PresentQuiz1();
    }
    Navigator.push(context, MaterialPageRoute(builder: (context) => targetQuiz));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverAppBar(
            expandedHeight: 220,
            pinned: true,
            iconTheme: const IconThemeData(color: Colors.white),
            backgroundColor: const Color(0xFF0F172A),
            flexibleSpace: FlexibleSpaceBar(
              centerTitle: true,
              title: Text(
                widget.lessonTitle, 
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.white)
              ),
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(colors: [Color(0xFF1E293B), Color(0xFF0F172A)]),
                ),
                child: Opacity(
                  opacity: 0.1,
                  child: Icon(
                    widget.lessonNumber >= 6 ? Icons.menu_book_rounded : Icons.park_rounded, 
                    size: 150, 
                    color: Colors.white
                  ),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("LEARNING PATH", style: TextStyle(letterSpacing: 2, fontWeight: FontWeight.w900, fontSize: 12, color: Colors.indigo)),
                  const SizedBox(height: 20),
                  
                  _buildMenuCard(
                    context,
                    title: "Lesson Content",
                    subtitle: _getSubtitle(),
                    icon: Icons.play_lesson_rounded,
                    color: const Color(0xFF6366F1),
                    onTap: () {
                      _speak("Let's study ${widget.lessonTitle}");
                      _navigateToLesson(context);
                    },
                  ),

                  _buildMenuCard(
                    context,
                    title: "Practice Homework",
                    subtitle: widget.lessonNumber == 8 ? "Language Review" : (widget.lessonNumber == 7 ? "Check your understanding" : "Solve activities"),
                    icon: Icons.edit_note_rounded,
                    color: const Color(0xFF10B981),
                    onTap: () {
                      _speak("Time for homework");
                      _navigateToHomework(context);
                    },
                  ),

                  _buildMenuCard(
                    context,
                    title: "Key Vocabulary",
                    subtitle: widget.lessonNumber == 8 ? "Reading & Stories" : "Explore new words",
                    icon: Icons.translate_rounded,
                    color: const Color(0xFFF59E0B),
                    onTap: () {
                      _speak("Explore stories and words");
                      _navigateToVocabulary(context);
                    },
                  ),

                  _buildMenuCard(
                    context,
                    title: "Unit Quiz",
                    subtitle: "Challenge yourself now",
                    icon: Icons.workspace_premium_rounded,
                    color: const Color(0xFFEF4444),
                    onTap: () {
                      _speak("Start the quiz, good luck");
                      _navigateToQuiz(context);
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _getSubtitle() {
    if (widget.lessonNumber == 8) return "Language Summary & Review";
    if (widget.lessonNumber == 7) return "Tom, Anne and Bill Story";
    if (widget.lessonNumber == 6) return "All on my way to school";
    if (widget.lessonNumber == 5) return "Let's go to the park";
    if (widget.lessonNumber == 4) return "At the restaurant";
    if (widget.lessonNumber == 3) return "Where were you?";
    if (widget.lessonNumber == 2) return "What did you do?";
    return "Present & Past";
  }

  Widget _buildMenuCard(BuildContext context, {required String title, required String subtitle, required IconData icon, required Color color, required VoidCallback onTap}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white, 
        borderRadius: BorderRadius.circular(24), 
        boxShadow: [BoxShadow(color: color.withOpacity(0.06), blurRadius: 20, offset: const Offset(0, 8))]
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(24),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(14), 
                  decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(16)), 
                  child: Icon(icon, color: color, size: 30)
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF1E293B))),
                      Text(subtitle, style: TextStyle(fontSize: 13, color: Colors.grey.shade500)),
                    ],
                  ),
                ),
                Icon(Icons.chevron_right_rounded, color: Colors.grey.shade300),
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