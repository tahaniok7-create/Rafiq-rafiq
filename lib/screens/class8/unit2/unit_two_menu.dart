import 'package:flutter/material.dart';

// الاستيرادات السابقة للدرس الأول
import 'package:rafiq/screens/class8/unit2/transport/homework1_lesson1.dart';
import 'package:rafiq/screens/class8/unit2/transport/vocabulary1_lesson1.dart';
import 'package:rafiq/screens/class8/unit2/transport/quiz1_lesson1.dart';
import 'package:rafiq/screens/class8/unit2/transport/lesson1_screen.dart';

// الاستيرادات السابقة للدرس الثاني
import 'package:rafiq/screens/class8/unit2/cometoschool2/school2_lesson2.dart';
import 'package:rafiq/screens/class8/unit2/cometoschool2/homework2_lesson2.dart';
import 'package:rafiq/screens/class8/unit2/cometoschool2/vocabulary2_lesson2.dart';
import 'package:rafiq/screens/class8/unit2/cometoschool2/quiz2_school_lesson2.dart';

// ✅ الاستيراد الجديد لصفحة الدرس الثالث (Take Care)
import 'package:rafiq/screens/class8/unit2/takecare_lesson3/take_lesson3.dart';


class UnitTwoMenu extends StatelessWidget {
  final String lessonName;
  final int lessonIndex;

  const UnitTwoMenu({
    super.key,
    required this.lessonName,
    required this.lessonIndex,
  });

  // دالة لتحديد الصفحة الهدف بناءً على نوع العنصر ورقم الدرس
  Widget _getDestinationPage(String type) {
    // صفحة افتراضية للدروس التي لم تبرمج بعد
    Widget placeholder = Scaffold(
      appBar: AppBar(backgroundColor: const Color(0xFF1E293B)),
      body: const Center(child: Text("قريباً.. هذا الجزء قيد التحضير")),
    );

    switch (lessonIndex) {
      case 0: // الدرس الأول: How does he come to school?
        if (type == "video") return const Unit2Lesson1Screen();
        if (type == "homework") return const Unit2HomeworkLesson1();
        if (type == "vocab") return const Unit2VocabularyLesson1();
        if (type == "quiz") return const Unit2QuizLesson1();
        break;

      case 1: // الدرس الثاني: How did they come to school yesterday?
        if (type == "video") return const SchoolPageLesson2();
        if (type == "homework") return const Homework2SchoolPage(); 
        if (type == "vocab") return const Vocabulary2SchoolPage(); 
        if (type == "quiz") return const Quiz2SchoolPage(); 
        break;

      case 2: // ✅ الدرس الثالث: Take Care!
        // ربط زر الدرس (الفيديو) بالصفحة الجديدة
        if (type == "video") return const TakeCareLessonScreen();
        // يمكنك إضافة الروابط الأخرى للدرس الثالث هنا مستقبلاً
        break;
    }
    return placeholder;
  }

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> menuItems = [
      {"title": "Video Lesson", "subtitle": "Watch and understand", "icon": Icons.play_lesson_rounded, "color": const Color(0xFF6366F1), "id": "video"},
      {"title": "Homework", "subtitle": "Practice exercises", "icon": Icons.task_alt_rounded, "color": const Color(0xFF10B981), "id": "homework"},
      {"title": "Vocabulary", "subtitle": "New words & meanings", "icon": Icons.menu_book_rounded, "color": const Color(0xFFF59E0B), "id": "vocab"},
      {"title": "Quiz", "subtitle": "Test your knowledge", "icon": Icons.bolt_rounded, "color": const Color(0xFFEF4444), "id": "quiz"},
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        toolbarHeight: 90,
        backgroundColor: const Color(0xFF1E293B),
        elevation: 0,
        centerTitle: true,
        title: Text(lessonName, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(bottom: Radius.circular(30))),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Learning Path", style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900, color: Color(0xFF0F172A))),
            const SizedBox(height: 30),
            ...menuItems.map((item) => _buildCard(context, item)).toList(),
          ],
        ),
      ),
    );
  }

  Widget _buildCard(BuildContext context, Map<String, dynamic> item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [BoxShadow(color: item['color'].withOpacity(0.08), blurRadius: 15, offset: const Offset(0, 6))],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(20),
        leading: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(color: item['color'].withOpacity(0.1), borderRadius: BorderRadius.circular(15)),
          child: Icon(item['icon'], color: item['color'], size: 28),
        ),
        title: Text(item['title'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
        subtitle: Text(item['subtitle'], style: const TextStyle(fontSize: 12, color: Colors.grey)),
        trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 14),
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => _getDestinationPage(item['id']))),
      ),
    );
  }
}