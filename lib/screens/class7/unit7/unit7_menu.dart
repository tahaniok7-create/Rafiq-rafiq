import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

//  استيرادات الدرس الأول
import 'package:rafiq/screens/class7/unit7/lesson1/furniture_lesson1.dart'; 
import 'package:rafiq/screens/class7/unit7/lesson1/furniture_homework1.dart'; 
import 'package:rafiq/screens/class7/unit7/lesson1/furniture_vocabulary1.dart';
import 'package:rafiq/screens/class7/unit7/lesson1/furniture_quiz1.dart'; //  إضافة استيراد الكويز الجديد

// استرداد صفحات الدرس 2
import 'package:rafiq/screens/class7/unit7/lesson2/first_lesson2.dart'; 
import 'package:rafiq/screens/class7/unit7/lesson2/first_homework2.dart';
import 'package:rafiq/screens/class7/unit7/lesson2/first_vocabulary2.dart'; 
import 'package:rafiq/screens/class7/unit7/lesson2/first_quiz2.dart';
// استردا صفحات الدرس 3
import 'package:rafiq/screens/class7/unit7/lesson3/where_lesson3.dart'; 
import 'package:rafiq/screens/class7/unit7/lesson3/where_homework3.dart';
import 'package:rafiq/screens/class7/unit7/lesson3/where_vocabulary.dart';
import 'package:rafiq/screens/class7/unit7/lesson3/where_quiz3.dart'; 
// استرداد صفحات الدرس 7
import 'package:rafiq/screens/class7/unit7/lesson7/street_lesson7.dart'; 
import 'package:rafiq/screens/class7/unit7/lesson7/street_homework7.dart';
import 'package:rafiq/screens/class7/unit7/lesson7/street_vocabluary7.dart';
import 'package:rafiq/screens/class7/unit7/lesson7/street_quiz7.dart';
// استرداد صفحات الدرس 6
import 'package:rafiq/screens/class7/unit7/lesson6/phone_lesson6.dart'; 
import 'package:rafiq/screens/class7/unit7/lesson6/phone_homework6.dart'; 
import 'package:rafiq/screens/class7/unit7/lesson6/phone_vocabluary6.dart';
import 'package:rafiq/screens/class7/unit7/lesson6/phone_quiz6.dart';
// استرداد صفحات الدرس 5
import 'package:rafiq/screens/class7/unit7/lesson5/myhouse_lesson5.dart';
import 'package:rafiq/screens/class7/unit7/lesson5/myhouse_homework5.dart'; 
import 'package:rafiq/screens/class7/unit7/lesson5/myhouse_vocabluary5.dart';
import 'package:rafiq/screens/class7/unit7/lesson5/myhouse_quiz5.dart';
// استرداد صفحات الدرس 4
import 'package:rafiq/screens/class7/unit7/lesson4/myroom_lesson4.dart';
import 'package:rafiq/screens/class7/unit7/lesson4/myroom_homework4.dart';
import 'package:rafiq/screens/class7/unit7/lesson4/myroom_vocabulary4.dart';
import 'package:rafiq/screens/class7/unit7/lesson4/myroom_quiz4.dart';


class Unit7MenuScreen extends StatefulWidget {
  final int lessonNumber;
  final String lessonTitle;

  const Unit7MenuScreen({
    super.key,
    required this.lessonNumber,
    required this.lessonTitle,
  });

  @override
  State<Unit7MenuScreen> createState() => _Unit7MenuScreenState();
}

class _Unit7MenuScreenState extends State<Unit7MenuScreen> {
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

  String _getLessonSubtitle() {
    switch (widget.lessonNumber) {
      case 1: return "Learning about Furniture";
      case 2: return "Mastering First Words";
      case 3: return "Asking 'Where' easily";
      case 4: return "Exploring My Room";
      case 5: return "All about My House";
      case 6: return "Using the Phone";
      case 7: return "Walking in the Street";
      default: return "Continue your learning journey";
    }
  }

