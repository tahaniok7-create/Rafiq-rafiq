import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

// ✅ استيرادات درس Bill (Lesson 2)
import 'package:rafiq/screens/class8/unit1/bill/bill_lesson_page.dart';
import 'package:rafiq/screens/class8/unit1/bill/bill_homework_page.dart';
import 'package:rafiq/screens/class8/unit1/bill/bill_vocabulary_page.dart';
import 'package:rafiq/screens/class8/unit1/bill/bill_quiz_page.dart';

// ✅ استيرادات درس Songs / Greeting (Lesson 1)
import 'package:rafiq/screens/class8/unit1/song/lesson_songs_screen.dart';
import 'package:rafiq/screens/class8/unit1/song/homework_page.dart';
import 'package:rafiq/screens/class8/unit1/song/vocabulary_homework_page.dart';
import 'package:rafiq/screens/class8/unit1/song/verb_master_quiz_page.dart';

// ✅ استيرادات درس Tim & Saleh
import 'package:rafiq/screens/class8/unit1/tim/tim_saleh_lesson_page.dart';
import 'package:rafiq/screens/class8/unit1/tim/tim_saleh_workbook.dart';
import 'package:rafiq/screens/class8/unit1/tim/vocabulary_grammar_page.dart';

// ✅ الاستيراد الجديد لصفحة اختبار Tim
import 'package:rafiq/screens/class8/unit1/tim/tim_quiz_page.dart';

class UnitOneMenu extends StatefulWidget {
  final String lessonName;

  const UnitOneMenu({super.key, required this.lessonName});

  @override
  State<UnitOneMenu> createState() => _UnitOneMenuState();
}

class _UnitOneMenuState extends State<UnitOneMenu> {
  final FlutterTts flutterTts = FlutterTts();

  Future<void> _speak(String text) async {
    await flutterTts.setLanguage("en-US");
    await flutterTts.setSpeechRate(0.5);
    await flutterTts.speak(text);
  }

  // 🛠️ دالة التوجيه الذكي - تم تحديث روابط Tim بالكامل (درس، مفردات، واجب، اختبار)
  void _handleNavigation(BuildContext context, String buttonTitle, Color color) {
    String currentLesson = widget.lessonName.toLowerCase().trim();
    Widget? destination;

    if (buttonTitle == "The Lesson") {
      if (currentLesson.contains("bill")) {
        destination = const BillLessonPage();
      } else if (currentLesson.contains("tim") || currentLesson.contains("saleh")) {
        destination = TimSalehLessonPage(themeColor: color);
      } else {
        destination = LessonSongsScreen(lessonTitle: widget.lessonName, themeColor: color);
      }
    } 
    else if (buttonTitle == "Vocabulary") {
      if (currentLesson.contains("bill")) {
        destination = const BillVocabularyPage();
      } else if (currentLesson.contains("tim") || currentLesson.contains("saleh")) {
        destination = VocabularyGrammarPage(themeColor: color);
      } else {
        destination = VocabularyHomeworkPage(themeColor: color); 
      }
    }
    else if (buttonTitle == "Homework") {
      if (currentLesson.contains("bill")) {
        destination = BillHomeworkPage(themeColor: color);
      } else if (currentLesson.contains("tim") || currentLesson.contains("saleh")) {
        destination = TimSalehWorkbookPage(themeColor: color);
      } else {
        destination = HomeworkPage(themeColor: color);
      }
    }
    else if (buttonTitle == "Quiz") {
      if (currentLesson.contains("bill")) {
        destination = BillQuizPage(themeColor: color);
      } else if (currentLesson.contains("tim") || currentLesson.contains("saleh")) {
        // ✅ الربط بصفحة اختبار Tim الجديدة
        destination = TimQuizPage(themeColor: color);
      } else {
        destination = VerbMasterQuizPage(themeColor: color);
      }
    }

    if (destination != null) {
      Navigator.push(context, MaterialPageRoute(builder: (context) => destination!));
    }
  }

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> menuOptions = [
      {
        "title": "The Lesson",
        "subtitle": "Explanation with audio and visuals",
        "icon": Icons.auto_stories_rounded,
        "color": const Color(0xFF6366F1),
        "bgIcon": Icons.menu_book_rounded
      },
      {
        "title": "Vocabulary",
        "subtitle": "Word bank and translation",
        "icon": Icons.style_rounded,
        "color": const Color(0xFFF59E0B),
        "bgIcon": Icons.translate_rounded
      },
      {
        "title": "Homework",
        "subtitle": "Practice and activities",
        "icon": Icons.task_alt_rounded,
        "color": const Color(0xFF8B5CF6),
        "bgIcon": Icons.history_edu_rounded
      },
      {
        "title": "Quiz",
        "subtitle": "Knowledge challenge",
        "icon": Icons.workspace_premium_rounded,
        "color": const Color(0xFF10B981),
        "bgIcon": Icons.quiz_rounded
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF4F7F6),
      appBar: AppBar(
        title: Text(widget.lessonName, 
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.white)),
        backgroundColor: const Color(0xFF1E293B),
        centerTitle: true,
        toolbarHeight: 80,
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(bottom: Radius.circular(35))),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 25),
        itemCount: menuOptions.length,
        itemBuilder: (context, index) {
          final option = menuOptions[index];
          return _buildProfessionalCard(context, option);
        },
      ),
    );
  }

  Widget _buildProfessionalCard(BuildContext context, Map<String, dynamic> option) {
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
                )
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(28),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () {
                    _speak(option['title']);
                    _handleNavigation(context, option['title'], option['color']);
                  },
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(85, 20, 15, 20),
                    child: Stack(
                      children: [
                        Positioned(
                          right: -10, bottom: -10,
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
                                    child: const Text("UNIT 1 TASK", 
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
  }
}