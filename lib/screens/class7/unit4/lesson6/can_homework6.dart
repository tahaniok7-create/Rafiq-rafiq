import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class CanHomework6 extends StatefulWidget {
  const CanHomework6({super.key});

  @override
  State<CanHomework6> createState() => _CanHomework6State();
}

class _CanHomework6State extends State<CanHomework6> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final FlutterTts _flutterTts = FlutterTts();

  // خرائط لتخزين حالة ظهور الكلمات (هل تم النقر عليها أم لا؟)
  final Map<int, bool> _visibleWordsTab1 = {};
  final Map<int, bool> _visibleWordsTab2 = {};

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _initTts();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.4);
  }

  Future<void> _speak(String text) async {
    await _flutterTts.speak(text);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Homework - Unit 4"),
        backgroundColor: Colors.blueAccent,
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(icon: Icon(Icons.search), text: "Find Words"),
            Tab(icon: Icon(Icons.edit), text: "Look & Write"),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildFirstTab(),
          _buildSecondTab(),
        ],
      ),
    );
  }

  // --- التبويب الأول: استخراج الكلمات عند النقر ---
  Widget _buildFirstTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("A. Find the words.", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          _buildFindWordRow(1, "1. rzmilkps", "milk"),
          _buildFindWordRow(2, "2. buxteaw", "tea"),
          _buildFindWordRow(3, "3. utPepsig", "Pepsi"),
          _buildFindWordRow(4, "4. sbottlef", "bottle"),
          _buildFindWordRow(5, "5. bglassr", "glass"),
          _buildFindWordRow(6, "6. xycupfv", "cup"),
          const SizedBox(height: 20),
          const Divider(thickness: 2),
          const Text("B. Read and write.", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 15),
          // تم إبقاء الجزء B كما هو لطلبه عدم تغيير باقي الصفحة
          _buildQuestionWithImage("Do you want a", "cup", "of", "tea", "☕", "📦"),
          _buildQuestionWithImage("Do you", "want", "a", "glass", "🥛", "🥛"),
          _buildQuestionWithImage("Do you", "want", "a", "bottle", "🍾", "🔵"),
        ],
      ),
    );
  }

  Widget _buildFindWordRow(int id, String scrambled, String answer) {
    bool isVisible = _visibleWordsTab1[id] ?? false;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () {
                setState(() => _visibleWordsTab1[id] = true);
                _speak(answer);
              },
              child: Text(scrambled, style: const TextStyle(fontSize: 16, color: Colors.black87)),
            ),
          ),
          const Icon(Icons.arrow_forward, color: Colors.grey),
          Expanded(
            child: Text(
              isVisible ? " $answer" : " ........ ", // يظهر الحل فقط عند الضغط
              style: const TextStyle(fontSize: 18, color: Colors.blue, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  // --- التبويب الثاني: الصور تظهر الكلمات وتناسب الشاشة ---
  Widget _buildSecondTab() {
    List<Map<String, String>> data = [
      {"word": "Apples", "e": "🍎"}, {"word": "Dates", "e": "🌴"}, {"word": "Oranges", "e": "🍊"},
      {"word": "Juice", "e": "🧃"}, {"word": "Coffee", "e": "☕"}, {"word": "Tea", "e": "🍵"},
      {"word": "Eggs", "e": "🥚"}, {"word": "Meat", "e": "🥩"}, {"word": "Rice", "e": "🍚"},
      {"word": "Water", "e": "🚰"}, {"word": "Sweets", "e": "🍬"}, {"word": "Bananas", "e": "🍌"},
      {"word": "Bread", "e": "🍞"}, {"word": "Cheese", "e": "🧀"}, {"word": "Chicken", "e": "🍗"},
    ];

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: GridView.builder(
        // استخدام محتوى ضمن الشاشة عبر تصغير childAspectRatio
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          childAspectRatio: 0.85, 
          mainAxisSpacing: 5,
          crossAxisSpacing: 5,
        ),
        itemCount: data.length,
        itemBuilder: (context, index) {
          bool isSolved = _visibleWordsTab2[index] ?? false;
          return GestureDetector(
            onTap: () {
              setState(() => _visibleWordsTab2[index] = true);
              _speak(data[index]["word"]!);
            },
            child: Card(
              elevation: 0,
              shape: RoundedRectangleBorder(side: const BorderSide(color: Colors.black12), borderRadius: BorderRadius.circular(8)),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("${index + 1}", style: const TextStyle(fontSize: 12, color: Colors.grey)),
                  Text(data[index]["e"]!, style: const TextStyle(fontSize: 30)),
                  const SizedBox(height: 4),
                  Text(
                    isSolved ? data[index]["word"]! : "_____", // يظهر الحل عند النقر
                    style: TextStyle(
                      color: isSolved ? Colors.blue : Colors.grey,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildQuestionWithImage(String start, String ans1, String mid, String ans2, String img1, String img2) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [Text(img1, style: const TextStyle(fontSize: 40)), Text(img2, style: const TextStyle(fontSize: 40))]),
          const SizedBox(height: 5),
          Wrap(
            alignment: WrapAlignment.center,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text("$start ", style: const TextStyle(fontSize: 16)),
              Text(ans1, style: const TextStyle(color: Colors.blue, fontWeight: FontWeight.bold, fontSize: 18)),
              Text(" $mid ", style: const TextStyle(fontSize: 16)),
              Text(ans2, style: const TextStyle(color: Colors.blue, fontWeight: FontWeight.bold, fontSize: 18)),
            ],
          ),
          const Divider(),
        ],
      ),
    );
  }
}