  void _navigateTo(BuildContext context, String type) {
    _flutterTts.stop();

    // ✅ منطق الدرس الأول
    if (widget.lessonNumber == 1) {
      switch (type) {
        case "lesson":
          Navigator.push(context, MaterialPageRoute(builder: (context) => const FurnitureLesson1()));
          break;
        case "homework":
          Navigator.push(context, MaterialPageRoute(builder: (context) => const FurnitureHomework1()));
          break;
        case "vocab":
          Navigator.push(context, MaterialPageRoute(builder: (context) => const FurnitureVocabulary1()));
          break;
        case "quiz": // ✅ تم الربط هنا
          Navigator.push(context, MaterialPageRoute(builder: (context) => const FurnitureQuiz1()));
          break;
        default:
          _showUnderConstruction(context);
      }
    }
    // ✅ منطق الدرس الثاني
    else if (widget.lessonNumber == 2) {
      switch (type) {
        case "lesson":
          Navigator.push(context, MaterialPageRoute(builder: (context) => const FirstLesson2()));
          break;
        case "homework":
          Navigator.push(context, MaterialPageRoute(builder: (context) => const FirstHomework2()));
          break;
        case "vocab":
          Navigator.push(context, MaterialPageRoute(builder: (context) => const FirstVocabulary2()));
          break;
        case "quiz":
          Navigator.push(context, MaterialPageRoute(builder: (context) => const FirstQuiz2()));
          break;
        default:
          _showUnderConstruction(context);
      }
    }
    // ✅ منطق الدرس الثالث
    else if (widget.lessonNumber == 3) {
      switch (type) {
        case "lesson":
          Navigator.push(context, MaterialPageRoute(builder: (context) => const WhereLesson3()));
          break;
        case "homework":
          Navigator.push(context, MaterialPageRoute(builder: (context) => const WhereHomework3()));
          break;
        case "vocab":
          Navigator.push(context, MaterialPageRoute(builder: (context) => const WhereVocabulary()));
          break;
        case "quiz":
          Navigator.push(context, MaterialPageRoute(builder: (context) => const WhereQuiz3()));
          break;
        default:
          _showUnderConstruction(context);
      }
    }
    // ✅ منطق الدرس الرابع
    else if (widget.lessonNumber == 4) {
      switch (type) {
        case "lesson":
          Navigator.push(context, MaterialPageRoute(builder: (context) => const MyRoomLesson4()));
          break;
        case "homework":
          Navigator.push(context, MaterialPageRoute(builder: (context) => const MyRoomHomework4()));
          break;
        case "vocab":
          Navigator.push(context, MaterialPageRoute(builder: (context) => const MyRoomVocabulary4()));
          break;
        case "quiz":
          Navigator.push(context, MaterialPageRoute(builder: (context) => const MyRoomQuiz4()));
          break;
        default:
          _showUnderConstruction(context);
      }
    } 
    // ✅ منطق الدرس الخامس
    else if (widget.lessonNumber == 5) {
      switch (type) {
        case "lesson":
          Navigator.push(context, MaterialPageRoute(builder: (context) => const MyHouseLesson5()));
          break;
        case "homework":
          Navigator.push(context, MaterialPageRoute(builder: (context) => const MyHouseHomework5()));
          break;
        case "vocab":
          Navigator.push(context, MaterialPageRoute(builder: (context) => const MyHouseVocabulary5()));
          break;
        case "quiz":
          Navigator.push(context, MaterialPageRoute(builder: (context) => const MyHouseQuiz5()));
          break;
        default:
          _showUnderConstruction(context);
      }
    } 
    // ✅ منطق الدرس السادس
    else if (widget.lessonNumber == 6) {
      switch (type) {
        case "lesson":
          Navigator.push(context, MaterialPageRoute(builder: (context) => const PhoneLesson6()));
          break;
        case "homework":
          Navigator.push(context, MaterialPageRoute(builder: (context) => const PhoneHomework6()));
          break;
        case "vocab":
          Navigator.push(context, MaterialPageRoute(builder: (context) => const PhoneVocabulary6()));
          break;
        case "quiz":
          Navigator.push(context, MaterialPageRoute(builder: (context) => const PhoneQuiz6()));
          break;
        default:
          _showUnderConstruction(context);
      }
    } 
    // ✅ منطق الدرس السابع
    else if (widget.lessonNumber == 7) {
      switch (type) {
        case "lesson":
          Navigator.push(context, MaterialPageRoute(builder: (context) => const StreetLesson7()));
          break;
        case "homework":
          Navigator.push(context, MaterialPageRoute(builder: (context) => const StreetHomework7()));
          break;
        case "vocab":
          Navigator.push(context, MaterialPageRoute(builder: (context) => const StreetVocabulary7()));
          break;
        case "quiz":
          Navigator.push(context, MaterialPageRoute(builder: (context) => const StreetQuiz7()));
          break;
        default:
          _showUnderConstruction(context);
      }
    } else {
      _showUnderConstruction(context);
    }
  }

