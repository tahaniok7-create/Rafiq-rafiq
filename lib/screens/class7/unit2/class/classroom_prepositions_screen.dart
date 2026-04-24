import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class ClassroomPrepositionsScreen extends StatefulWidget {
  const ClassroomPrepositionsScreen({super.key});

  @override
  State<ClassroomPrepositionsScreen> createState() => _ClassroomPrepositionsScreenState();
}

class _ClassroomPrepositionsScreenState extends State<ClassroomPrepositionsScreen> {
  final FlutterTts _tts = FlutterTts();
  String _currentTextEn = "Welcome!";
  String _currentTextAr = "مرحباً بك!";
  String? _activeHighlight;
  int _currentWordIndex = -1;
  List<String> _wordsList = [];

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() async {
    await _tts.setLanguage("en-US");
    await _tts.setSpeechRate(0.35);
    await _tts.setPitch(1.0);

    _tts.setProgressHandler((String text, int start, int end, String word) {
      setState(() {
        String cleanWord = word.replaceAll(RegExp(r'[.!??]'), '');
        _currentWordIndex = _wordsList.indexWhere((w) => w.toLowerCase() == cleanWord.toLowerCase());
      });
    });

    _tts.setCompletionHandler(() {
      setState(() {
        _currentWordIndex = -1;
        _activeHighlight = null;
      });
    });
  }

