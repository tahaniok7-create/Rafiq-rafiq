import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
// --- الاستيرادات المطلوبة ---
import 'package:rafiq/screens/class9/grade9_menu_screen.dart';
// استيراد صفحة المنيو الجديدة الخاصة بالوحدة الثانية
import 'package:rafiq/screens/class9/unit2/unit2_menu_screen.dart'; 

class Grade9UnitsScreen extends StatelessWidget {
  const Grade9UnitsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> units9 = [
      {
        "id": 1,
        "title": "Unit 1:  Revision",
        "lessons": ["presents from London", " What's my job?", " The holidays", " A postcard from London "],
        "icon": Icons.auto_awesome_motion_rounded,
        "color": const Color(0xFF6366F1), 
      },
      {
        "id": 2,
        "title": "Unit 2: In the News",
        "lessons": [
          "What do they look like ?", "Opposites", "Describing people", 
          "Descrbing animals", "What's the time ?", "Arranging to meet someone",
          "Things to do ", "Planning a garden", "What are they going to be ?", 
          "The snake", "Language review 1"
        ],
        "icon": Icons.newspaper_rounded,
        "color": const Color(0xFFEC4899), 
      },
      {
        "id": 3,
        "title": "Unit 3: Science & Tech",
        "lessons": ["Inventions", "Computers", "Space", "The Future", "Gadgets", "AI"],
        "icon": Icons.biotech_rounded,
        "color": const Color(0xFF0EA5E9), 
      },
      {
        "id": 4,
        "title": "Unit 4: Our World",
        "lessons": ["Climate", "Forests", "Oceans", "Animals", "Pollution"],
        "icon": Icons.public_rounded,
        "color": const Color(0xFF10B981), 
      },
      {
        "id": 5,
        "title": "Unit 5: Great Inventions",
        "lessons": ["The Wheel", "Printing Press", "Telephone", "Electricity"],
        "icon": Icons.lightbulb_rounded,
        "color": const Color(0xFFF59E0B), 
      },
      {
        "id": 6,
        "title": "Unit 6: Revision A",
        "lessons": ["Review 1", "Review 2", "Mock Test", "Final Check"],
        "icon": Icons.architecture_rounded,
        "color": const Color(0xFF8B5CF6), 
      },
      {
        "id": 7,
        "title": "Unit 7: Health & Safety",
        "lessons": ["First Aid", "Healthy Eating", "Exercise", "Sleep"],
        "icon": Icons.health_and_safety_rounded,
        "color": const Color(0xFFF43F5E), 
      },
      {
        "id": 8,
        "title": "Unit 8: Final Review",
        "lessons": ["Grand Finale", "Exam Prep", "Skills Review"],
        "icon": Icons.workspace_premium_rounded,
        "color": const Color(0xFF14B8A6), 
      },
    ];

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFF0F9FF), Color(0xFFE0F2FE)],
          ),
        ),
        child: Stack(
          children: [
            Positioned(top: -100, right: -50, child: _blurCircle(300, Colors.pink.withOpacity(0.08))),
            Positioned(bottom: -50, left: -100, child: _blurCircle(300, Colors.blue.withOpacity(0.08))),
            
            CustomScrollView(
              physics: const BouncingScrollPhysics(),
              slivers: [
                _buildModernAppBar(context),
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(20, 25, 20, 40),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) => _buildUnitHeroCard(context, units9[index]),
                      childCount: units9.length,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _blurCircle(double size, Color color) => Container(
        width: size, height: size,
        decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      );

  Widget _buildModernAppBar(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 180,
      pinned: true,
      elevation: 0,
      backgroundColor: const Color(0xFF0EA5E9),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(40)),
      ),
      flexibleSpace: FlexibleSpaceBar(
        centerTitle: true,
        title: const Text("GRADE 9 VOYAGE", 
          style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18, color: Colors.white, letterSpacing: 2)),
        background: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF38BDF8), Color(0xFF0EA5E9)],
              begin: Alignment.topLeft, end: Alignment.bottomRight,
            ),
          ),
          child: Icon(Icons.auto_stories, size: 80, color: Colors.white.withOpacity(0.2)),
        ),
      ),
    );
  }

  Widget _buildUnitHeroCard(BuildContext context, Map<String, dynamic> unit) {
    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: unit['color'].withOpacity(0.15),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(25),
          onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => 
              Grade9LessonsList(unit: unit))),
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: unit['color'].withOpacity(0.1),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Icon(unit['icon'], color: unit['color'], size: 32),
                ),
                const SizedBox(width: 18),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(unit['title'], 
                        style: const TextStyle(color: Color(0xFF1E293B), fontWeight: FontWeight.w800, fontSize: 17)),
                      const SizedBox(height: 4),
                      Text("${unit['lessons'].length} Fun Lessons", 
                        style: TextStyle(color: Colors.grey.shade500, fontSize: 13, fontWeight: FontWeight.w500)),
                    ],
                  ),
                ),
                Icon(Icons.arrow_forward_ios_rounded, color: unit['color'].withOpacity(0.5), size: 18),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class Grade9LessonsList extends StatefulWidget {
  final Map<String, dynamic> unit;
  const Grade9LessonsList({super.key, required this.unit});

  @override
  State<Grade9LessonsList> createState() => _Grade9LessonsListState();
}

