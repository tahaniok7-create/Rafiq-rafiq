import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart'; 

// Screen Imports
import 'alpabet/alphabet_lesson_screen.dart';
import 'alpabet/alphabet_homework_screen.dart';
import 'alpabet/alphabet_quiz_screen.dart';
import 'number/numbers_lesson_screen.dart';
import 'number/numbers_homework_screen.dart';
import 'number/numbers_quiz_screen.dart';
import 'alpabet/vocabulary_screen.dart';
import 'alpabet/alphabet_video.dart'; 
import 'number/number_video.dart'; // 1. إضافة استيراد صفحة فيديوهات الأرقام

// تأكد من صحة هذا المسار في مشروعك
import 'package:rafiq/screens/class7/unit3/letters/lesson1_letters.dart';

class LessonDetailsScreen extends StatefulWidget {
  final String lessonTitle;
  final Color themeColor;
  final int unitNumber; 

  const LessonDetailsScreen({
    super.key,
    required this.lessonTitle,
    required this.themeColor,
    required this.unitNumber, 
  });

  @override
  State<LessonDetailsScreen> createState() => _LessonDetailsScreenState();
}

class _LessonDetailsScreenState extends State<LessonDetailsScreen> {
  final FlutterTts flutterTts = FlutterTts();

  Future<void> _speak(String text) async {
    await flutterTts.setLanguage("en-US");
    await flutterTts.setPitch(1.2); 
    await flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    // التحقق مما إذا كان الدرس يخص الأرقام
    final bool isNumbers = widget.lessonTitle.toLowerCase().contains("number") || 
                           widget.lessonTitle.contains("الأرقام");
    
    List<Map<String, dynamic>> menuOptions = [];

    // إعداد الخيارات بناءً على رقم الوحدة
    if (widget.unitNumber == 1) {
      menuOptions = [
        {
          "title": "Listen & Learn",
          "subtitle": "Hear the correct pronunciation",
          "icon": Icons.record_voice_over,
          "emoji": "🔊",
          "color": Colors.blue,
          "screen": isNumbers ? const NumbersLessonScreen() : const AlphabetLessonScreen(),
        },
        {
          "title": "Watch & Learn",
          "subtitle": "Fun educational videos",
          "icon": Icons.play_circle_fill_rounded,
          "emoji": "🎬",
          "color": Colors.redAccent,
          // 2. الربط الذكي: إذا كان رقم يفتح NumberVideoScreen وإذا كان حرف يفتح AlphabetVideoScreen
          "screen": isNumbers ? const NumberVideoScreen() : const AlphabetVideoScreen(),
        },
        {
          "title": "My Vocabulary",
          "subtitle": "Learn new words and meanings",
          "icon": Icons.menu_book,
          "emoji": "📚",
          "color": Colors.purple,
          "screen": VocabularyScreen(
            category: isNumbers ? "Numbers" : "Alphabet",
            themeColor: Colors.purple,
          ), 
        },
        {
          "title": "Writing Time",
          "subtitle": "Practice your writing skills",
          "icon": Icons.edit_note,
          "emoji": "📝",
          "color": Colors.orange,
          "screen": isNumbers ? const NumbersHomeworkScreen() : const AlphabetHomeworkScreen(),
        },
        {
          "title": "Smart Quiz",
          "subtitle": "Test your knowledge",
          "icon": Icons.stars,
          "emoji": "🏆",
          "color": Colors.green,
          "screen": isNumbers ? const NumbersQuizScreen() : const AlphabetQuizScreen(),
        },
      ];
    } 
    else if (widget.unitNumber == 3) {
      menuOptions = [
        {
          "title": "Letters & Sounds", 
          "subtitle": "Phonics and Sound groups",
          "icon": Icons.campaign_rounded,
          "emoji": "📢",
          "color": Colors.indigo,
          "screen": const Lesson1Letters(), 
        },
        {
          "title": "Video Lesson",
          "subtitle": "Watch and repeat sounds",
          "icon": Icons.ondemand_video_rounded,
          "emoji": "🎥",
          "color": Colors.pink,
          // أيضاً هنا نستخدم الربط الذكي للوحدة الثالثة
          "screen": isNumbers ? const NumberVideoScreen() : const AlphabetVideoScreen(), 
        },
        {
          "title": "Unit 3 Vocabulary",
          "subtitle": "Key words for this unit",
          "icon": Icons.auto_stories_rounded,
          "emoji": "📖",
          "color": Colors.teal,
          "screen": const VocabularyScreen(
            category: "Unit 3",
            themeColor: Colors.teal,
          ), 
        },
        {
          "title": "Interactive Quiz",
          "subtitle": "Challenge yourself",
          "icon": Icons.extension_rounded,
          "emoji": "🧩",
          "color": Colors.amber[800],
          "screen": null, 
        },
      ];
    }
    else {
      menuOptions = [
        {
          "title": "General Lesson",
          "subtitle": "Coming soon for Unit ${widget.unitNumber}",
          "icon": Icons.hourglass_empty,
          "emoji": "⏳",
          "color": Colors.grey,
          "screen": null,
        },
      ];
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF0F4F8),
      appBar: AppBar(
        title: Text(widget.lessonTitle, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: widget.themeColor,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: widget.themeColor,
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
            child: Row(
              children: [
                const Icon(Icons.auto_awesome, color: Colors.white, size: 35),
                const SizedBox(width: 15),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Unit ${widget.unitNumber} Explorer",
                        style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      const Text(
                        "Select an activity to start",
                        style: TextStyle(color: Colors.white70, fontSize: 14),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: menuOptions.length,
              itemBuilder: (context, index) {
                final item = menuOptions[index];
                return _buildMenuCard(
                  context: context,
                  title: item['title'],
                  subtitle: item['subtitle'],
                  icon: item['icon'],
                  emoji: item['emoji'],
                  color: item['color'],
                  onTap: () async {
                    await _speak(item['title']);
                    
                    if (item['screen'] != null) {
                      if (!context.mounted) return;
                      Future.delayed(const Duration(milliseconds: 350), () {
                        Navigator.push(
                          // ignore: use_build_context_synchronously
                          context,
                          MaterialPageRoute(builder: (context) => item['screen']),
                        );
                      });
                    } else {
                      if (!context.mounted) return;
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("Stay tuned! ${item['title']} is coming soon.")),
                      );
                    }
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuCard({
    required BuildContext context,
    required String title, 
    required String subtitle, 
    required IconData icon, 
    required String emoji,
    required Color color, 
    required VoidCallback onTap
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            // ignore: deprecated_member_use
            color: color.withOpacity(0.08), 
            blurRadius: 12, 
            offset: const Offset(0, 5)
          )
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        leading: Stack(
          alignment: Alignment.bottomRight,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              // ignore: deprecated_member_use
              decoration: BoxDecoration(color: color.withOpacity(0.1), shape: BoxShape.circle),
              child: Icon(icon, color: color, size: 28),
            ),
            Positioned(
              right: -2,
              bottom: -2,
              child: Text(emoji, style: const TextStyle(fontSize: 16))
            ), 
          ],
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
        subtitle: Text(subtitle, style: const TextStyle(fontSize: 12, color: Colors.grey)),
        trailing: const Icon(Icons.chevron_right, color: Colors.grey),
        onTap: onTap,
      ),
    );
  }
}