  // ✅ تعديل الدالة لتقبل الإجابة وتحديث الواجهة
  void _speak(String textEn, String textAr, String id) async {
    setState(() {
      _currentTextEn = textEn;
      _currentTextAr = textAr;
      _activeHighlight = id;
      _wordsList = textEn.split(' ').map((w) => w.replaceAll(RegExp(r'[.!??]'), '')).toList();
      _currentWordIndex = -1;
    });
    await _tts.stop();
    await _tts.speak(textEn);
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color(0xFFF0F4F8),
      appBar: AppBar(
        title: const Text("Lesson 6: Location 📍", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildInteractiveHeader("The Ball & The Car", "الكرة والسيارة", "h1"),
              const SizedBox(height: 5),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildCarItem("On", "The ball is on the car", "الكرة فوق السيارة", "on_car"),
                  _buildCarItem("In", "The ball is in the car", "الكرة داخل السيارة", "in_car"),
                  _buildCarItem("Under", "The ball is under the car", "الكرة تحت السيارة", "under_car"),
                ],
              ),
              const SizedBox(height: 8),
              _buildDisplayPanel(),
              const Divider(height: 25, thickness: 2),
              _buildInteractiveHeader("Interactive Classroom 🏫", "الفصل الدراسي", "h2"),
              const SizedBox(height: 7),
              Container(
                height: 190,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.brown[50],
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: Colors.brown, width: 2.5),
                ),
                child: Stack(
                  children: [
                    _positionedWallItem(10, 20, Icons.door_front_door, Colors.brown, "Door", "الباب", "door"),
                    _positionedWallItem(10, (screenWidth / 2) - 45, Icons.view_comfy_alt, Colors.green[800]!, "Board", "السبورة", "board"),
                    _positionedWallItem(10, screenWidth - 100, Icons.window, Colors.blue[200]!, "Window", "النافذة", "window"),
                    _classroomGroup(75, (screenWidth / 2) - 35, "The book is on the table", "الكتاب فوق الطاولة", "t1",
                        topItem: Icons.book, topColor: Colors.blue),
                    _classroomGroup(135, 50, "The bag is under the table", "الحقيبة تحت الطاولة", "t2",
                        hasTwoChairs: true, underItem: Icons.shopping_bag, underColor: Colors.orange),
                    _classroomGroup(135, screenWidth - 130, "The plane is in the bag", "الطائرة داخل الحقيبة", "t3",
                        topItem: Icons.shopping_bag, topColor: Colors.red),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              // 5. قسم الأسئلة مع الإجابات المفعلة
              _buildInteractiveQuestions(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDisplayPanel() {
    return Container(
      padding: const EdgeInsets.all(12),
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 5)],
        border: Border.all(color: Colors.teal.withValues(alpha: 0.1), width: 2),
      ),
      child: Column(
        children: [
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 6,
            children: _currentTextEn.split(' ').asMap().entries.map((entry) {
              bool isHighlighted = _currentWordIndex == entry.key;
              return Text(
                entry.value,
                style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                    color: isHighlighted ? Colors.red : Colors.black87),
              );
            }).toList(),
          ),
          const SizedBox(height: 4),
          Text(_currentTextAr, style: const TextStyle(fontSize: 16, color: Colors.blueGrey, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildInteractiveHeader(String en, String ar, String id) {
    bool isActive = _activeHighlight == id;
    return GestureDetector(
      onTap: () => _speak(en, ar, id),
      child: Text(en, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: isActive ? Colors.red : Colors.teal[800])),
    );
  }

  // ✅ تفعيل منطق الأسئلة لتظهر الإجابة
  Widget _buildInteractiveQuestions() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade200)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: () => _speak("What is it?", "ما هذا؟", "q_title"),
            child: Text("What is it?",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: _activeHighlight == "q_title" ? Colors.red : Colors.black)),
          ),
          const Divider(height: 12),
          _questionLine("1. It is on the table.", "إنها فوق الطاولة", "It is a book", "إنه كتاب", "q1"),
          _questionLine("2. It is under a chair.", "إنها تحت الكرسي", "It is a bag", "إنها حقيبة", "q2"),
          _questionLine("3. It is in a bag.", "إنها داخل الحقيبة", "It is a plane", "إنها طائرة", "q3"),
        ],
      ),
    );
  }

  // ✅ تعديل عرض السطر ليشمل الإجابة عند الضغط
  Widget _questionLine(String en, String ar, String ansEn, String ansAr, String id) {
    bool isActive = _activeHighlight == id;
    return GestureDetector(
      onTap: () => _speak(en, ar, id),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(en, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: isActive ? Colors.red : Colors.black87)),
            if (isActive) // عرض الإجابة فقط عندما يكون السؤال نشطاً
              Padding(
                padding: const EdgeInsets.only(left: 10, top: 4),
                child: Row(
                  children: [
                    const Icon(Icons.subdirectory_arrow_right, size: 16, color: Colors.green),
                    const SizedBox(width: 5),
                    Text("$ansEn ($ansAr)", style: const TextStyle(fontSize: 15, color: Colors.green, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildCarItem(String label, String senEn, String senAr, String id) {
    bool isActive = _activeHighlight == id;
    return GestureDetector(
      onTap: () => _speak(senEn, senAr, id),
      child: Container(
        width: 105,
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: isActive ? Colors.red : Colors.grey.shade300, width: 2),
        ),
        child: Column(
          children: [
            Stack(alignment: Alignment.center, children: [
              const Icon(Icons.directions_car, size: 40, color: Colors.red),
              _buildBallOnCar(id),
            ]),
            const SizedBox(height: 4),
            Text(label, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.teal)),
            const SizedBox(height: 2),
            Text(senEn,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 10, fontWeight: FontWeight.w500, color: isActive ? Colors.red : Colors.black54)),
          ],
        ),
      ),
    );
  }

  Widget _buildBallOnCar(String id) {
    if (id == "on_car") return const Positioned(top: 0, child: Icon(Icons.circle, size: 8, color: Colors.blue));
    if (id == "in_car") return const Positioned(top: 12, child: Icon(Icons.circle, size: 6, color: Colors.blue));
    if (id == "under_car") return const Positioned(bottom: 0, child: Icon(Icons.circle, size: 8, color: Colors.blue));
    return const SizedBox();
  }

  Widget _positionedWallItem(double top, double left, IconData icon, Color color, String label, String ar, String id) {
    bool isActive = _activeHighlight == id;
    return Positioned(
      top: top, left: left,
      child: GestureDetector(
        onTap: () => _speak(label, ar, id),
        child: Column(
          children: [
            Icon(icon, size: 38, color: isActive ? Colors.red : color),
            Text(label, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }

  Widget _classroomGroup(double top, double left, String en, String ar, String id,
      {IconData? topItem, Color? topColor, bool hasTwoChairs = false, IconData? underItem, Color? underColor}) {
    bool isActive = _activeHighlight == id;
    return Positioned(
      top: top,
      left: left,
      child: GestureDetector(
        onTap: () => _speak(en, ar, id),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Icon(Icons.table_restaurant, size: 45, color: isActive ? Colors.red : Colors.brown[400]),
            Positioned(bottom: -8, left: -6, child: Icon(Icons.chair, size: 20, color: Colors.blue[600])),
            if (hasTwoChairs) Positioned(bottom: -8, right: -6, child: Icon(Icons.chair, size: 20, color: Colors.blue[600])),
            if (topItem != null) Positioned(top: 5, left: 15, child: Icon(topItem, size: 16, color: topColor)),
            if (underItem != null) Positioned(bottom: 5, left: 15, child: Icon(underItem, size: 16, color: underColor)),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _tts.stop();
    super.dispose();
  }
}