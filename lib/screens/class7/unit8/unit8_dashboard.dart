import 'package:flutter/material.dart';
import 'package:rafiq/screens/class7/unit8/unit8_menu.dart';

class Unit8Dashboard extends StatelessWidget {
  const Unit8Dashboard({super.key});

  final List<Map<String, dynamic>> lessons = const [
    {
      "id": 1,
      "title": "Present and Past",
      "icon": Icons.history_toggle_off_rounded,
      "color": Color(0xFF4F46E5),
      "subtitle": "Mastering time in sentences",
      "progress": 0.8 // مثال لمؤشر التقدم
    },
    {
      "id": 2,
      "title": "What did they do?",
      "icon": Icons.run_circle_outlined,
      "color": Color(0xFF10B981),
      "subtitle": "Exploring past actions",
      "progress": 0.5
    },
    {
      "id": 3,
      "title": "Where are you?",
      "icon": Icons.location_on_rounded,
      "color": Color(0xFFF59E0B),
      "subtitle": "Prepositions and places",
      "progress": 0.3
    },
    {
      "id": 4,
      "title": "At the Restaurant",
      "icon": Icons.restaurant_menu_rounded,
      "color": Color(0xFFEF4444),
      "subtitle": "Ordering food and drinks",
      "progress": 0.0
    },
    {
      "id": 5,
      "title": "Let's go to the Park",
      "icon": Icons.park_rounded,
      "color": Color(0xFF8B5CF6),
      "subtitle": "Nature and outdoor fun",
      "progress": 0.0
    },
    {
      "id": 6,
      "title": "My way to School",
      "icon": Icons.directions_bus_rounded,
      "color": Color(0xFFEC4899),
      "subtitle": "Transportation and routes",
      "progress": 0.0
    },
    {
      "id": 7,
      "title": "Tom, Anna and Bill",
      "icon": Icons.people_alt_rounded,
      "color": Color(0xFF06B6D4),
      "subtitle": "Character descriptions",
      "progress": 0.0
    },
    {
      "id": 8,
      "title": "Unit Review",
      "icon": Icons.auto_awesome_rounded,
      "color": Color(0xFFF97316),
      "subtitle": "Ready for the final quiz?",
      "progress": 0.0
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          // Header الاحترافي
          SliverAppBar(
            expandedHeight: 240,
            pinned: true,
            stretch: true,
            elevation: 0,
            backgroundColor: const Color(0xFF0F172A),
            flexibleSpace: FlexibleSpaceBar(
              stretchModes: const [StretchMode.zoomBackground, StretchMode.blurBackground],
              titlePadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              centerTitle: false,
              title: const Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "UNIT 08",
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.5, color: Colors.blueAccent),
                  ),
                  Text(
                    "Time & Activities",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20, color: Colors.white),
                  ),
                ],
              ),
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [Color(0xFF1E293B), Color(0xFF0F172A)],
                      ),
                    ),
                  ),
                  // دوائر زخرفية
                  Positioned(
                    top: -50,
                    right: -50,
                    child: CircleAvatar(radius: 100, backgroundColor: Colors.white.withOpacity(0.03)),
                  ),
                  Positioned(
                    bottom: 20,
                    right: 40,
                    child: Icon(Icons.school_outlined, size: 140, color: Colors.white.withOpacity(0.05)),
                  ),
                ],
              ),
            ),
          ),

          // قائمة الدروس بتصميم كروت تعليمية
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 25),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final lesson = lessons[index];
                  return _buildPremiumLessonCard(context, lesson);
                },
                childCount: lessons.length,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPremiumLessonCard(BuildContext context, Map<String, dynamic> lesson) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF64748B).withOpacity(0.08),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => Unit8MenuScreen(
                    lessonNumber: lesson['id'],
                    lessonTitle: lesson['title'],
                  ),
                ),
              );
            },
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  // Icon Section مع تدريج خفيف
                  Container(
                    height: 65,
                    width: 65,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [lesson['color'].withOpacity(0.2), lesson['color'].withOpacity(0.05)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Icon(lesson['icon'], color: lesson['color'], size: 32),
                  ),
                  const SizedBox(width: 20),
                  
                  // Text Info
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              "LESSON 0${lesson['id']}",
                              style: TextStyle(
                                color: lesson['color'],
                                fontWeight: FontWeight.w800,
                                fontSize: 11,
                                letterSpacing: 0.5,
                              ),
                            ),
                            const Spacer(),
                            if (lesson['progress'] > 0)
                              Icon(Icons.check_circle_rounded, size: 16, color: lesson['color']),
                          ],
                        ),
                        const SizedBox(height: 5),
                        Text(
                          lesson['title'],
                          style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1E293B),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          lesson['subtitle'],
                          style: const TextStyle(fontSize: 13, color: Color(0xFF64748B)),
                        ),
                        const SizedBox(height: 12),
                        // مؤشر التقدم البسيط لجعل التصميم يبدو كتطبيق تعليمي حقيقي
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: LinearProgressIndicator(
                            value: lesson['progress'],
                            minHeight: 4,
                            backgroundColor: const Color(0xFFF1F5F9),
                            valueColor: AlwaysStoppedAnimation<Color>(lesson['color'].withOpacity(0.6)),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 10),
                  const Icon(Icons.chevron_right_rounded, color: Color(0xFFCBD5E1)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}