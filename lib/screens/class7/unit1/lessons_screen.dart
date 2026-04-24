import 'package:flutter/material.dart';
import 'dart:ui'; // ضروري لتأثير Blur
import 'lesson_menu_screen.dart';

class LessonsScreen extends StatelessWidget {
  final String unitTitle;
  final List<String> lessons;
  final Color themeColor;

  const LessonsScreen({
    super.key,
    required this.unitTitle,
    required this.lessons,
    required this.themeColor,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // خلفية متدرجة خفيفة تعطي عمقاً للتصميم
      backgroundColor: const Color.fromARGB(255, 246, 248, 251),
      body: Stack(
        children: [
          // شكل جمالي في الخلفية (دائرة علوية)
          Positioned(
            top: -50,
            right: -50,
            child: CircleAvatar(
              radius: 100,
              backgroundColor: themeColor..withValues(),
            ),
          ),
          
          CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              // AppBar بتصميم عصري (Sliver) ليعطي حركة انسيابية
              SliverAppBar(
                expandedHeight: 120.0,
                floating: false,
                pinned: true,
                elevation: 0,
                backgroundColor: themeColor,
                flexibleSpace: FlexibleSpaceBar(
                  centerTitle: true,
                  title: Text(
                    unitTitle,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      letterSpacing: 1.1,
                    ),
                  ),
                  background: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [themeColor, themeColor..withValues()],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                  ),
                ),
              ),

              // قائمة الدروس
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(16, 20, 16, 40),
                sliver: lessons.isEmpty
                    ? const SliverFillRemaining(
                        child: Center(child: Text("No lessons available yet")),
                      )
                    : SliverList(
                        delegate: SliverChildBuilderDelegate(
                          (context, index) {
                            return _buildCreativeLessonCard(context, index);
                          },
                          childCount: lessons.length,
                        ),
                      ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCreativeLessonCard(BuildContext context, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: const Color.fromARGB(255, 233, 231, 227)..withValues(),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(25),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
          child: Container(
            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 139, 41, 41).withValues(alpha: 0.1),
              // ignore: deprecated_member_use
              border: Border.all(color: Colors.white.withOpacity(0.5), width: 1.5),
              borderRadius: BorderRadius.circular(25),
            ),
            child: Material(
              color: const Color.fromARGB(0, 108, 42, 42),
              child: InkWell(
                onTap: () {
                  int unitNum = unitTitle.contains("1") ? 1 : 2;
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => LessonDetailsScreen(
                        lessonTitle: lessons[index],
                        themeColor: themeColor,
                        unitNumber: unitNum,
                      ),
                    ),
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    children: [
                      // تصميم رقم الدرس بشكل "نيومورفيك" بسيط
                      Container(
                        width: 55,
                        height: 55,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [themeColor.withValues(alpha: 0.1), themeColor],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(18),
                          boxShadow: [
                            BoxShadow(
                              color: themeColor.withValues(alpha: 0.1),
                              blurRadius: 8,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Center(
                          child: Text(
                            "${index + 1}",
                            style: const TextStyle(
                              color: Color.fromARGB(255, 92, 22, 22),
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 15),
                      // اسم الدرس
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Lesson ${index + 1}",
                              style: TextStyle(
                                color: themeColor,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1.2,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              lessons[index],
                              style: const TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w700,
                                color: Color.fromARGB(255, 52, 21, 6),
                              ),
                            ),
                          ],
                        ),
                      ),
                      // سهم التنقل بتصميم ناعم
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: themeColor.withValues(alpha: 0.1),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.chevron_right_rounded,
                          color: themeColor,
                          size: 24,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}