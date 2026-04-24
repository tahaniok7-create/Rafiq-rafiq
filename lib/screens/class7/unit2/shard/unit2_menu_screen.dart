import 'package:flutter/material.dart';

// ✅ 1. استيرادات درس الفصل (Lesson 6)
import '../class/classroom_prepositions_screen.dart'; 
import '../class/classroom_homework_screen.dart';
import '../class/classroom_vocabulary_screen.dart'; 
import '../class/classroom_quiz_screen.dart';
import '../class/classroom_video_screen.dart'; 

// ✅ بقية الاستيرادات للدروس من 1 إلى 5
import '../part of body/body_parts_lesson_screen.dart';
import '../part of body/body_parts_homework_screen.dart';
import '../part of body/body_parts_matching_quiz_screen.dart'; 
import '../part of body/body_parts_vocabulary_screen.dart';
import '../part of body/body_parts_video.dart'; 
import '../names of objects/video_object.dart'; 
import '../names of objects/learn_objects_screen.dart'; 
import '../names of objects/homework_objects_screen.dart';
import '../names of objects/unit2_lesson2_test_screen.dart';
import '../names of objects/unit2_lesson2_vocabulary_screen.dart';
import '../colour/colours_homework.dart'; 
import '../colour/colours_video.dart'; 
import '../colour/colours_quiz_screen.dart'; 
import '../colour/colours_vocabulary_screen.dart'; 
import '../colour/lesson_colors_screen.dart';
import '../greeting/greeting_homework.dart'; 
import '../greeting/greetings_lesson_screen.dart'; 
import '../greeting/unit2_test_screen.dart'; 
import '../greeting/unit2_vocabulary_screen.dart';
import '../possession/lesson_possession_screen.dart';
import '../possession/possession_vocabulary_screen.dart';
import '../possession/possession_homework_screen.dart';
import '../possession/possession_quiz_screen.dart';
import '../possession/video_possession_screen.dart';

class Unit2MenuScreen extends StatelessWidget {
  final String lessonTitle;
  final Color themeColor;

  const Unit2MenuScreen({
    super.key, 
    required this.lessonTitle, 
    required this.themeColor
  });

  void _handleNavigation(BuildContext context, String type) {
    final String title = lessonTitle.toLowerCase().trim();

    // 🏫 الدرس السادس: Classroom (منطق الربط المحدث)
    if (title.contains("class") || title.contains("room") || title.contains("6") || title.contains("غرفة") || title.contains("صف")) {
      if (type == "learn") {
        Navigator.push(context, MaterialPageRoute(builder: (context) => const ClassroomPrepositionsScreen()));
      } else if (type == "video") {
        Navigator.push(context, MaterialPageRoute(builder: (context) => const ClassroomVideoScreen()));
      } else if (type == "homework") {
        Navigator.push(context, MaterialPageRoute(builder: (context) => const ClassroomHomeworkScreen()));
      } else if (type == "vocabulary") {
        Navigator.push(context, MaterialPageRoute(builder: (context) => const ClassroomVocabularyScreen()));
      } else if (type == "quiz") {
        Navigator.push(context, MaterialPageRoute(builder: (context) => const ClassroomQuizScreen()));
      }
      return; 
    }

    // 🎥 منطق الفيديوهات للدروس من 1 إلى 5
    if (type == "video") {
      if (title.contains("colo") || title.contains("3")) {
        Navigator.push(context, MaterialPageRoute(builder: (context) => const ColoursVideoScreen()));
      } else if (title.contains("possession") || title.contains("4")) {
        Navigator.push(context, MaterialPageRoute(builder: (context) => const VideoPossessionScreen()));
      } else if (title.contains("body") || title.contains("5")) {
        Navigator.push(context, MaterialPageRoute(builder: (context) => const BodyPartsVideoScreen()));
      } else if (title.contains("greeting") || title.contains("1")) {
         _showComingSoon(context, "Video");
      } else {
        Navigator.push(context, MaterialPageRoute(builder: (context) => const VideoObjectScreen()));
      }
      return;
    }

    // 👋 باقي الدروس (Greeting, Objects, Colours, Possession, Body Parts)
    if (title.contains("greeting") || title.contains("1")) {
      if (type == "learn") Navigator.push(context, MaterialPageRoute(builder: (context) => const GreetingsLessonScreen()));
      if (type == "homework") Navigator.push(context, MaterialPageRoute(builder: (context) => const GreetingHomeworkScreen()));
      if (type == "quiz") Navigator.push(context, MaterialPageRoute(builder: (context) => const Unit2TestScreen()));
      if (type == "vocabulary") Navigator.push(context, MaterialPageRoute(builder: (context) => Unit2VocabularyScreen(themeColor: themeColor)));
      return; 
    }

    if (title.contains("object") || title.contains("2")) {
      if (type == "learn") Navigator.push(context, MaterialPageRoute(builder: (context) => const LearnObjectsScreen()));
      if (type == "homework") Navigator.push(context, MaterialPageRoute(builder: (context) => const HomeworkObjectsScreen()));
      if (type == "quiz") Navigator.push(context, MaterialPageRoute(builder: (context) => Unit2Lesson2TestScreen(themeColor: themeColor)));
      if (type == "vocabulary") Navigator.push(context, MaterialPageRoute(builder: (context) => Unit2Lesson2VocabularyScreen(themeColor: themeColor)));
      return;
    } 

    if (title.contains("colo") || title.contains("3")) {
      if (type == "learn") Navigator.push(context, MaterialPageRoute(builder: (context) => const LessonColorsScreen()));
      if (type == "homework") Navigator.push(context, MaterialPageRoute(builder: (context) => const ColoursHomeworkScreen()));
      if (type == "vocabulary") Navigator.push(context, MaterialPageRoute(builder: (context) => const ColoursVocabularyScreen()));
      if (type == "quiz") Navigator.push(context, MaterialPageRoute(builder: (context) => const ColoursQuizScreen()));
      return;
    }

    if (title.contains("possession") || title.contains("4")) {
      if (type == "learn") Navigator.push(context, MaterialPageRoute(builder: (context) => const LessonPossessionScreen()));
      if (type == "vocabulary") Navigator.push(context, MaterialPageRoute(builder: (context) => const PossessionVocabularyScreen()));
      if (type == "homework") Navigator.push(context, MaterialPageRoute(builder: (context) => const PossessionHomeworkScreen()));
      if (type == "quiz") Navigator.push(context, MaterialPageRoute(builder: (context) => const PossessionQuizScreen()));
      return;
    }

    if (title.contains("body") || title.contains("5")) {
      if (type == "learn") Navigator.push(context, MaterialPageRoute(builder: (context) => const BodyPartsLessonScreen()));
      if (type == "homework") Navigator.push(context, MaterialPageRoute(builder: (context) => const BodyPartsHomeworkScreen()));
      if (type == "quiz") Navigator.push(context, MaterialPageRoute(builder: (context) => const BodyPartsMatchingQuizScreen()));
      if (type == "vocabulary") Navigator.push(context, MaterialPageRoute(builder: (context) => const BodyPartsVocabularyScreen()));
      return;
    } 

    _showComingSoon(context, type);
  }

