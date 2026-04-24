import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class AtHomeHomework1 extends StatefulWidget {
  const AtHomeHomework1({super.key});

  @override
  State<AtHomeHomework1> createState() => _AtHomeHomework1State();
}

class _AtHomeHomework1State extends State<AtHomeHomework1> with SingleTickerProviderStateMixin {
  final FlutterTts _flutterTts = FlutterTts();
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _initTts();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.5);
  }

  Future<void> _speak(String text) async {
    await _flutterTts.stop();
    await _flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Unit 6: Homework", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF6C5CE7),
        foregroundColor: Colors.white,
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.white,
          tabs: const [
            Tab(text: "Look and Write (47)"),
            Tab(text: "Listen and Do (48)"),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildExercise6_2(),
          _buildExercise6_3(),
        ],
      ),
    );
  }

  // --- التمرين 6.2: Look and Write (صفحة 47) ---
  Widget _buildExercise6_2() {
    final questions = [
      {"id": "1", "text": "He is reading a book.", "verb": "reading", "pronoun": "He is"},
      {"id": "2", "text": "She is talking to her mother.", "verb": "talking", "pronoun": "She is"},
      {"id": "3", "text": "They are eating apples.", "verb": "eating", "pronoun": "They are"},
      {"id": "4", "text": "They are playing football.", "verb": "playing", "pronoun": "They are"},
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("6.2 Look and write.", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          ...questions.map((q) => _buildHomeworkCard(q)),
        ],
      ),
    );
  }

  Widget _buildHomeworkCard(Map<String, String> data) {
    return GestureDetector(
      onTap: () => _speak(data['text']!),
      child: Container(
        margin: const EdgeInsets.only(bottom: 25),
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            // محاكاة للصورة الموجودة في الكتاب
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(5),
              ),
              child: Center(child: Text(data['id']!, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold))),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: RichText(
                text: TextSpan(
                  style: const TextStyle(fontSize: 18, color: Colors.black),
                  children: [
                    TextSpan(text: "${data['pronoun']} ", style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.blue)),
                    TextSpan(text: "${data['verb']} ", style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.red)),
                    const TextSpan(text: "the rest..."),
                  ],
                ),
              ),
            ),
            const Icon(Icons.volume_up, color: Color(0xFF6C5CE7)),
          ],
        ),
      ),
    );
  }

  // --- التمرين 6.3: Listen and Do (صفحة 48) ---
  Widget _buildExercise6_3() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("6.3 A Listen and do.", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          _buildTable48(),
          const SizedBox(height: 30),
          const Text("B Ask and answer.", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          _buildAskAnswerBox(),
          const SizedBox(height: 30),
          const Text("C Write.", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          _buildWriteSection(),
        ],
      ),
    );
  }

  Widget _buildTable48() {
    return Table(
      border: TableBorder.all(color: Colors.grey.shade300),
      children: [
        const TableRow(children: [
          TableCell(child: Center(child: Text(""))),
          TableCell(child: Center(child: Text("reading", style: TextStyle(fontWeight: FontWeight.bold)))),
          TableCell(child: Center(child: Text("watching TV", style: TextStyle(fontWeight: FontWeight.bold)))),
        ]),
        _buildTableRow("Ali", "✓", ""),
        _buildTableRow("Amna", "", "✓"),
        _buildTableRow("Tom", "✓", ""),
        
      ],
    );
  }

  TableRow _buildTableRow(String name, String col1, String col2) {
    return TableRow(children: [
      Padding(padding: const EdgeInsets.all(8.0), child: Text(name)),
      GestureDetector(onTap: () => _speak("$name is reading"), child: Center(child: Text(col1, style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold)))),
      GestureDetector(onTap: () => _speak("$name is watching TV"), child: Center(child: Text(col2, style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold)))),
    ]);
  }

  Widget _buildAskAnswerBox() {
    return Container(
      padding: const EdgeInsets.all(15),
      color: Colors.grey.shade50,
      child: Column(
        children: [
          ListTile(
            title: const Text("Is Ali reading?"),
            trailing: const Icon(Icons.volume_up),
            onTap: () => _speak("Is Ali reading? Yes, he is."),
            subtitle: const Text("Yes, he is."),
          ),
        ],
      ),
    );
  }

  Widget _buildWriteSection() {
    final lines = [
      {"en": "Ali is reading.", "ar": "علي يقرأ"},
      {"en": "Amna is watching TV.", "ar": "آمنة تشاهد التلفاز"},
      {"en": "Tom is reading.", "ar": "توم يقرأ"},
      {"en": "Fatma is talking to Aisha.", "ar": " فاطمة تتحدث الى عائشة "},
    ];
    return Column(
      children: lines.map((line) => ListTile(
        title: Text(line['en']!, style: const TextStyle(fontWeight: FontWeight.bold)),
        trailing: const Icon(Icons.volume_up, size: 20),
        onTap: () => _speak(line['en']!),
      )).toList(),
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    _flutterTts.stop();
    super.dispose();
  }
}