import 'package:flutter/material.dart';
// ✅ استيراد صفحات الدروس
import 'package:rafiq/screens/class7/unit3/letters/lesson1_letters.dart';
import 'package:rafiq/screens/class7/unit3/what_is_it/lesson2_what.dart';
import 'package:rafiq/screens/class7/unit3/where/lesson3_where.dart';
import 'package:rafiq/screens/class7/unit3/family/lesson4_family.dart';
import 'package:rafiq/screens/class7/unit3/swim/lesson5_swim.dart';
import 'package:rafiq/screens/class7/unit3/what/lesson6_what.dart'; 
import 'package:rafiq/screens/class7/unit3/fatmacamera/lesson7_fatma_combined.dart';

// ✅ استيراد صفحات الواجبات
import 'package:rafiq/screens/class7/unit3/letters/homework1_letters.dart';
import 'package:rafiq/screens/class7/unit3/what_is_it/homework2_what.dart'; 
import 'package:rafiq/screens/class7/unit3/where/homework3_where.dart';
import 'package:rafiq/screens/class7/unit3/family/homework4_family.dart';
import 'package:rafiq/screens/class7/unit3/swim/homework5_swim.dart';
import 'package:rafiq/screens/class7/unit3/what/homework6_what.dart'; 
import 'package:rafiq/screens/class7/unit3/fatmacamera/homework7_fatma.dart';

// ✅ استيراد صفحات المفردات
import 'package:rafiq/screens/class7/unit3/letters/vocablary1_letters.dart'; 
import 'package:rafiq/screens/class7/unit3/what_is_it/vocablary2_what.dart';
import 'package:rafiq/screens/class7/unit3/where/vocablary3_where.dart';
import 'package:rafiq/screens/class7/unit3/family/vocablary4_family.dart'; 
import 'package:rafiq/screens/class7/unit3/swim/vocablary5_swim.dart';
import 'package:rafiq/screens/class7/unit3/what/vocablary6_what.dart';
import 'package:rafiq/screens/class7/unit3/fatmacamera/vocablary7_fatma.dart'; 

// ✅ استيراد صفحات الاختبار
import 'package:rafiq/screens/class7/unit3/letters/quiz1_letters.dart';
import 'package:rafiq/screens/class7/unit3/what_is_it/quiz2_what.dart'; 
import 'package:rafiq/screens/class7/unit3/where/quiz3_where.dart';
import 'package:rafiq/screens/class7/unit3/family/quiz4_family.dart'; 
import 'package:rafiq/screens/class7/unit3/swim/quiz5_swim.dart'; 
import 'package:rafiq/screens/class7/unit3/what/quiz6_what.dart'; // 👈 إضافة استيراد اختبار الدرس السادس
import 'package:rafiq/screens/class7/unit3/fatmacamera/quiz_fatma.dart';

class Unit3MenuScreen extends StatelessWidget {
  final String lessonTitle;
  final Color themeColor;

  const Unit3MenuScreen({
    super.key, 
    required this.lessonTitle, 
    required this.themeColor
  });

