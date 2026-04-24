import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class Homework4Family extends StatefulWidget {
  const Homework4Family({super.key});

  @override
  State<Homework4Family> createState() => _Homework4FamilyState();
}

class _Homework4FamilyState extends State<Homework4Family> {
  final FlutterTts _flutterTts = FlutterTts();
  final Map<String, String> _answers = {};

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() async {
    await _flutterTts.setLanguage("en-US");
    await _flutterTts.setSpeechRate(0.4);
  }

  void _speak(String text) async {
    await _flutterTts.stop();
    await _flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: const Color(0xFFF8FAFC),
        appBar: AppBar(
          title: const Text("Unit 3: Family & Writing", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          backgroundColor: Colors.indigo,
          foregroundColor: Colors.white,
          bottom: const TabBar(
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            indicatorColor: Colors.orangeAccent,
            tabs: [
              Tab(icon: Icon(Icons.people), text: "Family (p.15)"),
              Tab(icon: Icon(Icons.edit_note), text: "Grammar (p.17)"),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildPage15(),
            _buildPage17(),
          ],
        ),
      ),
    );
  }

  // --- الصفحة 15: العائلة والمقارنة ---
  Widget _buildPage15() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionHeader("3.8 A. Read and Write", Colors.indigo),
          const SizedBox(height: 10),
          _buildExerciseRow("1", "Fatma has got", "2", "brothers and", "1", "sister.", "p15_q1"),
          _buildExerciseRow("2", "Amna is Fatma's", "sister", "", "", ".", "p15_q2"),
          _buildExerciseRow("3", "Fuad and Hassan are", "Fatma's brothers", "", "", ".", "p15_q3"),
          
          const Divider(height: 40),
          
