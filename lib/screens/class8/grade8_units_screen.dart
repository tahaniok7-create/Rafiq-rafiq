import 'package:flutter/material.dart';
// ✅ استيراد صفحات الداشبورد للوحدات التي برمجناها
import 'package:rafiq/screens/class8/unit1/unit_one_dashboard.dart';
import 'package:rafiq/screens/class8/unit2/unit_two_dashboard.dart';

class Grade8UnitsScreen extends StatelessWidget {
  const Grade8UnitsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // قائمة الوحدات مع بياناتها
    final List<Map<String, dynamic>> units8 = [
      {
        "id": 1,
        "title": "Unit 1: Greetings",
        "icon": Icons.handshake_rounded,
        "color": const Color(0xFF6366F1),
        "progress": 0.65
      },
      {
        "id": 2,
        "title": "Unit 2: Transport",
        "icon": Icons.directions_bus_rounded,
        "color": const Color(0xFFEC4899),
        "progress": 0.35
      },
      {
        "id": 3,
        "title": "Unit 3: Family",
        "icon": Icons.people_alt_rounded,
        "color": const Color(0xFF10B981),
        "progress": 0.0
      },
      {
        "id": 4,
        "title": "Unit 4: Helping",
        "icon": Icons.volunteer_activism_rounded,
        "color": const Color(0xFFF59E0B),
        "progress": 0.0
      },
      {
        "id": 5,
        "title": "Unit 5: Health",
        "icon": Icons.health_and_safety_rounded,
        "color": const Color(0xFF06B6D4),
        "progress": 0.0
      },
      {
        "id": 6,
        "title": "Unit 6: Environment",
        "icon": Icons.eco_rounded,
        "color": const Color(0xFF8B5CF6),
        "progress": 0.0
      },
      {
        "id": 7,
        "title": "Unit 7: Technology",
        "icon": Icons.biotech_rounded,
        "color": const Color(0xFFF43F5E),
        "progress": 0.0
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF0F2F5),
      body: Stack(
        children: [
          _buildArtisticBackground(),
          CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              _buildModernAppBar(context),
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) => _buildEnhancedUnitCard(context, units8[index]),
                    childCount: units8.length,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildArtisticBackground() {
    return Stack(
      children: [
        Positioned(top: -100, right: -50, child: Container(width: 300, height: 300, decoration: BoxDecoration(color: const Color(0xFF6366F1).withOpacity(0.05), shape: BoxShape.circle))),
        Positioned(bottom: -50, left: -50, child: Container(width: 250, height: 250, decoration: BoxDecoration(color: const Color(0xFFEC4899).withOpacity(0.05), shape: BoxShape.circle))),
      ],
    );
  }

  Widget _buildModernAppBar(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 180,
      pinned: true,
      elevation: 0,
      backgroundColor: const Color(0xFF1E293B),
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
        onPressed: () => Navigator.pop(context),
      ),
      flexibleSpace: FlexibleSpaceBar(
        background: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF1E293B), Color(0xFF334155)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: const Center(child: Icon(Icons.auto_stories, size: 80, color: Colors.white12)),
        ),
        title: const Text("GRADE 8 VOYAGE", 
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 18, letterSpacing: 1.5)),
        centerTitle: true,
      ),
    );
  }

  Widget _buildEnhancedUnitCard(BuildContext context, Map<String, dynamic> unit) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(color: unit['color'].withOpacity(0.1), blurRadius: 20, offset: const Offset(0, 10))
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(30),
        child: InkWell(
          onTap: () {
            // ✅ توجيه كل وحدة لصفحتها الخاصة
            if (unit['id'] == 1) {
              Navigator.push(context, MaterialPageRoute(builder: (context) => const UnitOneDashboard()));
            } else if (unit['id'] == 2) {
              Navigator.push(context, MaterialPageRoute(builder: (context) => const UnitTwoDashboard()));
            } else {
              // رسالة تنبيه للوحدات غير المكتملة بعد
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text("${unit['title']} is coming soon! 🚀"),
                  behavior: SnackBarBehavior.floating,
                  backgroundColor: unit['color'],
                ),
              );
            }
          },
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Container(
                  height: 60, width: 60,
                  decoration: BoxDecoration(
                    color: unit['color'].withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Icon(unit['icon'], color: unit['color'], size: 30),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(unit['title'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 17, color: Color(0xFF1E293B))),
                      const SizedBox(height: 10),
                      _buildProgressBar(unit),
                    ],
                  ),
                ),
                const Icon(Icons.arrow_forward_ios_rounded, size: 16, color: Colors.grey),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProgressBar(Map<String, dynamic> unit) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: LinearProgressIndicator(
            value: unit['progress'],
            minHeight: 6,
            backgroundColor: const Color(0xFFF1F5F9),
            valueColor: AlwaysStoppedAnimation<Color>(unit['color']),
          ),
        ),
        const SizedBox(height: 5),
        Text("${(unit['progress'] * 100).toInt()}% Achievement", 
          style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: unit['color'])),
      ],
    );
  }
}