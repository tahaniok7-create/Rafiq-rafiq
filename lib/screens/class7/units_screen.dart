import 'package:flutter/material.dart';
import 'package:rafiq/screens/class7/unit1/lessons_screen.dart';
import 'package:rafiq/screens/class7/unit2/shard/unit_2_dashboard.dart';
import 'package:rafiq/screens/class7/unit3/unit3_dashboard.dart';
import 'package:rafiq/screens/class7/unit4/unit4_dashboard.dart'; 
import 'package:rafiq/screens/class7/unit5/unit5_dashboard.dart'; 
import 'package:rafiq/screens/class7/unit6/unit6_dashboard.dart'; 
import 'package:rafiq/screens/class7/unit7/unit7_dashboard.dart'; 
import 'package:rafiq/screens/class7/unit8/unit8_dashboard.dart'; 

// ✅ استيراد صفحة الاختبارات المركزية
import 'package:rafiq/screens/class7/exam/central_exams_dashboard.dart'; 

class UnitsScreen extends StatelessWidget {
  final String? gradeName;
  final Color? themeColor;

  const UnitsScreen({super.key, this.gradeName, this.themeColor});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> units = [
      {
        "title": "Unit 1",
        "desc": "The Basics of English",
        "icon": Icons.looks_one_rounded,
        "color": const Color(0xFFFF7043),
        "lessons": [
          {"name": "The alphabet", "emoji": "🔤"},
          {"name": "Numbers", "emoji": "🔢"}
        ],
      },
      {
        "title": "Unit 2",
        "desc": "Communication & Grammar",
        "icon": Icons.looks_two_rounded,
        "color": const Color(0xFF42A5F5),
        "lessons": [
          {"name": "Greeting", "emoji": "👋"},
          {"name": "What's this", "emoji": "❓"},
          {"name": "Is this white", "emoji": "⚪"},
          {"name": "What have they got?", "emoji": "🎒"},
        ],
      },
      {
        "title": "Unit 3",
        "desc": "Family & Skills",
        "icon": Icons.looks_3_rounded,
        "color": const Color(0xFF66BB6A),
        "lessons": [
          {"name": "Letters and sounds", "emoji": "🔊"},
          {"name": "What's his name", "emoji": "🆔"},
          {"name": "Where are you from", "emoji": "🌍"},
          {"name": "Fatma's family", "emoji": "👨‍👩‍👧"},
        ],
      },
      {
        "title": "Unit 4",
        "desc": "Food & Preferences",
        "icon": Icons.looks_4_rounded,
        "color": const Color(0xFFFFA726),
        "lessons": [
          {"name": "I like ... I don't like ...", "emoji": "👍"},
          {"name": "I like apples", "emoji": "🍎"},
          {"name": "Do you want a date ", "emoji": "🌴"},
          {"name": "Things to drink and eat", "emoji": "🥤"},
          {"name": "Does Bob want some meat ? ", "emoji": "🥩"},
          {"name": "Can I have a glass of water , please ?", "emoji": "🥛"},
          {"name": "Anne at the shop", "emoji": "🛒"},
        ],
      },
      {
        "title": "Unit 5",
        "desc": "Daily Routine",
        "icon": Icons.looks_5_rounded,
        "color": const Color(0xFF26A69A),
        "lessons": [
          {"name": "This is the way", "emoji": "🛣️"},
          {"name": "Ali's day", "emoji": "🌅"},
          {"name": "Time", "emoji": "⏰"},
        ],
      },
      {
        "title": "Unit 6",
        "desc": "Home & Clothing",
        "icon": Icons.looks_6_rounded,
        "color": const Color(0xFFEC407A),
        "lessons": [
          {"name": "At home", "emoji": "🏡"},
          {"name": "Clothes", "emoji": "👕"},
        ],
      },
      {
        "title": "Unit 7",
        "desc": "Places & Buildings",
        "icon": Icons.filter_7_rounded,
        "color": const Color(0xFF7E57C2),
        "lessons": [
          {"name": "Furniture and buildings", "emoji": "🏢"},
          {"name": "My house", "emoji": "🏘️"},
        ],
      },
      {
        "title": "Unit 8",
        "desc": "Time & Activities",
        "icon": Icons.filter_8_rounded,
        "color": const Color(0xFF26C6DA),
        "lessons": [
          {"name": "Present and past", "emoji": "⏳"},
          {"name": "At the restaurant", "emoji": "🍽️"},
        ],
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF0F2F5),
      body: Stack(
        children: [
          _buildCircle(300, const Color(0xFF64B5F6).withOpacity(0.2), top: -100, right: -50),
          _buildCircle(200, const Color(0xFF81C784).withOpacity(0.1), bottom: 100, left: -50),
          SafeArea(
            child: Column(
              children: [
                _buildCustomAppBar(context),
                Expanded(
                  child: ListView.builder(
                    itemCount: units.length + 1, 
                    padding: const EdgeInsets.fromLTRB(20, 10, 20, 30),
                    physics: const BouncingScrollPhysics(),
                    itemBuilder: (context, index) {
                      if (index == units.length) {
                        return _buildCentralizedExamsCard(context);
                      }
                      return _buildCreativeUnitCard(context, units[index]);
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCustomAppBar(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Color(0xFF2C3E50), size: 22),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(gradeName ?? "Grade 7", style: const TextStyle(color: Color(0xFF7F8C8D), fontSize: 14)),
                const Text("English Journey", style: TextStyle(color: Color(0xFF2C3E50), fontSize: 26, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCreativeUnitCard(BuildContext context, Map<String, dynamic> unit) {
    Color mainColor = unit['color'];

    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        gradient: LinearGradient(
          colors: [mainColor.withOpacity(0.85), mainColor],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(color: mainColor.withOpacity(0.3), blurRadius: 12, offset: const Offset(0, 6))
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(30),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () {
              if (unit['title'] == "Unit 2") {
                Navigator.push(context, MaterialPageRoute(builder: (context) => const Unit2Dashboard()));
              } 
              else if (unit['title'] == "Unit 3") {
                Navigator.push(context, MaterialPageRoute(builder: (context) => const Unit3Dashboard()));
              } 
              else if (unit['title'] == "Unit 4") {
                Navigator.push(context, MaterialPageRoute(builder: (context) => const Unit4Dashboard()));
              }
              else if (unit['title'] == "Unit 5") {
                Navigator.push(context, MaterialPageRoute(builder: (context) => const Unit5Dashboard()));
              }
              else if (unit['title'] == "Unit 6") {
                Navigator.push(context, MaterialPageRoute(builder: (context) => const Unit6Dashboard()));
              }
              else if (unit['title'] == "Unit 7") {
                Navigator.push(context, MaterialPageRoute(builder: (context) => const Unit7Dashboard()));
              }
              else if (unit['title'] == "Unit 8") {
                Navigator.push(context, MaterialPageRoute(builder: (context) => const Unit8Dashboard()));
              }
              else {
                List<String> lessonNames = (unit['lessons'] as List).map((l) => l['name'].toString()).toList();
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => LessonsScreen(
                      unitTitle: unit['title'],
                      lessons: lessonNames,
                      themeColor: mainColor,
                    ),
                  ),
                );
              }
            },
            child: Stack(
              children: [
                Positioned(
                  right: -15, 
                  top: -15, 
                  child: Icon(unit['icon'], size: 120, color: Colors.white.withOpacity(0.1))
                ),
                Padding(
                  padding: const EdgeInsets.all(24),
                  child: Row(
                    children: [
                      Container(
                        height: 65, width: 65,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.25), 
                          borderRadius: BorderRadius.circular(20), 
                          border: Border.all(color: Colors.white.withOpacity(0.5))
                        ),
                        child: Icon(unit['icon'], color: Colors.white, size: 35),
                      ),
                      const SizedBox(width: 20),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(unit['title'], style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                            Text(unit['desc'], style: TextStyle(color: Colors.white.withOpacity(0.9), fontSize: 13)),
                            const SizedBox(height: 12),
                            SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Row(
                                children: (unit['lessons'] as List).take(3).map((lesson) {
                                  return Container(
                                    margin: const EdgeInsets.only(right: 6),
                                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                    decoration: BoxDecoration(
                                      color: Colors.white.withOpacity(0.15), 
                                      borderRadius: BorderRadius.circular(8)
                                    ),
                                    child: Text(
                                      "${lesson['emoji']} ${lesson['name'].split(' ')[0]}", 
                                      style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w500)
                                    ),
                                  );
                                }).toList(),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ✅ دالة زر الاختبارات المركزية (Central Exams) المحدثة
  Widget _buildCentralizedExamsCard(BuildContext context) {
    const Color examColor = Color(0xFFF97316); 

    return Container(
      margin: const EdgeInsets.only(top: 10, bottom: 20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        gradient: LinearGradient(
          colors: [examColor.withOpacity(0.85), examColor],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(color: examColor.withOpacity(0.4), blurRadius: 15, offset: const Offset(0, 8))
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(30),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () {
              // ✅ التوجيه إلى صفحة داشبورد الاختبارات
              Navigator.push(
                context, 
                MaterialPageRoute(builder: (context) => const CentralExamsDashboard())
              );
            },
            child: Stack(
              children: [
                Positioned(
                  right: -10,
                  top: -10,
                  child: Icon(Icons.assignment_turned_in_rounded, size: 110, color: Colors.white.withOpacity(0.12))
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
                  child: Row(
                    children: [
                      Container(
                        height: 65, width: 65,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.25),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: Colors.white.withOpacity(0.5))
                        ),
                        child: const Icon(Icons.workspace_premium_rounded, color: Colors.white, size: 35),
                      ),
                      const SizedBox(width: 20),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text("Central Exams", style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w900, letterSpacing: 0.5)),
                            Text("Final evaluation & certificates", style: TextStyle(color: Colors.white.withOpacity(0.9), fontSize: 13)),
                          ],
                        ),
                      ),
                      const Icon(Icons.arrow_forward_ios_rounded, color: Colors.white, size: 18),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCircle(double size, Color color, {double? top, double? bottom, double? left, double? right}) {
    return Positioned(
      top: top, bottom: bottom, left: left, right: right,
      child: Container(
        width: size, height: size,
        decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      ),
    );
  }
}