  void _showComingSoon(BuildContext context, String type) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Coming soon: $type for '$lessonTitle'"), 
        behavior: SnackBarBehavior.floating,
        backgroundColor: Colors.orangeAccent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F2F5),
      body: CustomScrollView(
        slivers: [
          _buildModernAppBar(context),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 25, 20, 10),
              child: Row(
                children: [
                  Container(width: 4, height: 20, decoration: BoxDecoration(color: themeColor, borderRadius: BorderRadius.circular(2))),
                  const SizedBox(width: 8),
                  const Text("Learning Path", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: Color(0xFF2D3142))),
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                _buildModernCard(context, "Listen & Learn", "Interactive study session", Icons.headphones_rounded, const Color(0xFF4A90E2), "learn"),
                _buildModernCard(context, "Watch Video", "Animated lesson songs", Icons.play_circle_fill_rounded, const Color(0xFF9B51E0), "video"),
                _buildModernCard(context, "Homework", "Review and practice writing", Icons.edit_document, const Color(0xFF27AE60), "homework"),
                _buildModernCard(context, "Vocabulary", "Master new keywords", Icons.translate_rounded, const Color(0xFFF2994A), "vocabulary"),
                _buildModernCard(context, "Smart Quiz", "Measure your progress", Icons.stars_rounded, const Color(0xFFEB5757), "quiz"),
                const SizedBox(height: 30),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildModernAppBar(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 180.0,
      floating: false,
      pinned: true,
      elevation: 0,
      centerTitle: true,
      backgroundColor: themeColor,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
        onPressed: () => Navigator.pop(context),
      ),
      flexibleSpace: FlexibleSpaceBar(
        centerTitle: true,
        title: Text(lessonTitle, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18, shadows: [Shadow(blurRadius: 10, color: Colors.black26, offset: Offset(0, 2))])),
        background: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [themeColor, themeColor.withValues(alpha: 0.7)],
            ),
          ),
          child: Stack(
            children: [
              Positioned(right: -30, top: -30, child: CircleAvatar(radius: 80, backgroundColor: Colors.white.withValues(alpha: 0.1))),
              Positioned(left: 20, bottom: 60, child: Icon(Icons.menu_book_rounded, size: 80, color: Colors.white.withValues(alpha: 0.15))),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildModernCard(BuildContext context, String title, String sub, IconData icon, Color cardColor, String type) {
    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: cardColor.withValues(alpha: 0.12),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(24),
          onTap: () => _handleNavigation(context, type),
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: cardColor.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Icon(icon, color: cardColor, size: 30),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Color(0xFF2D3142))),
                      const SizedBox(height: 4),
                      Text(sub, style: TextStyle(fontSize: 13, color: Colors.grey.shade500, fontWeight: FontWeight.w400)),
                    ],
                  ),
                ),
                Icon(Icons.arrow_forward_ios_rounded, size: 18, color: Colors.grey.shade300),
              ],
            ),
          ),
        ),
      ),
    );
  }
}