import 'package:flutter/material.dart';
import 'package:rafiq/screens/class7/unit7/unit7_menu.dart'; 

class Unit7Dashboard extends StatelessWidget {
  const Unit7Dashboard({super.key});

  final List<Map<String, String>> lessons = const [
    {"title": "Furniture and buildings", "subtitle": "Explore houses & offices"},
    {"title": "First, Second, Third...", "subtitle": "Ordinal numbers & Grammar"},
    {"title": "Where are they?", "subtitle": "Prepositions of place"},
    {"title": "My Room & My House", "subtitle": "Describe your living space"},
    {"title": "Telephone & Street", "subtitle": "Communication and directions"},
    {"title": "Buying Orange Juice", "subtitle": "At the local shop"},
    {"title": "in the street & where can I", "subtitle": "Review and Practice"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC), // لون خلفية هادئ واحترافي
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          // ✅ AppBar بتصميم عصري مع زوايا دائرية سفلية
          SliverAppBar(
            expandedHeight: 200.0,
            floating: false,
            pinned: true,
            elevation: 0,
            stretch: true,
            backgroundColor: const Color(0xFF0F172A),
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
            ),
            flexibleSpace: FlexibleSpaceBar(
              centerTitle: true,
              title: const Text(
                "Unit 7: Places",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                  fontSize: 18,
                  letterSpacing: 1.1,
                ),
              ),
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Color(0xFF1E293B), Color(0xFF334155)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
                    ),
                  ),
                  // إضافة لمسات بصرية (دوائر شفافة)
                  Positioned(
                    top: -20,
                    right: -20,
                    child: CircleAvatar(radius: 80, backgroundColor: Colors.white.withOpacity(0.05)),
                  ),
                  Center(
                    child: Icon(
                      Icons.map_rounded,
                      size: 90,
                      color: Colors.white.withOpacity(0.1),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ✅ نص ترحيبي بسيط فوق القائمة
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(25, 30, 25, 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Lesson Path",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF1E293B)),
                  ),
                  Text(
                    "7 Lessons",
                    style: TextStyle(color: Colors.grey.shade500, fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            ),
          ),

          // ✅ قائمة الدروس المطورة
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) => _buildLessonCard(context, index),
                childCount: lessons.length,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLessonCard(BuildContext context, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF64748B).withOpacity(0.08),
            blurRadius: 24,
            offset: const Offset(0, 8),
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
                  builder: (_) => Unit7MenuScreen(
                    lessonNumber: index + 1, // تم جعلها ديناميكية لتأخذ رقم الـ index
                    lessonTitle: lessons[index]['title']!, // تأخذ العنوان الفعلي
                  ),
                ),
              );
            },
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Row(
                children: [
                  // ترقيم الدرس بتصميم "بطاقة ذكية"
                  Container(
                    height: 60,
                    width: 60,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF1F5F9),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Center(
                      child: Text(
                        "0${index + 1}",
                        style: const TextStyle(
                          color: Color(0xFF334155),
                          fontSize: 22,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 20),
                  // محتوى النصوص
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          lessons[index]['title']!,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1E293B),
                            letterSpacing: -0.2,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          lessons[index]['subtitle']!,
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.grey.shade500,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // زر المتابعة
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: const Color(0xFF6366F1).withOpacity(0.05),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.chevron_right_rounded, color: Color(0xFF6366F1), size: 24),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}