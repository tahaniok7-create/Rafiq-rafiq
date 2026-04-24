import 'package:flutter/material.dart';
import 'unit4_menu_screen.dart'; // سننشئه في الخطوة التالية

class Unit4Dashboard extends StatelessWidget {
  const Unit4Dashboard({super.key});

  final List<Map<String, dynamic>> _lessons = const [
    {"name": "I like ... I don't like ...", "emoji": "👍", "color": Color(0xFFFFA726)},
    {"name": "I like apples", "emoji": "🍎", "color": Color(0xFFEF5350)},
    {"name": "Do you want a date?", "emoji": "🌴", "color": Color(0xFF8D6E63)},
    {"name": "Things to drink and eat", "emoji": "🥤", "color": Color(0xFF42A5F5)},
    {"name": "Does Bob want some meat?", "emoji": "🥩", "color": Color(0xFFFF7043)},
    {"name": "Can I have water, please?", "emoji": "🥛", "color": Color(0xFF26C6DA)},
    {"name": "Anne at the shop", "emoji": "🛒", "color": Color(0xFF7E57C2)},
  ];

  @override
  Widget build(BuildContext context) {
    const Color primaryColor = Color(0xFFFFA726); // لون الوحدة الرابعة الأساسي (البرتقالي)

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FB),
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          // AppBar عصري يتمدد عند السحب
          SliverAppBar(
            expandedHeight: 180.0,
            floating: false,
            pinned: true,
            elevation: 0,
            backgroundColor: primaryColor,
            flexibleSpace: FlexibleSpaceBar(
              centerTitle: true,
              title: const Text("Unit 4: Food World",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.white)),
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [primaryColor, Color(0xFFFFB74D)],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                  ),
                  // شكل جمالي في الخلفية
                  Positioned(
                    top: -20,
                    right: -20,
                    child: CircleAvatar(radius: 80, backgroundColor: Colors.white.withOpacity(0.1)),
                  ),
                ],
              ),
            ),
          ),

          // قائمة الدروس
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 25),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final lesson = _lessons[index];
                  final Color lessonColor = lesson['color'];

                  return _buildLessonCard(context, lesson, index, lessonColor);
                },
                childCount: _lessons.length,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLessonCard(BuildContext context, Map<String, dynamic> lesson, int index, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => Unit4MenuScreen(
                lessonTitle: lesson['name'],
                themeColor: color,
              ),
            ),
          );
        },
        child: Container(
          height: 100,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(22),
            boxShadow: [
              BoxShadow(
                color: color.withOpacity(0.15),
                blurRadius: 10,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Row(
            children: [
              // الجزء الأيسر الملون (الباركود الملون)
              Container(
                width: 12,
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(22),
                    bottomLeft: Radius.circular(22),
                  ),
                ),
              ),
              const SizedBox(width: 15),
              // أيقونة الدرس
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Center(child: Text(lesson['emoji'], style: const TextStyle(fontSize: 28))),
              ),
              const SizedBox(width: 15),
              // نصوص الدرس
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "LESSON ${index + 1}",
                      style: TextStyle(color: color, fontWeight: FontWeight.w900, fontSize: 11, letterSpacing: 1.5),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      lesson['name'],
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF37474F)),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              // أيقونة السهم
              Padding(
                padding: const EdgeInsets.only(right: 15),
                child: Icon(Icons.arrow_forward_ios_rounded, color: Colors.grey.shade300, size: 18),
              ),
            ],
          ),
        ),
      ),
    );
  }
}