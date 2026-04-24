import 'package:flutter/material.dart';
import 'unit5_menu.dart'; // تأكد من صحة مسار الاستيراد

class Unit5Dashboard extends StatelessWidget {
  const Unit5Dashboard({super.key});

  // ✅ قائمة الدروس الستة المحدثة للوحدة الخامسة
  final List<Map<String, dynamic>> unit5Lessons = const [
    {
      "id": "5.1",
      "title": "this is the way",
      "subtitle": "Daily routines",
      "icon": Icons.directions_walk,
      "color": Colors.blue
    },
    {
      "id": "5.2",
      "title": "ali's day",
      "subtitle": "Morning activities",
      "icon": Icons.wb_sunny_rounded,
      "color": Colors.orange
    },
    {
      "id": "5.3",
      "title": "what's the time ? ",
      "subtitle": "Learning Saturday to Friday",
      "icon": Icons.calendar_month,
      "color": Colors.green
    },
    {
      "id": "5.4",
      "title": "ali and tom",
      "subtitle": "Asking about habits",
      "icon": Icons.question_answer,
      "color": Colors.purple
    },
    {
      "id": "5.5",
      "title": "after school",
      "subtitle": "Practice your reading",
      "icon": Icons.menu_book_rounded,
      "color": Colors.redAccent
    },
    {
      "id": "5.6",
      "title": "me",
      "subtitle": "Unit summary",
      "icon": Icons.star_rounded,
      "color": Colors.indigo
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: const Text("Unit 5: My Daily Life"),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: unit5Lessons.length,
        itemBuilder: (context, index) {
          final lesson = unit5Lessons[index];
          return _buildLessonCard(context, lesson);
        },
      ),
    );
  }

  Widget _buildLessonCard(BuildContext context, Map<String, dynamic> lesson) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: (lesson['color'] as Color).withOpacity(0.1),
            borderRadius: BorderRadius.circular(15),
          ),
          child: Icon(lesson['icon'], color: lesson['color']),
        ),
        title: Text(
          lesson['title'],
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        subtitle: Text(lesson['subtitle']),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
        onTap: () {
          // ✅ الانتقال للمنيو الموحد مع تمرير العنوان واللون
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => Unit5MenuScreen(
                lessonTitle: lesson['title'],
                themeColor: lesson['color'],
              ),
            ),
          );
        },
      ),
    );
  }
}