  void _showUnderConstruction(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("This section will be available soon!"),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverAppBar(
            expandedHeight: 220.0,
            floating: false,
            pinned: true,
            elevation: 0,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white),
              onPressed: () => Navigator.pop(context),
            ),
            backgroundColor: const Color(0xFF1E293B),
            flexibleSpace: FlexibleSpaceBar(
              centerTitle: false,
              titlePadding: const EdgeInsets.only(left: 20, bottom: 16),
              title: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "UNIT 07 - LESSON 0${widget.lessonNumber}", 
                    style: const TextStyle(color: Colors.white60, fontSize: 10, fontWeight: FontWeight.w900)
                  ),
                  Text(
                    widget.lessonTitle, 
                    style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)
                  ),
                ],
              ),
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [Color(0xFF0F172A), Color(0xFF334155)],
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 70,
                    left: 20,
                    child: Text(
                      _getLessonSubtitle(),
                      style: TextStyle(color: Colors.white.withOpacity(0.4), fontSize: 14, fontWeight: FontWeight.w500),
                    ),
                  ),
                  Positioned(
                    top: -50,
                    right: -50,
                    child: CircleAvatar(radius: 100, backgroundColor: Colors.white.withOpacity(0.05)),
                  ),
                ],
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Container(
              padding: const EdgeInsets.fromLTRB(20, 30, 20, 20),
              decoration: const BoxDecoration(
                color: Color(0xFFF8FAFC),
                borderRadius: BorderRadius.only(topLeft: Radius.circular(35), topRight: Radius.circular(35)),
              ),
              child: Column(
                children: [
                  _buildModernButton(context, "Lesson Content", "interactive study", Icons.auto_stories_rounded, const Color(0xFF6366F1), "lesson"),
                  _buildModernButton(context, "Smart Homework", "Practice exercises", Icons.assignment_turned_in_rounded, const Color(0xFF10B981), "homework"),
                  _buildModernButton(context, "Vocabulary Lab", "Words & audio", Icons.psychology_rounded, const Color(0xFFF59E0B), "vocab"),
                  _buildModernButton(context, "Knowledge Quiz", "Final challenge", Icons.workspace_premium_rounded, const Color(0xFFEF4444), "quiz"),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildModernButton(BuildContext context, String title, String sub, IconData icon, Color color, String type) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(color: color.withOpacity(0.08), blurRadius: 20, offset: const Offset(0, 10)),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () {
              _speak(title);
              _navigateTo(context, type);
            },
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: color.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Icon(icon, color: color, size: 30),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF1E293B))),
                        Text(sub, style: TextStyle(fontSize: 13, color: Colors.grey.shade500)),
                      ],
                    ),
                  ),
                  Icon(Icons.arrow_forward_ios_rounded, color: Colors.grey.shade300, size: 16),
                ],
              ),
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