import 'package:flutter/material.dart';
import 'package:rafiq/screens/class8/unit2/unit_two_menu.dart';

class UnitTwoDashboard extends StatelessWidget {
  final List<String> lessons = const [
    "How does he come to school?",
    "How did they come to school yesterday?",
    "Take care!",
    "An accident",
    "What would you like?",
    "The girl from Kuwait",
    "Presents",
    "Shopping",
    "Let's ask Hassan",
    "Presents for the family",
    "Lesson 11",
    "Lesson 12"
  ];

  const UnitTwoDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F5F9), 
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          // 1. الجزء العلوي (Header)
          SliverAppBar(
            expandedHeight: 220.0,
            floating: false,
            pinned: true,
            elevation: 0,
            backgroundColor: const Color(0xFF1E293B),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 20),
              onPressed: () => Navigator.pop(context),
            ),
            flexibleSpace: FlexibleSpaceBar(
              centerTitle: true,
              title: const Text(
                "Transport & Daily Life",
                style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
              ),
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topRight,
                    end: Alignment.bottomLeft,
                    colors: [Color(0xFF334155), Color(0xFF0F172A)],
                  ),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      top: -40,
                      right: -40,
                      child: CircleAvatar(radius: 80, backgroundColor: Colors.white.withOpacity(0.03)),
                    ),
                    SafeArea(
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                              decoration: BoxDecoration(
                                color: const Color(0xFF6366F1).withOpacity(0.15),
                                borderRadius: BorderRadius.circular(30),
                                border: Border.all(color: const Color(0xFF6366F1).withOpacity(0.4)),
                              ),
                              child: const Text(
                                "UNIT 02",
                                style: TextStyle(color: Color(0xFF818CF8), fontSize: 11, fontWeight: FontWeight.w900, letterSpacing: 2),
                              ),
                            ),
                            const SizedBox(height: 15),
                            const Icon(Icons.directions_bus_filled_rounded, color: Colors.white70, size: 45),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // 2. قائمة الدروس (Cards)
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 25, 20, 50),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) => _buildModernLessonCard(context, index),
                childCount: lessons.length,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildModernLessonCard(BuildContext context, int index) {
    // مصفوفة الألوان الجانبية المتغيرة
    final List<Color> accentColors = [
      const Color(0xFF6366F1), // Indigo
      const Color(0xFF10B981), // Emerald
      const Color(0xFFF59E0B), // Amber
      const Color(0xFF3B82F6), // Blue
      const Color(0xFFEC4899), // Pink
    ];
    
    final Color sideColor = accentColors[index % accentColors.length];

    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: sideColor.withOpacity(0.06),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => UnitTwoMenu(
                    lessonName: lessons[index],
                    lessonIndex: index,
                  ),
                ),
              );
            },
            child: IntrinsicHeight(
              child: Row(
                children: [
                  // الشريط الملون الجانبي
                  Container(
                    width: 6,
                    color: sideColor,
                  ),
                  const SizedBox(width: 16),
                  
                  // دائرة رقم الدرس
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: sideColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Center(
                      child: Text(
                        "${index + 1}",
                        style: TextStyle(color: sideColor, fontSize: 18, fontWeight: FontWeight.w900),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  
                  // محتوى الدرس
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 22),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "LESSON ${index + 1}",
                            style: TextStyle(
                              color: sideColor.withOpacity(0.7),
                              fontWeight: FontWeight.bold,
                              fontSize: 10,
                              letterSpacing: 1.2,
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            lessons[index],
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF334155),
                              height: 1.3,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  
                  // سهم الدخول
                  Padding(
                    padding: const EdgeInsets.only(right: 15),
                    child: Icon(Icons.arrow_forward_ios_rounded, size: 14, color: sideColor.withOpacity(0.3)),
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