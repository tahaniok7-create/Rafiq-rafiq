import 'package:flutter/material.dart';
// استيرادات Unit 2 - Lesson 1
import 'package:rafiq/screens/class9/unit2/lesson1/looklike_lesson1.dart';
import 'package:rafiq/screens/class9/unit2/lesson1/looklike_homework1.dart';
import 'package:rafiq/screens/class9/unit2/lesson1/looklike_vocabulary1.dart'; 
import 'package:rafiq/screens/class9/unit2/lesson1/looklike_quiz1.dart'; // الاستيراد الجديد للاختبار

// استيرادات Unit 2 - Lesson 2
import 'package:rafiq/screens/class9/unit2/lesson2/opposites_lesson2.dart'; 
import 'package:rafiq/screens/class9/unit2/lesson2/opposites_homework2.dart';
import 'package:rafiq/screens/class9/unit2/lesson2/opposites_vocabulary2.dart'; 
import 'package:rafiq/screens/class9/unit2/lesson2/opposites_quiz2.dart';

// استيرادات Unit 2 - Lesson 3
import 'package:rafiq/screens/class9/unit2/lesson3/people_lesson3.dart';
import 'package:rafiq/screens/class9/unit2/lesson3/people_homework3.dart';
import 'package:rafiq/screens/class9/unit2/lesson3/people_vocabulary3.dart'; 
import 'package:rafiq/screens/class9/unit2/lesson3/people_quiz3.dart';

// استيرادات Unit 2 - Lesson 4 (الحيوانات)
import 'package:rafiq/screens/class9/unit2/lesson4/animals_lesson4.dart';
import 'package:rafiq/screens/class9/unit2/lesson4/animals_vocabulary4.dart';
import 'package:rafiq/screens/class9/unit2/lesson4/animals_homework4.dart';
import 'package:rafiq/screens/class9/unit2/lesson4/animals_quiz4.dart'; 

// استيرادات Unit 2 - Lesson 5 (الوقت)
import 'package:rafiq/screens/class9/unit2/lesson5/time_lesson5.dart';
import 'package:rafiq/screens/class9/unit2/lesson5/time_homework5.dart'; 
import 'package:rafiq/screens/class9/unit2/lesson5/time_vocabulary5.dart';
import 'package:rafiq/screens/class9/unit2/lesson5/time_quiz5.dart';

// استيرادات Unit 2 - Lesson 6 (اللقاء)
import 'package:rafiq/screens/class9/unit2/lesson6/meet_lesson6.dart';
import 'package:rafiq/screens/class9/unit2/lesson6/meet_homework6.dart';
import 'package:rafiq/screens/class9/unit2/lesson6/meet_vocabulary6.dart';
import 'package:rafiq/screens/class9/unit2/lesson6/meet_quiz6.dart'; 

// استيراد Unit 2 - Lesson 7 (القيام بالأشياء)
import 'package:rafiq/screens/class9/unit2/lesson7/do_lesson7.dart';
import 'package:rafiq/screens/class9/unit2/lesson7/do_homework7.dart';
import 'package:rafiq/screens/class9/unit2/lesson7/do_vocabulary7.dart';
import 'package:rafiq/screens/class9/unit2/lesson7/do_quiz7.dart'; 

// استيرادات Unit 2 - Lesson 8
import 'package:rafiq/screens/class9/unit2/lesson8/garden_lesson8.dart';
import 'package:rafiq/screens/class9/unit2/lesson8/garden_homework8.dart';
import 'package:rafiq/screens/class9/unit2/lesson8/garden_vocabulary8.dart';
import 'package:rafiq/screens/class9/unit2/lesson8/garden_quiz8.dart';

// استيرادات Unit 2 - Lesson 9
import 'package:rafiq/screens/class9/unit2/lesson9/going_lesson9.dart'; 
import 'package:rafiq/screens/class9/unit2/lesson9/going_homework9.dart'; 
import 'package:rafiq/screens/class9/unit2/lesson9/going_vocabulary9.dart';
import 'package:rafiq/screens/class9/unit2/lesson9/going_quiz9.dart';

// --- استيرادات الدرس العاشر ---
import 'package:rafiq/screens/class9/unit2/lesson10/snake_lesson10.dart';
import 'package:rafiq/screens/class9/unit2/lesson10/snak_homework10.dart';
import 'package:rafiq/screens/class9/unit2/lesson10/snak_vocabulary10.dart';
import 'package:rafiq/screens/class9/unit2/lesson10/snak_quiz10.dart';