class _Grade9LessonsListState extends State<Grade9LessonsList> {
  final FlutterTts flutterTts = FlutterTts();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F4F8),
      appBar: AppBar(
        title: Text(widget.unit['title'], 
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20, color: Colors.white)),
        backgroundColor: widget.unit['color'],
        centerTitle: true,
        elevation: 0,
        toolbarHeight: 80,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(35)),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 25),
        itemCount: widget.unit['lessons'].length,
        physics: const BouncingScrollPhysics(),
        itemBuilder: (context, index) {
          final lessonTitle = widget.unit['lessons'][index];
          return Container(
            margin: const EdgeInsets.only(bottom: 20),
            child: Stack(
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(28),
                    boxShadow: [
                      BoxShadow(
                        color: widget.unit['color'].withOpacity(0.12),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(28),
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: () {
                          // --- منطق الربط المعدل ---
                          if (widget.unit['id'] == 2) {
                            // التوجه لمنيو الوحدة الثانية الخاص
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => Unit2MenuScreen(
                                  lessonTitle: lessonTitle,
                                  themeColor: widget.unit['color'],
                                ),
                              ),
                            );
                          } else {
                            // التوجه للمنيو العام لبقية الوحدات
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => Grade9MenuScreen(
                                  lessonTitle: lessonTitle,
                                  themeColor: widget.unit['color'],
                                ),
                              ),
                            );
                          }
                        },
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(85, 20, 15, 20),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                      decoration: BoxDecoration(
                                        color: widget.unit['color'].withOpacity(0.1),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Text("LESSON ${index + 1}", 
                                        style: TextStyle(color: widget.unit['color'], fontWeight: FontWeight.bold, fontSize: 10)),
                                    ),
                                    const SizedBox(height: 8),
                                    Text(lessonTitle, 
                                      style: const TextStyle(color: Color(0xFF2D3748), fontWeight: FontWeight.w800, fontSize: 17)),
                                    const SizedBox(height: 4),
                                    const Text("Tap to start learning", 
                                      style: TextStyle(color: Colors.black38, fontSize: 12)),
                                  ],
                                ),
                              ),
                              GestureDetector(
                                onTap: () async {
                                  await flutterTts.setLanguage("en-US");
                                  await flutterTts.speak(lessonTitle);
                                },
                                child: Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: Colors.blue.shade50,
                                    shape: BoxShape.circle,
                                    border: Border.all(color: Colors.blue.shade100),
                                  ),
                                  child: const Icon(Icons.volume_up_rounded, color: Color(0xFF3B82F6), size: 24),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  left: 0, top: 0, bottom: 0,
                  child: Container(
                    width: 70,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [widget.unit['color'], widget.unit['color'].withOpacity(0.8)],
                        begin: Alignment.topCenter, end: Alignment.bottomCenter,
                      ),
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(28),
                        bottomLeft: Radius.circular(28),
                        topRight: Radius.circular(5),
                        bottomRight: Radius.circular(45),
                      ),
                    ),
                    child: Center(
                      child: Text("${index + 1}", 
                        style: const TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.w900)),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}