import 'package:flutter/material.dart';
import 'unit3_menu_screen.dart';

class Unit3Dashboard extends StatelessWidget {
  const Unit3Dashboard({super.key});

  final List<Map<String, dynamic>> _lessons = const [
    {"title": "Letters and sounds", "emoji": "🔊", "color": Color(0xFF66BB6A)},
    {"title": "What's his name", "emoji": "🆔", "color": Color(0xFF42A5F5)},
    {"title": "Where are you from", "emoji": "🌍", "color": Color(0xFFFFA726)},
    {"title": "Fatma's family", "emoji": "👨‍👩‍👧🏠", "color": Color(0xFFEC407A)},
    {"title": "I can swim", "emoji": "🏊", "color": Color(0xFF26A69A)},
    {"title": "What is it?", "emoji": "📦", "color": Color(0xFF26C6DA)},
    {"title": "Who has got Fatma's camera?", "emoji": "📸", "color": Color(0xFFAB47BC)},
    
  ];
  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // خلفية بتدرج لوني خفيف جداً لتعطي عمقاً للتصميم
      backgroundColor: const Color(0xFFF0F4F8),
      appBar: AppBar(
        title: const Text("Unit 3: My World", 
          style: TextStyle(fontWeight: FontWeight.w900, fontSize: 22, letterSpacing: 1.2)),
        backgroundColor: const Color(0xFF66BB6A),
        foregroundColor: Colors.white,
        centerTitle: true,
        elevation: 0,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(25)),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 25),
        itemCount: _lessons.length,
        physics: const BouncingScrollPhysics(), // حركة مطاطية مريحة عند السحب
        itemBuilder: (context, index) {
          final lesson = _lessons[index];
          final Color lessonColor = lesson['color'];

          return Container(
            margin: const EdgeInsets.only(bottom: 20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(25),
              boxShadow: [
                BoxShadow(
                  color: lessonColor.withOpacity(0.2),
                  blurRadius: 15,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(25),
              child: Material(
                color: Colors.white,
                child: InkWell(
                  highlightColor: lessonColor.withOpacity(0.1),
                  splashColor: lessonColor.withOpacity(0.2),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Unit3MenuScreen(
                          lessonTitle: lesson['title'],
                          themeColor: lessonColor,
                        ),
                      ),
                    );
                  },
                  child: Stack(
                    children: [
                      // لمسة إبداعية: شكل دائري شفاف في الخلفية يعطي مظهراً مودرن
                      Positioned(
                        right: -20,
                        top: -20,
                        child: CircleAvatar(
                          radius: 50,
                          backgroundColor: lessonColor.withOpacity(0.05),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 15),
                        child: Row(
                          children: [
                            // أيقونة الدرس داخل مربع منحني أنيق
                            Container(
                              width: 60,
                              height: 60,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [lessonColor.withOpacity(0.1), lessonColor.withOpacity(0.2)],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                ),
                                borderRadius: BorderRadius.circular(18),
                              ),
                              child: Center(
                                child: Text(lesson['emoji'], style: const TextStyle(fontSize: 30)),
                              ),
                            ),
                            const SizedBox(width: 20),
                            // عنوان الدرس
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Lesson ${index + 1}",
                                    style: TextStyle(
                                      color: lessonColor,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 12,
                                      letterSpacing: 1,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    lesson['title'],
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w800,
                                      fontSize: 17,
                                      color: Color(0xFF2D3142),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            // سهم الانتقال بشكل عصري
                            Icon(Icons.arrow_forward_ios_rounded, color: Colors.grey.shade300, size: 18),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}