import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

// --- استيرادات الوحدة الأولى ---
import 'package:rafiq/screens/class8/unit1/bill/bill_homework_page.dart'; 
import 'package:rafiq/screens/class8/unit1/bill/bill_lesson_page.dart';
import 'package:rafiq/screens/class8/unit1/bill/bill_vocabulary_page.dart'; 
import 'package:rafiq/screens/class8/unit1/bill/bill_quiz_page.dart';
import 'package:rafiq/screens/class8/unit1/tim/tim_saleh_lesson_page.dart'; 
import 'package:rafiq/screens/class8/unit1/tim/tim_saleh_workbook.dart'; 
import 'package:rafiq/screens/class8/unit1/tim/vocabulary_grammar_page.dart';
import 'package:rafiq/screens/class8/unit1/tim/tim_quiz_page.dart'; 
import 'package:rafiq/screens/class8/unit1/song/homework_page.dart'; 
import 'package:rafiq/screens/class8/unit1/song/lesson_songs_screen.dart';
import 'package:rafiq/screens/class8/unit1/song/vocabulary_homework_page.dart'; 
import 'package:rafiq/screens/class8/unit1/song/verb_master_quiz_page.dart'; 

class LessonMenuScreen extends StatefulWidget {
  final String lessonTitle;
  final Color themeColor;
  final int unitNumber;

  const LessonMenuScreen({
    super.key, 
    required this.lessonTitle, 
    required this.themeColor, 
    required this.unitNumber 
  });

  @override
  State<LessonMenuScreen> createState() => _LessonMenuScreenState();
}

class _LessonMenuScreenState extends State<LessonMenuScreen> {
  final FlutterTts flutterTts = FlutterTts();

  Future<void> _speak(String text) async {
    await flutterTts.stop();
    await flutterTts.setLanguage("en-US");
    await flutterTts.setSpeechRate(0.5); 
    await flutterTts.speak(text);
  }

  void _handleNavigation(BuildContext context, String target) {
    Widget? page;
    String titleLower = widget.lessonTitle.toLowerCase();
    
    switch (target) {
      case "The Lesson":
        if (titleLower.contains("bill")) {
          page = BillLessonPage(themeColor: widget.themeColor);
        } else if (titleLower.contains("tim") || titleLower.contains("saleh")) {
          page = TimSalehLessonPage(themeColor: widget.themeColor);
        } else {
          page = LessonSongsScreen(lessonTitle: widget.lessonTitle, themeColor: widget.themeColor);
        }
        break;
      
      case "Homework":
        if (titleLower.contains("bill")) {
          page = BillHomeworkPage(themeColor: widget.themeColor);
        } else if (titleLower.contains("tim") || titleLower.contains("saleh")) {
          page = TimSalehWorkbookPage(themeColor: widget.themeColor);
        } else {
          page = HomeworkPage(themeColor: widget.themeColor);
        }
        break;

      case "Vocabulary":
        if (titleLower.contains("bill")) {
          page = const BillVocabularyPage();
        } else if (titleLower.contains("tim") || titleLower.contains("saleh")) {
          page = VocabularyGrammarPage(themeColor: widget.themeColor);
        } else {
          page = VocabularyHomeworkPage(themeColor: widget.themeColor);
        }
        break;

      case "Quiz":
        if (titleLower.contains("bill")) {
          page = BillQuizPage(themeColor: widget.themeColor);
        } else if (titleLower.contains("tim") || titleLower.contains("saleh")) {
          page = TimQuizPage(themeColor: widget.themeColor);
        } else {
          page = VerbMasterQuizPage(themeColor: widget.themeColor);
        }
        break;
    }

    if (page != null) {
      Navigator.push(context, MaterialPageRoute(builder: (context) => page!));
    }
  }

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> menuItems = [
      {"title": "The Lesson", "subtitle": "Explore the main content", "icon": Icons.menu_book_rounded, "color": widget.themeColor},
      {"title": "Homework", "subtitle": "Practice and solve tasks", "icon": Icons.edit_note_rounded, "color": Colors.purpleAccent},
      {"title": "Vocabulary", "subtitle": "Learn new words & grammar", "icon": Icons.style_rounded, "color": Colors.orangeAccent},
      {"title": "Quiz", "subtitle": "Test your knowledge", "icon": Icons.stars_rounded, "color": Colors.greenAccent[700]},
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Color(0xFF102A43)),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          widget.lessonTitle,
          style: const TextStyle(color: Color(0xFF102A43), fontWeight: FontWeight.w900, fontSize: 20),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        itemCount: menuItems.length,
        itemBuilder: (context, index) {
          final item = menuItems[index];
          return _buildEnhancedMenuCard(context, item);
        },
      ),
    );
  }

  Widget _buildEnhancedMenuCard(BuildContext context, Map<String, dynamic> item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: item['color'].withOpacity(0.12),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(25),
          onTap: () async {
            await _speak(item['title']);
            if (!mounted) return;
            // ignore: use_build_context_synchronously
            _handleNavigation(context, item['title']);
          },
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: item['color'].withOpacity(0.1),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Icon(item['icon'], color: item['color'], size: 32),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(item['title'], style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold, color: Color(0xFF243B53))),
                      const SizedBox(height: 4),
                      Text(item['subtitle'], style: TextStyle(fontSize: 14, color: Colors.blueGrey[400], fontWeight: FontWeight.w500)),
                    ],
                  ),
                ),
                Icon(Icons.arrow_forward_ios_rounded, size: 18, color: Colors.blueGrey[200]),
              ],
            ),
          ),
        ),
      ),
    );
  }
}