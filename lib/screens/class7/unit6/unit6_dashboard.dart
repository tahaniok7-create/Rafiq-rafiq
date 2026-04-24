import 'package:flutter/material.dart';
import 'unit6_menu.dart'; // تأكد من مطابقة اسم الملف لديك

class Unit6Dashboard extends StatelessWidget {
  const Unit6Dashboard({super.key});

  final List<Map<String, dynamic>> _lessons = const [
    {"title": "Lesson 1: At Home", "icon": Icons.home_rounded, "color": Color(0xFF8E2DE2)},
    {"title": "Lesson 2: Where's Ali?", "icon": Icons.person_search_rounded, "color": Color(0xFF4A00E0)},
    {"title": "Lesson 3: where's Hassan?", "icon": Icons.help_center_rounded, "color": Color(0xFF6C5CE7)},
    {"title": "Lesson 4: Clothes", "icon": Icons.checkroom_rounded, "color": Color(0xFF00B894)},
    {"title": "Lesson 5: I like... I don't like...", "icon": Icons.thumbs_up_down_rounded, "color": Color(0xFFFDCB6E)},
    {"title": "Lesson 6: My Favourite", "icon": Icons.favorite_rounded, "color": Color(0xFFFF7675)},
    {"title": "Lesson 7: Fatma and Salwa", "icon": Icons.people_alt_rounded, "color": Color(0xFF0984E3)},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          // رأس الصفحة الاحترافي (Header)
          SliverAppBar(
            expandedHeight: 180.0,
            pinned: true,
            stretch: true,
            backgroundColor: const Color(0xFF4A00E0),
            flexibleSpace: FlexibleSpaceBar(
              centerTitle: false,
              titlePadding: const EdgeInsets.only(left: 20, bottom: 16),
              title: const Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Unit 6", style: TextStyle(fontSize: 12, color: Colors.white70)),
                  Text("My World", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22, color: Colors.white)),
                ],
              ),
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Color(0xFF8E2DE2), Color(0xFF4A00E0)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                  ),
                  // دوائر ديكورية في الخلفية
                  Positioned(top: -20, right: -20, child: _buildDecorCircle(150, Colors.white10)),
                  Positioned(bottom: 20, right: 40, child: _buildDecorCircle(80, Colors.white12)),
                ],
              ),
            ),
          ),

          // قائمة الدروس بتصميم كروت احترافي
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 25, 20, 20),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) => _buildModernLessonCard(context, _lessons[index], index),
                childCount: _lessons.length,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildModernLessonCard(BuildContext context, Map<String, dynamic> lesson, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: lesson['color'].withOpacity(0.12),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(24),
          onTap: () {
            Navigator.push(context, MaterialPageRoute(
              builder: (context) => Unit6MenuScreen(lessonTitle: lesson['title']),
            ));
          },
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                // رقم الدرس مع الأيقونة
                Container(
                  width: 65,
                  height: 65,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [lesson['color'].withOpacity(0.7), lesson['color']],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Icon(lesson['icon'], color: Colors.white, size: 30),
                ),
                const SizedBox(width: 20),
                
                // نصوص الدرس
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Step ${index + 1}",
                        style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: lesson['color']),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        lesson['title'],
                        style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: Color(0xFF2D3436)),
                      ),
                    ],
                  ),
                ),
                
                // سهم الانتقال بنمط دائري بسيط
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade50,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.arrow_forward_ios_rounded, size: 14, color: Colors.grey),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDecorCircle(double size, Color color) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(shape: BoxShape.circle, color: color),
    );
  }
}