// --- استيراد الدرس الحادي عشر (Review) ---
import 'package:rafiq/screens/class9/unit2/lesson11/review_lesson11.dart';
import 'package:rafiq/screens/class9/unit2/lesson11/review_homework11.dart';
import 'package:rafiq/screens/class9/unit2/lesson11/review_vocabulary11.dart';
import 'package:rafiq/screens/class9/unit2/lesson11/review_quiz11.dart'; 

class Unit2MenuScreen extends StatelessWidget {
  final String lessonTitle;
  final Color themeColor;

  const Unit2MenuScreen({
    super.key,
    required this.lessonTitle,
    required this.themeColor,
  });

  void _handleNavigation(BuildContext context, String title) {
    String currentTitle = lessonTitle.toLowerCase().trim();
    Widget? destination;

    if (title == "The Lesson") {
      if (currentTitle.contains("look like")) {
        destination = const LookLikeLesson1();
      } else if (currentTitle.contains("opposites")) {
        destination = const OppositesLesson2();
      } else if (currentTitle.contains("people")) {
        destination = const PeopleLesson3();
      } else if (currentTitle.contains("animals")) {
        destination = const AnimalsLesson4();
      } else if (currentTitle.contains("time")) {
        destination = const TimeLesson5();
      } else if (currentTitle.contains("meet") || currentTitle.contains("6")) {
        destination = const MeetLesson6();
      } else if (currentTitle.contains("do") || currentTitle.contains("7")) {
        destination = const DoLesson7(); 
      } else if (currentTitle.contains("garden") || currentTitle.contains("8")) {
        destination = const GardenLesson8();
      } else if (currentTitle.contains("going") || currentTitle.contains("9")) {
        destination = const GoingLesson9();
      } else if (currentTitle.contains("snake") || currentTitle.contains("10")) {
        destination = const SnakeLesson10();
      } else if (currentTitle.contains("review") || currentTitle.contains("11")) {
        destination = const ReviewLesson11();
      }
    } 
    else if (title == "Vocabulary") {
      if (currentTitle.contains("look like")) {
        destination = const LookLikeVocabulary1();
      } else if (currentTitle.contains("opposites")) {
        destination = const OppositesVocabulary2(); 
      } else if (currentTitle.contains("people")) {
        destination = const PeopleVocabulary3();
      } else if (currentTitle.contains("animals")) {
        destination = const AnimalsVocabulary4();
      } else if (currentTitle.contains("time")) {
        destination = const TimeVocabulary5();
      } else if (currentTitle.contains("meet") || currentTitle.contains("6")) {
        destination = const MeetVocabulary6(); 
      } else if (currentTitle.contains("do") || currentTitle.contains("7")) {
        destination = const DoVocabulary7();
      } else if (currentTitle.contains("garden") || currentTitle.contains("8")) {
        destination = const GardenVocabulary8();
      } else if (currentTitle.contains("going") || currentTitle.contains("9")) {
        destination = const GoingVocabulary9();
      } else if (currentTitle.contains("snake") || currentTitle.contains("10")) {
        destination = const SnakeVocabulary10();
      } else if (currentTitle.contains("review") || currentTitle.contains("11")) {
        destination = const ReviewVocabulary11();
      }
    }
    else if (title == "Homework") {
      if (currentTitle.contains("look like")) {
        destination = const LookLikeHomework1();
      } else if (currentTitle.contains("opposites")) {
        destination = const OppositesHomework2();
      } else if (currentTitle.contains("people")) {
        destination = const PeopleHomework3();
      } else if (currentTitle.contains("animals")) {
        destination = const AnimalsHomework4();
      } else if (currentTitle.contains("time")) {
        destination = const TimeHomework5();
      } else if (currentTitle.contains("meet") || currentTitle.contains("6")) {
        destination = const MeetHomework6();
      } else if (currentTitle.contains("do") || currentTitle.contains("7")) {
        destination = const DoHomework7(); 
      } else if (currentTitle.contains("garden") || currentTitle.contains("8")) {
        destination = const GardenHomework8();
      } else if (currentTitle.contains("going") || currentTitle.contains("9")) {
        destination = const GoingHomework9();
      } else if (currentTitle.contains("snake") || currentTitle.contains("10")) {
        destination = const SnakeHomework10();
      } else if (currentTitle.contains("review") || currentTitle.contains("11")) {
        destination = const ReviewHomework11();
      }
    }
    else if (title == "Quiz") {
      if (currentTitle.contains("look like")) {
        destination = const LookLikeQuiz1(); // الربط الجديد باختبار الدرس الأول
      } else if (currentTitle.contains("opposites")) {
        destination = const OppositesQuiz2();
      } else if (currentTitle.contains("people")) {
        destination = const PeopleQuiz3();
      } else if (currentTitle.contains("animals")) {
        destination = const AnimalsQuiz4();
      } else if (currentTitle.contains("time")) {
        destination = const TimeQuiz5();
      } else if (currentTitle.contains("meet") || currentTitle.contains("6")) {
        destination = const MeetQuiz6();
      } else if (currentTitle.contains("do") || currentTitle.contains("7")) {
        destination = const DoQuiz7();
      } else if (currentTitle.contains("garden") || currentTitle.contains("8")) {
        destination = const GardenQuiz8();
      } else if (currentTitle.contains("going") || currentTitle.contains("9")) {
        destination = const GoingQuiz9();
      } else if (currentTitle.contains("snake") || currentTitle.contains("10")) {
        destination = const SnakeQuiz10();
      } else if (currentTitle.contains("review") || currentTitle.contains("11")) {
        destination = const ReviewQuiz11();
      }
    }

    if (destination != null) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => destination!),
      );
    } else {
      _showSnackBar(context, "Section $title for lesson $lessonTitle is currently under development..");
    }
  }

  void _showSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message, style: const TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: themeColor,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> menuOptions = [
      {
        "title": "The Lesson",
        "subtitle": "Lesson explanation with audio and visuals",
        "icon": Icons.auto_stories_rounded,
        "color": const Color(0xFF008080), 
        "bgIcon": Icons.menu_book_rounded
      },
      {
        "title": "Vocabulary",
        "subtitle": "Word dictionary and translation",
        "icon": Icons.style_rounded,
        "color": const Color(0xFFE91E63), 
        "bgIcon": Icons.translate_rounded
      },
      {
        "title": "Homework",
        "subtitle": "Exercise solutions and activities",
        "icon": Icons.task_alt_rounded,
        "color": const Color(0xFF673AB7), 
        "bgIcon": Icons.history_edu_rounded
      },
      {
        "title": "Quiz",
        "subtitle": "Knowledge challenge and evaluation",
        "icon": Icons.workspace_premium_rounded,
        "color": const Color(0xFFFF5722), 
        "bgIcon": Icons.quiz_rounded
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF4F7F6),
      appBar: AppBar(
        title: Text(lessonTitle, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.white)),
        backgroundColor: themeColor,
        centerTitle: true,
        elevation: 0,
        toolbarHeight: 80,
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(bottom: Radius.circular(35))),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 25),
        itemCount: menuOptions.length,
        physics: const BouncingScrollPhysics(),
        itemBuilder: (context, index) {
          final option = menuOptions[index];
          return Container(
            margin: const EdgeInsets.only(bottom: 20),
            child: Stack(
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(28),
                    boxShadow: [
                      BoxShadow(
                        color: option['color'].withOpacity(0.12),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(28),
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: () => _handleNavigation(context, option['title']),
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(85, 20, 15, 20),
                          child: Stack(
                            children: [
                              Positioned(
                                right: -10,
                                bottom: -10,
                                child: Icon(option['bgIcon'], size: 70, color: option['color'].withOpacity(0.05)),
                              ),
                              Row(
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Container(
                                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                          decoration: BoxDecoration(
                                            color: option['color'].withOpacity(0.1),
                                            borderRadius: BorderRadius.circular(8),
                                          ),
                                          child: const Text("UNIT 2 TASK", style: TextStyle(color: Colors.black54, fontWeight: FontWeight.bold, fontSize: 10)),
                                        ),
                                        const SizedBox(height: 8),
                                        Text(option['title'], style: const TextStyle(color: Color(0xFF2D3748), fontWeight: FontWeight.w800, fontSize: 17)),
                                        const SizedBox(height: 4),
                                        Text(option['subtitle'], style: const TextStyle(color: Colors.black38, fontSize: 12)),
                                      ],
                                    ),
                                  ),
                                  Icon(Icons.arrow_forward_ios_rounded, color: option['color'].withOpacity(0.3), size: 18),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  left: 0, top: 0, bottom: 0,
                  child: Container(
                    width: 70,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [option['color'], option['color'].withOpacity(0.7)],
                        begin: Alignment.topCenter, end: Alignment.bottomCenter,
                      ),
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(28),
                        bottomLeft: Radius.circular(28),
                        topRight: Radius.circular(5),
                        bottomRight: Radius.circular(45),
                      ),
                    ),
                    child: Center(child: Icon(option['icon'], color: Colors.white, size: 30)),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}