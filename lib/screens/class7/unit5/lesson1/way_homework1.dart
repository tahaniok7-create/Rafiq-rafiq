import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class WayHomework1 extends StatefulWidget {
  const WayHomework1({super.key});

  @override
  State<WayHomework1> createState() => _WayHomework1State();
}

class _WayHomework1State extends State<WayHomework1> {
  final FlutterTts _flutterTts = FlutterTts();

  // --- بيانات التمرين A (الترتيب) ---
  final List<String> shuffledDays = ["Sunday", "Tuesday", "Friday", "Wednesday", "Monday", "Thursday", "Saturday"];
  final Map<String, int> correctOrder = {
    "Saturday": 1, "Sunday": 2, "Monday": 3, "Tuesday": 4, "Wednesday": 5, "Thursday": 6, "Friday": 7
  };
  Map<String, int?> selectedOrder = {};

  // --- بيانات التمرين B (التوصيل والتلوين) ---
  final List<String> shortDays = ["Sat.", "Sun.", "Mon.", "Tue.", "Wed.", "Thur.", "Fri."];
  final List<String> fullDays = ["Sunday", "Tuesday", "Saturday", "Monday", "Friday", "Wednesday", "Thursday"];
  
  // خريطة لتخزين الألوان المخصصة لكل زوج متطابق
  Map<String, Color> matchedColors = {}; 
  
  // قائمة الألوان الزاهية التي سيتم استخدامها عند التوصيل الصحيح
  final List<Color> pathColors = [
    Colors.orange, Colors.purple, Colors.blue, Colors.teal, Colors.pink, Colors.brown, Colors.indigo
  ];

  @override
  void initState() {
    super.initState();
    for (var day in shuffledDays) {
      selectedOrder[day] = null;
    }
  }

  Future<void> _speak(String text) async {
    await _flutterTts.setLanguage("en-US");
    await _flutterTts.speak(text);
  }

  // دالة التحقق من التطابق
  bool _checkLogic(String short, String full) {
    final Map<String, String> logic = {
      "Sat.": "Saturday", "Sun.": "Sunday", "Mon.": "Monday",
      "Tue.": "Tuesday", "Wed.": "Wednesday", "Thur.": "Thursday", "Fri.": "Friday"
    };
    return logic[short] == full;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: const Text("Unit 5: Homework"),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _sectionTitle("5.3", "A", "Click to number (1 - 7)"),
            _buildInteractiveOrdering(),
            
            const SizedBox(height: 50),
            
            _sectionTitle("", "B", "Read and match colors."),
            _buildColorMatchingSection(),
            
            const SizedBox(height: 30),
            Center(
              child: ElevatedButton.icon(
                onPressed: () => setState(() {
                  matchedColors.clear();
                  selectedOrder.updateAll((k, v) => null);
                }),
                icon: const Icon(Icons.refresh),
                label: const Text("Reset Exercise"),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent, foregroundColor: Colors.white),
              ),
            )
          ],
        ),
      ),
    );
  }

  // --- التمرين A: الترتيب ---
  Widget _buildInteractiveOrdering() {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: shuffledDays.map((day) {
        bool isRanked = selectedOrder[day] != null;
        return ActionChip(
          avatar: isRanked ? CircleAvatar(backgroundColor: Colors.blue, child: Text("${selectedOrder[day]}", style: const TextStyle(color: Colors.white, fontSize: 10))) : null,
          label: Text(day),
          onPressed: () {
            setState(() => selectedOrder[day] = correctOrder[day]);
            _speak(day);
          },
        );
      }).toList(),
    );
  }

  // --- التمرين B: التوصيل مع تلوين الكلمات المتطابقة ---
  Widget _buildColorMatchingSection() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // عمود الاختصارات
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: shortDays.map((s) => _buildDraggableWord(s, true)).toList(),
        ),
        
        const Icon(Icons.sync_alt, color: Colors.grey),

        // عمود الكلمات الكاملة
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: fullDays.map((f) => _buildTargetWord(f)).toList(),
        ),
      ],
    );
  }

  Widget _buildDraggableWord(String word, bool isShort) {
    Color displayColor = matchedColors[word] ?? Colors.black87;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Draggable<String>(
        data: word,
        feedback: Material(
          color: Colors.transparent,
          child: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: Colors.blue.withOpacity(0.8), borderRadius: BorderRadius.circular(10)),
            child: Text(word, style: const TextStyle(color: Colors.white, fontSize: 18)),
          ),
        ),
        childWhenDragging: Text(word, style: const TextStyle(color: Colors.grey, fontSize: 18)),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
          decoration: BoxDecoration(
            color: displayColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: displayColor.withOpacity(0.5)),
          ),
          child: Text(word, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: displayColor)),
        ),
      ),
    );
  }

  Widget _buildTargetWord(String word) {
    // البحث عن اللون المرتبط بهذه الكلمة الكاملة
    Color displayColor = Colors.black87;
    matchedColors.forEach((key, value) {
      if (_checkLogic(key, word)) displayColor = value;
    });

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: DragTarget<String>(
        onAcceptWithDetails: (details) {
          if (_checkLogic(details.data, word)) {
            setState(() {
              // تعيين لون جديد فريد لهذا الزوج
              matchedColors[details.data] = pathColors[matchedColors.length % pathColors.length];
            });
            _speak("Correct! $word");
          } else {
            _speak("Try again");
          }
        },
        builder: (context, candidateData, rejectedData) {
          bool isMatched = false;
          matchedColors.forEach((key, value) { if (_checkLogic(key, word)) isMatched = true; });

          return AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
            decoration: BoxDecoration(
              color: isMatched ? displayColor.withOpacity(0.1) : Colors.white,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: isMatched ? displayColor : Colors.grey.shade300),
              boxShadow: candidateData.isNotEmpty ? [BoxShadow(color: Colors.blue.shade100, blurRadius: 10)] : [],
            ),
            child: Text(word, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: displayColor)),
          );
        },
      ),
    );
  }

  Widget _sectionTitle(String unit, String letter, String title) {
    return Row(
      children: [
        if (unit.isNotEmpty) Text("$unit  ", style: const TextStyle(color: Colors.blue, fontWeight: FontWeight.bold)),
        Text("$letter  ", style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),
      ],
    );
  }
}