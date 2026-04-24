import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class Vocabulary2SchoolPage extends StatefulWidget {
  const Vocabulary2SchoolPage({super.key});

  @override
  State<Vocabulary2SchoolPage> createState() => _Vocabulary2SchoolPageState();
}

class _Vocabulary2SchoolPageState extends State<Vocabulary2SchoolPage> {
  final FlutterTts flutterTts = FlutterTts();
  String? activeVerb; // لتتبع الفعل الذي يتم نطقه حالياً

  // قائمة الـ 30 فعلاً (15 منتظم و 15 شاذ)
  final List<Map<String, String>> regularVerbs = [
    {"v1": "Walk", "v2": "Walked", "ar": "يمشي"},
    {"v1": "Play", "v2": "Played", "ar": "يلعب"},
    {"v1": "Watch", "v2": "Watched", "ar": "يشاهد"},
    {"v1": "Clean", "v2": "Cleaned", "ar": "ينظف"},
    {"v1": "Visit", "v2": "Visited", "ar": "يزور"},
    {"v1": "Study", "v2": "Studied", "ar": "يدرس"},
    {"v1": "Help", "v2": "Helped", "ar": "يساعد"},
    {"v1": "Cook", "v2": "Cooked", "ar": "يطبخ"},
    {"v1": "Listen", "v2": "Listened", "ar": "يستمع"},
    {"v1": "Wash", "v2": "Washed", "ar": "يغسل"},
    {"v1": "Look", "v2": "Looked", "ar": "ينظر"},
    {"v1": "Stop", "v2": "Stopped", "ar": "يتوقف"},
    {"v1": "Finish", "v2": "Finished", "ar": "ينهي"},
    {"v1": "Start", "v2": "Started", "ar": "يبدأ"},
    {"v1": "Wait", "v2": "Waited", "ar": "ينتظر"},
    {"v1": "work" , "v2":"worked" , "ar": " يعمل"},
  ];

  final List<Map<String, String>> irregularVerbs = [
    {"v1": "Go", "v2": "Went", "ar": "يذهب"},
    {"v1": "Come", "v2": "Came", "ar": "يأتي"},
    {"v1": "Run", "v2": "Ran", "ar": "يجري"},
    {"v1": "Eat", "v2": "Ate", "ar": "يأكل"},
    {"v1": "See", "v2": "Saw", "ar": "يرى"},
    {"v1": "Drink", "v2": "Drank", "ar": "يشرب"},
    {"v1": "Sleep", "v2": "Slept", "ar": "ينام"},
    {"v1": "Write", "v2": "Wrote", "ar": "يكتب"},
    {"v1": "Read", "v2": "Read", "ar": "يقرأ"},
    {"v1": "Drive", "v2": "Drove", "ar": "يقود"},
    {"v1": "Ride", "v2": "Rode", "ar": "يركب"},
    {"v1": "Speak", "v2": "Spoke", "ar": "يتحدث"},
    {"v1": "Take", "v2": "Took", "ar": "يأخذ"},
    {"v1": "Buy", "v2": "Bought", "ar": "يشتري"},
    {"v1": "Do", "v2": "Did", "ar": "يفعل"},
    {"v1": "get", "v2": "got", "ar": "يحصل"},
  ];

  Future<void> _speakVerb(Map<String, String> verb) async {
    setState(() => activeVerb = verb['v1']);
    await flutterTts.stop();
    await flutterTts.setLanguage("en-US");
    await flutterTts.setSpeechRate(0.4);
    
    // نطق التصريف الأول ثم الثاني مع وقفة بسيطة
    await flutterTts.speak("${verb['v1']}. . . ${verb['v2']}");
    
    flutterTts.setCompletionHandler(() {
      setState(() => activeVerb = null);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: const Text("Verb Master - Unit 2", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: Colors.teal,
        centerTitle: true,
        elevation: 0,
      ),
      body: CustomScrollView(
        slivers: [
          _buildSectionHeader("Regular Verbs ( +ed )", Colors.blueAccent),
          _buildVerbGrid(regularVerbs, Colors.blueAccent),
          
          _buildSectionHeader("Irregular Verbs ( Changed )", Colors.deepOrangeAccent),
          _buildVerbGrid(irregularVerbs, Colors.deepOrangeAccent),
          
          const SliverToBoxAdapter(child: SizedBox(height: 50)),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title, Color color) {
    return SliverToBoxAdapter(
      child: Container(
        padding: const EdgeInsets.all(16),
        margin: const EdgeInsets.fromLTRB(16, 20, 16, 10),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(15),
          border: Border(left: BorderSide(color: color, width: 5)),
        ),
        child: Text(title, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: color)),
      ),
    );
  }

  Widget _buildVerbGrid(List<Map<String, String>> verbs, Color themeColor) {
    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      sliver: SliverGrid(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 2,
        ),
        delegate: SliverChildBuilderDelegate(
          (context, index) {
            final verb = verbs[index];
            bool isCurrent = activeVerb == verb['v1'];
            
            return GestureDetector(
              onTap: () => _speakVerb(verb),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                decoration: BoxDecoration(
                  color: isCurrent ? themeColor : Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: isCurrent ? themeColor.withOpacity(0.3) : Colors.black.withOpacity(0.05),
                      blurRadius: 10, offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(verb['ar']!, style: TextStyle(fontSize: 14, color: isCurrent ? Colors.white70 : Colors.grey)),
                    const SizedBox(height: 8),
                    _buildVerbRow("V1:", verb['v1']!, isCurrent),
                    const Divider(indent: 30, endIndent: 30, color: Colors.white24),
                    _buildVerbRow("V2:", verb['v2']!, isCurrent),
                  ],
                ),
              ),
            );
          },
          childCount: verbs.length,
        ),
      ),
    );
  }

  Widget _buildVerbRow(String label, String text, bool isCurrent) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(label, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: isCurrent ? Colors.white60 : Colors.indigo)),
        const SizedBox(width: 5),
        Text(text, style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: isCurrent ? Colors.white : Colors.black87)),
      ],
    );
  }
}