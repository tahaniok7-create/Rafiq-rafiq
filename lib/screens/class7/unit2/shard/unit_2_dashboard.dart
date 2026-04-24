import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
// تأكد أن هذا المسار يطابق اسم ملف المنيو عندك
import 'unit2_menu_screen.dart'; 

class Unit2Dashboard extends StatefulWidget {
  const Unit2Dashboard({super.key});

  @override
  State<Unit2Dashboard> createState() => _Unit2DashboardState();
}

class _Unit2DashboardState extends State<Unit2Dashboard> {
  final FlutterTts _tts = FlutterTts();

  final List<Map<String, dynamic>> _lessons = [
    {"title": "Greetings", "icon": "👋", "color1": const Color(0xFF8E2DE2), "color2": const Color(0xFF4A00E0)},
    {"title": "Names of Objects", "icon": "🎒", "color1": const Color(0xFF00B4DB), "color2": const Color(0xFF0083B0)},
    {"title": "Song - Colours", "icon": "🎨", "color1": const Color(0xFFF093FB), "color2": const Color(0xFFF5576C)},
    {"title": "Possession", "icon": "🔑", "color1": const Color(0xFF56AB2F), "color2": const Color(0xFFA8E063)},
    {"title": "Song - Body Parts", "icon": "🧘", "color1": const Color(0xFFEB3349), "color2": const Color(0xFFF45C43)},
    {"title": "Location", "icon": "📍", "color1": const Color(0xFFFF8008), "color2": const Color(0xFFFFC837)},
  ];

  @override
  void initState() {
    super.initState();
    _tts.setLanguage("en-US");
    _tts.setSpeechRate(0.4);
  }

  void _speak(String text) async {
    await _tts.stop();
    await _tts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverAppBar(
            expandedHeight: 130.0,
            floating: false,
            pinned: true,
            elevation: 0,
            backgroundColor: const Color(0xFF4A00E0),
            flexibleSpace: FlexibleSpaceBar(
              centerTitle: true,
              title: const Text("Unit 2: My School", 
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17, color: Colors.white)),
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF8E2DE2), Color(0xFF4A00E0)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(15, 10, 15, 10),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final lesson = _lessons[index];
                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: lesson['color1'].withOpacity(0.15),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Material(
                        color: Colors.white,
                        child: InkWell(
                          // ✅ هنا تم إضافة كود الربط الذي لم تجده
                          onTap: () {
                            _speak("Let's learn ${lesson['title']}");
                            
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => Unit2MenuScreen(
                                  lessonTitle: lesson['title'],
                                  themeColor: lesson['color1'],
                                ),
                              ),
                            );
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
                            child: Row(
                              children: [
                                Container(
                                  width: 55, height: 55,
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: [lesson['color1'], lesson['color2']],
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                    ),
                                    borderRadius: BorderRadius.circular(15),
                                  ),
                                  child: Center(
                                    child: Text(lesson['icon'], style: const TextStyle(fontSize: 28)),
                                  ),
                                ),
                                const SizedBox(width: 15),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        lesson['title'],
                                        style: const TextStyle(
                                          fontSize: 17,
                                          fontWeight: FontWeight.bold,
                                          color: Color(0xFF2D3436),
                                        ),
                                      ),
                                      Text(
                                        "Tap to start",
                                        style: TextStyle(color: Colors.grey.shade500, fontSize: 12),
                                      ),
                                    ],
                                  ),
                                ),
                                Icon(Icons.arrow_forward_ios_rounded, color: lesson['color1'].withOpacity(0.5), size: 16),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                },
                childCount: _lessons.length,
              ),
            ),
          ),
        ],
      ),
    );
  }
}