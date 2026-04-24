import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class Homework1Letters extends StatefulWidget {
  const Homework1Letters({super.key});

  @override
  State<Homework1Letters> createState() => _Homework1LettersState();
}

class _Homework1LettersState extends State<Homework1Letters> {
  final FlutterTts _flutterTts = FlutterTts();
  final Map<int, String> _userAnswers = {};

  // خريطة الإجابات الصحيحة الموحدة
  final Map<int, String> _allCorrectAnswers = {
    // تمرين 3.1
    101: "man", 102: "hand", 103: "ball", 104: "wall", 105: "cake", 106: "plane",
    // تمرين 3.3 (الكلمات الجديدة أسفل الصفحة)
    201: "pen", 202: "pencil", 203: "Tom", 204: "plane",
    // التبويب الثاني
    1: "Bag", 2: "Boy", 3: "Boat", 4: "Board", 5: "Cake",
    6: "Camera", 7: "Desk", 8: "Door", 9: "Girl", 10: "House",
    11: "Man", 12: "Radio", 13: "Wall", 14: "Window", 15: "Woman"
  };

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() async {
    await _flutterTts.setLanguage("en-US");
    await _flutterTts.setSpeechRate(0.4);
  }

  Future<void> _speak(String text) async {
    await _flutterTts.stop();
    await _flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: Colors.blueGrey.shade50,
        appBar: AppBar(
          title: const Text("Unit 3 Homework", style: TextStyle(fontWeight: FontWeight.bold)),
          backgroundColor: Colors.indigo,
          foregroundColor: Colors.white,
          bottom: const TabBar(
            indicatorColor: Colors.orangeAccent,
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            tabs: [
              Tab(icon: Icon(Icons.abc), text: "Words & Skills"),
              Tab(icon: Icon(Icons.image_search), text: "Look & Write"),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildTab1(), // التبويب الأول المحدث
            _buildTab2(), // التبويب الثاني
          ],
        ),
      ),
    );
  }

  // --- التبويب الأول: تمارين صفحة 13 ---
  Widget _buildTab1() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader("3.1 Make the words", "كون الكلمات"),
          const SizedBox(height: 10),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 1.9,
            children: [
              _buildUnscrambleTask(101, "👨", "a\nm n", "m _ _"),
              _buildUnscrambleTask(102, "✋", "k\na n\nd", "h _ _ _"),
              _buildUnscrambleTask(103, "⚽", "l\nb a\nl", "b _ _ _"),
              _buildUnscrambleTask(104, "🧱", "l\na w\nl", "w _ _ _"),
              _buildUnscrambleTask(105, "🧁", "c\nk a\ne", "_ _ _ k"),
              _buildUnscrambleTask(106, "✈️", "p n\na e", "p l _ _ _"),
            ],
          ),
          
          const Divider(height: 40, thickness: 2),

          // القسم المضاف: كلمات أسفل الصفحة 13
          _buildHeader("3.3 Say and write", "قل واكتب"),
          const SizedBox(height: 15),
          _buildWritingRow(201, "🖋️", "p _ n", "Pen"),
          _buildWritingRow(202, "✏️", "p _ nc _ l", "Pencil"),
          _buildWritingRow(203, "👦", "T _ m", "Name (Tom)"),
          _buildWritingRow(204, "✈️", "pl _ _ _", "Plane"),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  // --- التبويب الثاني (يبقى كما هو) ---
  Widget _buildTab2() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: _buildHeader("Look, say and write", "انظر، قل، واكتب"),
        ),
        Expanded(
          child: GridView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 1.5,
            ),
            itemCount: 15,
            itemBuilder: (context, index) {
              int id = index + 1;
              List<String> icons = [
                "💼", "👦", "⛵", "📋", "🧁", 
                "📷", "🪑", "🚪", "👧", "🏠", 
                "👨", "📻", "🧱", "🪟", "👩"
              ];
              return _buildGridItem(id, icons[index], _allCorrectAnswers[id]!);
            },
          ),
        ),
      ],
    );
  }

  // --- الدوال المساعدة للتصميم ---

  // تمرين ترتيب الحروف (3.1)
  Widget _buildUnscrambleTask(int id, String emoji, String scrambled, String hint) {
    bool isSolved = _userAnswers.containsKey(id);
    String answer = _allCorrectAnswers[id]!;
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade400),
      ),
      child: Row(
        children: [
          Expanded(child: Center(child: Text(emoji, style: const TextStyle(fontSize: 30)))),
          VerticalDivider(width: 1, color: Colors.grey.shade400),
          Expanded(
            flex: 2,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(scrambled, textAlign: TextAlign.center, style: const TextStyle(fontSize: 12, color: Colors.grey, height: 1.2)),
                const Divider(indent: 10, endIndent: 10),
                GestureDetector(
                  onTap: () {
                    setState(() => _userAnswers[id] = answer);
                    _speak(answer);
                  },
                  child: Text(
                    isSolved ? answer : hint,
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: isSolved ? Colors.green : Colors.black, letterSpacing: 2),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // تمرين الكتابة الجديد (3.3)
  Widget _buildWritingRow(int id, String emoji, String hint, String label) {
    bool isSolved = _userAnswers.containsKey(id);
    String actualWord = _allCorrectAnswers[id]!;
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Row(
        children: [
          SizedBox(
            width: 100,
            child: Row(
              children: [
                Text(emoji, style: const TextStyle(fontSize: 25)),
                const SizedBox(width: 8),
                Expanded(child: Text(label, style: const TextStyle(fontSize: 11, color: Colors.blueGrey))),
              ],
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: GestureDetector(
              onTap: () {
                setState(() => _userAnswers[id] = actualWord);
                _speak(actualWord);
              },
              child: Container(
                padding: const EdgeInsets.only(bottom: 5),
                decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: Colors.black26, width: 2))),
                child: Text(
                  isSolved ? actualWord : hint,
                  style: TextStyle(
                    fontSize: 22, 
                    fontWeight: FontWeight.bold, 
                    color: isSolved ? Colors.green : Colors.black,
                    letterSpacing: 4
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // عنصر شبكة التبويب الثاني
  Widget _buildGridItem(int id, String emoji, String word) {
    bool isSolved = _userAnswers.containsKey(id);
    return GestureDetector(
      onTap: () {
        setState(() => _userAnswers[id] = word);
        _speak(word);
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: isSolved ? Colors.green : Colors.grey.shade300),
          // ignore: deprecated_member_use
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 4)],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(emoji, style: const TextStyle(fontSize: 35)),
            const SizedBox(height: 5),
            Text(isSolved ? word : "____", style: TextStyle(color: isSolved ? Colors.green : Colors.blueGrey, fontWeight: FontWeight.bold, fontSize: 14)),
            Text("$id", style: const TextStyle(fontSize: 10, color: Colors.grey)),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(String eng, String arb) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(eng, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.indigo)),
        Text(arb, style: const TextStyle(fontSize: 13, color: Colors.grey)),
      ],
    );
  }

  @override
  void dispose() {
    _flutterTts.stop();
    super.dispose();
  }
}