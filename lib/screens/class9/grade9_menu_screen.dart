import 'package:flutter/material.dart';

// --- استيراد الدروس ---
import 'unit1/lesson1/lesson1_presents.dart'; 
import 'unit1/lesson2/lesson2_job.dart'; 
import 'unit1/lesson3/lesson3_holidays.dart'; 
import 'unit1/lesson4/lesson4_postcard.dart';

// --- استيراد صفحات الواجب ---
import 'unit1/lesson1/homework1_presents.dart'; 
import 'unit1/lesson2/homework2_job.dart'; 
import 'unit1/lesson3/homework3_holidays.dart';
import 'unit1/lesson4/homework4_postcard.dart';

// --- استيراد صفحات المفردات ---
import 'unit1/lesson1/vocabulary1_presents.dart'; 
import 'unit1/lesson2/vocabulary2_job.dart'; 
import 'unit1/lesson3/vocab3_holiday.dart'; 
import 'unit1/lesson4/vocablary4_postcard.dart';

// --- استيراد صفحات الاختبار ---
import 'unit1/lesson1/quiz1_presents.dart'; 
import 'unit1/lesson2/quiz2_job.dart'; 
import 'unit1/lesson3/quiz3_holidays.dart'; 
import 'unit1/lesson4/quiz4_postcard.dart'; // <--- الربط الجديد للاختبار الشامل للدرس الرابع

class Grade9MenuScreen extends StatelessWidget {
  final String lessonTitle;
  final Color themeColor;

  const Grade9MenuScreen({
    super.key,
    required this.lessonTitle,
    required this.themeColor,
  });

  void _handleNavigation(BuildContext context, String title) {
    String currentTitle = lessonTitle.toLowerCase();
    debugPrint("Navigating from: $currentTitle - Category: $title");

    Widget? destination;

    // 1. منطق زر الشرح (The Lesson)
    if (title == "The Lesson") {
      if (currentTitle.contains("lesson 1") || currentTitle.contains("presents")) {
        destination = const Lesson1Presents();
      } 
      else if (currentTitle.contains("lesson 2") || currentTitle.contains("job")) {
        destination = const Lesson2Job();
      } 
      else if (currentTitle.contains("lesson 3") || currentTitle.contains("holiday")) {
        destination = const Lesson3Holidays();
      }
      else if (currentTitle.contains("lesson 4") || currentTitle.contains("postcard")) {
        destination = const Lesson4Postcard();
      }
    } 
    
    // 2. منطق زر المفردات (Vocabulary)
    else if (title == "Vocabulary") {
      if (currentTitle.contains("lesson 1") || currentTitle.contains("presents")) {
        destination = const Vocabulary1Presents();
      } 
      else if (currentTitle.contains("lesson 2") || currentTitle.contains("job")) {
        destination = const Vocabulary2Job();
      }
      else if (currentTitle.contains("lesson 3") || currentTitle.contains("holiday")) {
        destination = const Vocab3Holiday();
      } 
      else if (currentTitle.contains("lesson 4") || currentTitle.contains("postcard")) {
        destination = const VocabularyPage(); 
      }
    }

    // 3. منطق زر الواجب (Homework)
    else if (title == "Homework") {
      if (currentTitle.contains("lesson 1") || currentTitle.contains("presents")) {
        destination = const Homework1Presents();
      } 
      else if (currentTitle.contains("lesson 2") || currentTitle.contains("job")) {
        destination = const Homework2Job();
      } 
      else if (currentTitle.contains("lesson 3") || currentTitle.contains("holiday")) {
        destination = const Homework3Holidays();
      }
      else if (currentTitle.contains("lesson 4") || currentTitle.contains("postcard")) {
        destination = const Homework4Postcard();
      }
    }

    // 4. منطق زر الاختبار (Quiz) - تحديث الربط للدرس الرابع
    else if (title == "Quiz") {
      if (currentTitle.contains("lesson 1") || currentTitle.contains("presents")) {
        destination = const Quiz1Presents();
      } 
      else if (currentTitle.contains("lesson 2") || currentTitle.contains("job")) {
        destination = const Quiz2Job();
      }
      else if (currentTitle.contains("lesson 3") || currentTitle.contains("holiday")) {
        destination = const Quiz3Holidays();
      }
      else if (currentTitle.contains("lesson 4") || currentTitle.contains("postcard")) {
        // تم الربط بصفحة الاختبار الجديدة التي أنشأناها
        destination = const QuizPage(); 
      }
    }

    if (destination != null) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => destination!),
      );
    } else {
      _showSnackBar(context, "قسم $title للدرس $lessonTitle قيد التطوير..");
    }
  }

  void _showSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message, style: const TextStyle(fontFamily: 'Tajawal')),
        backgroundColor: themeColor,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> menuOptions = [
      {
        "title": "The Lesson",
        "subtitle": "شرح الدرس بالتفصيل",
        "icon": Icons.menu_book_rounded,
        "color": const Color(0xFF6366F1),
        "bgIcon": Icons.import_contacts_rounded
      },
      {
        "title": "Vocabulary",
        "subtitle": "قاموس الكلمات الجديدة",
        "icon": Icons.translate_rounded,
        "color": const Color(0xFF10B981),
        "bgIcon": Icons.g_translate_rounded
      },
      {
        "title": "Homework",
        "subtitle": "حل التمارين والواجبات",
        "icon": Icons.edit_note_rounded,
        "color": const Color(0xFFF59E0B),
        "bgIcon": Icons.history_edu_rounded
      },
      {
        "title": "Quiz",
        "subtitle": "اختبر معلوماتك الآن",
        "icon": Icons.psychology_rounded,
        "color": const Color(0xFF8B5CF6),
        "bgIcon": Icons.tips_and_updates_rounded
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF0F4F8),
      appBar: AppBar(
        title: Text(lessonTitle, 
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.white)),
        backgroundColor: themeColor,
        centerTitle: true,
        elevation: 0,
        toolbarHeight: 80,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(35)),
        ),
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
                                child: Icon(
                                  option['bgIcon'],
                                  size: 70,
                                  color: option['color'].withOpacity(0.04),
                                ),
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
                                          child: const Text("ACTIVITY", 
                                            style: TextStyle(color: Colors.black54, fontWeight: FontWeight.bold, fontSize: 10)),
                                        ),
                                        const SizedBox(height: 8),
                                        Text(option['title'], 
                                          style: const TextStyle(color: Color(0xFF2D3748), fontWeight: FontWeight.w800, fontSize: 17)),
                                        const SizedBox(height: 4),
                                        Text(option['subtitle'], 
                                          style: const TextStyle(color: Colors.black38, fontSize: 12)),
                                      ],
                                    ),
                                  ),
                                  Icon(Icons.arrow_forward_ios_rounded, 
                                    color: option['color'].withOpacity(0.3), size: 18),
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
                        colors: [option['color'], option['color'].withOpacity(0.8)],
                        begin: Alignment.topCenter, end: Alignment.bottomCenter,
                      ),
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(28),
                        bottomLeft: Radius.circular(28),
                        topRight: Radius.circular(5),
                        bottomRight: Radius.circular(45),
                      ),
                    ),
                    child: Center(
                      child: Icon(option['icon'], color: Colors.white, size: 30),
                    ),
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