  void _handleNavigation(BuildContext context, String type) {
    final String title = lessonTitle.toLowerCase().trim();
    
    bool isLettersLesson = title.contains("1") || (title.contains("letter") && !title.contains("6"));
    bool isWhatNameLesson = title.contains("2") || (title.contains("what") && (title.contains("name") || title.contains("is it") && !title.contains("6")));
    bool isWhereLesson = title.contains("3") || title.contains("where");
    bool isFamilyLesson = title.contains("4") || title.contains("family");
    bool isSwimLesson = title.contains("5") || title.contains("swim") || title.contains("can i");
    bool isWhatRiddleLesson = title.contains("6") || title.contains("riddle") || (title.contains("what") && title.contains("it") && !title.contains("2"));
    bool isFatmaLesson = title.contains("7") || title.contains("fatma") || title.contains("camera");

    // 1️⃣ Learn
    if (type == "learn") {
      if (isWhatRiddleLesson) {
        Navigator.push(context, MaterialPageRoute(builder: (context) => const Lesson6What()));
      } else if (isWhatNameLesson) {
        Navigator.push(context, MaterialPageRoute(builder: (context) => const Lesson2What()));
      } else if (isLettersLesson) {
        Navigator.push(context, MaterialPageRoute(builder: (context) => const Lesson1Letters()));
      } else if (isWhereLesson) {
        Navigator.push(context, MaterialPageRoute(builder: (context) => const Lesson3Where()));
      } else if (isFamilyLesson) {
        Navigator.push(context, MaterialPageRoute(builder: (context) => const Lesson4Family()));
      } else if (isSwimLesson) {
        Navigator.push(context, MaterialPageRoute(builder: (context) => const Lesson5Swim()));
      } else if (isFatmaLesson) {
        Navigator.push(context, MaterialPageRoute(builder: (context) => const Lesson7Combined()));
      }
      return;
    }

    // 2️⃣ Quiz (✅ تم التحديث لربط اختبار الدرس السادس)
    if (type == "quiz") {
      if (isFatmaLesson) {
        Navigator.push(context, MaterialPageRoute(builder: (context) => const QuizFatma()));
      } else if (isWhatRiddleLesson) { // 👈 إضافة الربط لدرس اللغز (الدرس السادس)
        Navigator.push(context, MaterialPageRoute(builder: (context) => const Quiz6What()));
      } else if (isSwimLesson) {
        Navigator.push(context, MaterialPageRoute(builder: (context) => const Quiz5Swim()));
      } else if (isFamilyLesson) {
        Navigator.push(context, MaterialPageRoute(builder: (context) => const Quiz4Family()));
      } else if (isWhereLesson) {
        Navigator.push(context, MaterialPageRoute(builder: (context) => const Quiz3Where()));
      } else if (isWhatNameLesson) {
        Navigator.push(context, MaterialPageRoute(builder: (context) => const Quiz2What()));
      } else {
        Navigator.push(context, MaterialPageRoute(builder: (context) => const Quiz1Letters()));
      }
      return;
    }

    // 3️⃣ Vocabulary
    if (type == "vocabulary") {
      if (isFatmaLesson) {
        Navigator.push(context, MaterialPageRoute(builder: (context) => const Vocabulary7Fatma()));
      } else if (isWhatRiddleLesson) {
        Navigator.push(context, MaterialPageRoute(builder: (context) => const Vocabulary6What()));
      } else if (isSwimLesson) {
        Navigator.push(context, MaterialPageRoute(builder: (context) => const Vocablary5Swim()));
      } else if (isFamilyLesson) {
        Navigator.push(context, MaterialPageRoute(builder: (context) => const Vocablary4Family()));
      } else if (isWhereLesson) {
        Navigator.push(context, MaterialPageRoute(builder: (context) => const Vocablary3Where()));
      } else if (isWhatNameLesson) {
        Navigator.push(context, MaterialPageRoute(builder: (context) => const Vocabulary2What()));
      } else {
        Navigator.push(context, MaterialPageRoute(builder: (context) => const Vocablary1Letters()));
      }
      return;
    }

    // 4️⃣ Homework
    if (type == "homework") {
      if (isFatmaLesson) {
        Navigator.push(context, MaterialPageRoute(builder: (context) => const Homework7Fatma()));
      } else if (isWhatRiddleLesson) {
        Navigator.push(context, MaterialPageRoute(builder: (context) => const Homework6What()));
      } else if (isSwimLesson) {
        Navigator.push(context, MaterialPageRoute(builder: (context) => const Homework5Swim()));
      } else if (isFamilyLesson) {
        Navigator.push(context, MaterialPageRoute(builder: (context) => const Homework4Family()));
      } else if (isWhereLesson) {
        Navigator.push(context, MaterialPageRoute(builder: (context) => const Homework3Where()));
      } else if (isWhatNameLesson) {
        Navigator.push(context, MaterialPageRoute(builder: (context) => const Homework2What()));
      } else {
        Navigator.push(context, MaterialPageRoute(builder: (context) => const Homework1Letters()));
      }
      return;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),
      appBar: AppBar(
        title: Text(lessonTitle, style: const TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: themeColor,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Column(
        children: [
          _buildHeader(),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                _buildMenuCard(context, "Listen & Learn", "Interactive story & Grammar", Icons.menu_book_rounded, Colors.blue, "learn"),
                _buildMenuCard(context, "Vocabulary Lab", "Key words and meanings", Icons.translate_rounded, Colors.orange, "vocabulary"),
                _buildMenuCard(context, "Smart Homework", "Review and practice", Icons.edit_note_rounded, Colors.green, "homework"),
                _buildMenuCard(context, "Knowledge Quiz", "Test your progress", Icons.stars_rounded, Colors.redAccent, "quiz"),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(bottom: 25, top: 10),
      decoration: BoxDecoration(
        color: themeColor,
        borderRadius: const BorderRadius.only(bottomLeft: Radius.circular(30), bottomRight: Radius.circular(30)),
      ),
      child: Column(
        children: [
          const Icon(Icons.auto_awesome, color: Colors.white, size: 40),
          const SizedBox(height: 10),
          const Text("Select your activity", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
          Text("Unit 3 • $lessonTitle", style: TextStyle(color: Colors.white.withOpacity(0.8))),
        ],
      ),
    );
  }

  Widget _buildMenuCard(BuildContext context, String title, String sub, IconData icon, Color color, String type) {
    return Card(
      margin: const EdgeInsets.only(bottom: 15),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      elevation: 2,
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        leading: CircleAvatar(
          backgroundColor: color.withOpacity(0.1),
          child: Icon(icon, color: color),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(sub, style: const TextStyle(fontSize: 12)),
        trailing: const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey),
        onTap: () => _handleNavigation(context, type),
      ),
    );
  }
}