          _sectionHeader("B. Read and Do", Colors.orange),
          InkWell(
            onTap: () => _speak("How many brothers and sisters have you got?"),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 12.0),
              child: Row(
                children: [
                  const Icon(Icons.volume_up, color: Colors.orange, size: 20),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      "How many brothers and sisters have you got?",
                      style: TextStyle(fontSize: 15, color: Colors.orange.shade900, fontWeight: FontWeight.w500),
                    ),
                  ),
                ],
              ),
            ),
          ),
          _buildComparisonTable(),
          
          const SizedBox(height: 30),
          _sectionHeader("C. Write (Your Sentence)", Colors.green),
          const SizedBox(height: 10),
          _buildInteractiveWriting("p15_c", "I have got two brothers and one sister."),
        ],
      ),
    );
  }

  // --- الصفحة 17: الاختصارات والملكية (بالتصميم الجميل) ---
  Widget _buildPage17() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionHeader("3.10 Write and Think", Colors.purple),
          const SizedBox(height: 15),
          
          // فقرة 1: Have got
          _buildShortFormBox("1. Practice 'Have got'", [
            {"full": "I have got", "short": "I've got"},
            {"full": "You have got", "short": "You've got"},
            {"full": "He has got", "short": "He's got"},
            {"full": "She has got", "short": "She's got"},
            {"full": "They have got", "short": "They've got"},
          ], "box1", Colors.blue),

          const SizedBox(height: 20),

          // فقرة 2: الضمائر (بالتصميم الجميل)
          _buildShortFormBox("2. Practice 'To Be'", [
            {"full": "I am", "short": "I'm"},
            {"full": "You are", "short": "You're"},
            {"full": "He is", "short": "He's"},
            {"full": "She is", "short": "She's"},
            {"full": "It is", "short": "It's"},
            {"full": "We are", "short": "We're"},
            {"full": "They are", "short": "They're"},
          ], "box2", Colors.purple),

          const SizedBox(height: 20),
          
          // فقرة 3: الملكية
          _sectionHeader("3. Possessive 's", Colors.blueGrey),
          const SizedBox(height: 10),
          _buildPossessiveItem("Amna / Fatma / sister", "Amna is Fatma's sister."),
          _buildPossessiveItem("Hassan / Fatma / brother", "Hassan is Fatma's brother."),
          
          const SizedBox(height: 30),
          Center(
            child: TextButton.icon(
              onPressed: () => setState(() => _answers.clear()),
              icon: const Icon(Icons.refresh),
              label: const Text("Clear All Progress"),
              style: TextButton.styleFrom(foregroundColor: Colors.grey),
            ),
          )
        ],
      ),
    );
  }

  // --- المكونات المساعدة المحدثة ---

  Widget _sectionHeader(String title, Color color) {
    return Text(title, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: color));
  }

  Widget _buildExerciseRow(String num, String prefix, String ans, String mid, String ans2, String suffix, String id) {
    bool isRevealed = _answers.containsKey(id);
    String fullSentence = "$prefix $ans $mid $ans2 $suffix".replaceAll("  ", " ");

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: InkWell(
        onTap: () {
          setState(() => _answers[id] = "done");
          _speak(fullSentence);
        },
        child: Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text("$num. $prefix "),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              decoration: BoxDecoration(border: Border(bottom: BorderSide(color: isRevealed ? Colors.green : Colors.grey))),
              child: Text(isRevealed ? ans : ".......", 
                style: TextStyle(color: isRevealed ? Colors.blue : Colors.grey, fontWeight: FontWeight.bold),
              ),
            ),
            Text(" $mid "),
            if (ans2.isNotEmpty)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                decoration: BoxDecoration(border: Border(bottom: BorderSide(color: isRevealed ? Colors.green : Colors.grey))),
                child: Text(isRevealed ? ans2 : ".......", 
                  style: TextStyle(color: isRevealed ? Colors.blue : Colors.grey, fontWeight: FontWeight.bold),
                ),
              ),
            Text(suffix),
            if (isRevealed) const Icon(Icons.volume_up, size: 16, color: Colors.blue),
          ],
        ),
      ),
    );
  }

  Widget _buildComparisonTable() {
    return Container(
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.grey.shade200)),
      child: Table(
        border: TableBorder.symmetric(inside: BorderSide(color: Colors.grey.shade100)),
        children: [
          const TableRow(children: [
            Padding(padding: EdgeInsets.all(12), child: Text("Item", style: TextStyle(fontWeight: FontWeight.bold))),
            Padding(padding: EdgeInsets.all(12), child: Center(child: Text("You", style: TextStyle(fontWeight: FontWeight.bold)))),
            Padding(padding: EdgeInsets.all(12), child: Center(child: Text("Friend", style: TextStyle(fontWeight: FontWeight.bold)))),
          ]),
          _tableRow("Brothers", "2", "1"),
          _tableRow("Sisters", "1", "2"),
        ],
      ),
    );
  }

  TableRow _tableRow(String label, String val1, String val2) {
    return TableRow(children: [
      Padding(padding: const EdgeInsets.all(12), child: Text(label)),
      Padding(padding: const EdgeInsets.all(12), child: Center(child: Text(val1, style: const TextStyle(color: Colors.blue, fontWeight: FontWeight.bold)))),
      Padding(padding: const EdgeInsets.all(12), child: Center(child: Text(val2, style: const TextStyle(color: Colors.orange, fontWeight: FontWeight.bold)))),
    ]);
  }

  Widget _buildInteractiveWriting(String id, String sentence) {
    bool isRevealed = _answers.containsKey(id);
    return InkWell(
      onTap: () {
        setState(() => _answers[id] = "done");
        _speak(sentence);
      },
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: isRevealed ? Colors.green.shade50 : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: isRevealed ? Colors.green : Colors.grey.shade200),
        ),
        child: Text(
          isRevealed ? sentence : "Click to see an example sentence...",
          style: TextStyle(color: isRevealed ? Colors.green.shade700 : Colors.grey, fontStyle: FontStyle.italic),
        ),
      ),
    );
  }

  Widget _buildShortFormBox(String title, List<Map<String, String>> items, String boxId, Color accentColor) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white, 
        borderRadius: BorderRadius.circular(15), 
        border: Border.all(color: accentColor.withValues(alpha: 0.1)),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 10)]
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: TextStyle(fontWeight: FontWeight.bold, color: accentColor)),
          const Divider(),
          ...items.map((item) {
            String key = "${boxId}_${item['full']}";
            bool done = _answers.containsKey(key);
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                children: [
                  Expanded(flex: 2, child: Text(item['full']!, style: const TextStyle(fontSize: 14))),
                  IconButton(
                    icon: Icon(done ? Icons.check_circle : Icons.help_outline, color: done ? Colors.green : Colors.grey.shade300, size: 22),
                    onPressed: () {
                      setState(() => _answers[key] = "done");
                      _speak(item['short']!);
                    },
                  ),
                  Expanded(flex: 2, child: Text(done ? item['short']! : "______", style: TextStyle(fontWeight: FontWeight.bold, color: accentColor))),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildPossessiveItem(String hint, String full) {
    bool done = _answers.containsKey(full);
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: BorderSide(color: Colors.grey.shade100)),
      child: ListTile(
        title: Text(hint, style: const TextStyle(fontSize: 13, color: Colors.grey)),
        subtitle: Text(done ? full : "..................................", style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.blueGrey)),
        trailing: Icon(done ? Icons.volume_up : Icons.remove_red_eye, color: done ? Colors.blue : Colors.grey.shade400),
        onTap: () {
          setState(() => _answers[full] = "done");
          _speak(full);
        },
      ),
    );
  }

  @override
  void dispose() {
    _flutterTts.stop();
    super.dispose();
  }
}