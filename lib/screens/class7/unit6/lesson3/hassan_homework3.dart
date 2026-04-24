import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class HassanHomework3 extends StatefulWidget {
  const HassanHomework3({super.key});

  @override
  State<HassanHomework3> createState() => _HassanHomework3State();
}

class _HassanHomework3State extends State<HassanHomework3> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final FlutterTts _flutterTts = FlutterTts();

  // بيانات الصفحة الأولى (إعادة الترتيب - صفحة 49)
  final List<Map<String, dynamic>> _reorderTasks = [
    {"number": "1", "scrambled": ["cassettes.", "am", "listening to", "I"], "correct": "I am listening to cassettes."},
    {"number": "2", "scrambled": ["Anne", "doing", "is", "her homework."], "correct": "Anne is doing her homework."},
    {"number": "3", "scrambled": ["helping", "The boys", "their father.", "are"], "correct": "The boys are helping their father."},
  ];

  // بيانات الصفحة الثانية (تمرين الأحرف - صفحة 50)

  final Map<int, String> _userAnswers = {};

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _initTts();
    for (int i = 0; i < _reorderTasks.length; i++) {
      _userAnswers[i] = _reorderTasks[i]["correct"];
    }
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setPitch(1.0);
    _flutterTts.setSpeechRate(0.4);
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
        title: const Text("Unit 6 - Homework", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.blueAccent,
          labelColor: Colors.blueAccent,
          unselectedLabelColor: Colors.grey,
          tabs: const [Tab(text: "49 - Re-order"), Tab(text: "50 - Phonics")],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [_buildPage49(), _buildPage50()],
      ),
    );
  }

  // الصفحة 49
  Widget _buildPage49() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("B Re-order and write.", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _reorderTasks.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 30),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("${_reorderTasks[index]['number']}  ${(_reorderTasks[index]['scrambled'] as List).join('   ')}", 
                      style: const TextStyle(fontSize: 18)),
                    TextFormField(
                      initialValue: _userAnswers[index],
                      style: const TextStyle(fontSize: 18, color: Colors.blue, fontWeight: FontWeight.bold),
                      decoration: const InputDecoration(suffixIcon: Icon(Icons.check_circle, color: Colors.green)),
                    ),
                  ],
                ),
              );
            },
          ),
          const Align(alignment: Alignment.centerRight, child: Text("49", style: TextStyle(fontWeight: FontWeight.bold))),
        ],
      ),
    );
  }

  // الصفحة 50 (تعديل لتطابق الصورة تماماً)
  Widget _buildPage50() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("6.7 Say and write.", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          
          _buildPhonicsRow("t ?", "tr", ["trousers", "teeth", "t-shirt", "tea"]),
          _buildPhonicsRow("d ?", "dr", ["dress", "drink", "date", "door"]),
          _buildPhonicsRow("b ? br/bl", "", ["house", "belt", "blue", "brown"], isMix: true),
          _buildPhonicsRow("s ?", "sh", ["shirt", "sock", "shoe", "shop", "wash", "brush", "bush"], isSpecial: true),

          const SizedBox(height: 40),
          const Text("6.8 Write about yourself.", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const Text("What are you wearing?", style: TextStyle(fontSize: 18, fontStyle: FontStyle.italic)),
          const TextField(decoration: InputDecoration(hintText: "I am wearing a blue shirt and trousers.")),
          const SizedBox(height: 20),
          const Align(alignment: Alignment.centerRight, child: Text("50", style: TextStyle(fontWeight: FontWeight.bold))),
        ],
      ),
    );
  }

  Widget _buildPhonicsRow(String title, String answer, List<String> words, {bool isMix = false, bool isSpecial = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontSize: 20, color: Colors.blueGrey)),
          const SizedBox(height: 10),
          Wrap(
            spacing: 20,
            runSpacing: 10,
            children: words.map((word) {
              String displayPrefix = answer;
              if (isMix) displayPrefix = (word == "house" || word == "brown") ? "br" : "bl";
              if (isSpecial) {
                if (word == "wash") {
                  displayPrefix = "wa";
                // ignore: curly_braces_in_flow_control_structures
                } else if (word == "brush") displayPrefix = "bru";
                // ignore: curly_braces_in_flow_control_structures
                else if (word == "bush") displayPrefix = "bu";
                // ignore: curly_braces_in_flow_control_structures
                else displayPrefix = "sh";
              }

              return InkWell(
                onTap: () => _speak(word),
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(border: Border.all(color: Colors.grey.shade200), borderRadius: BorderRadius.circular(8)),
                  child: RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(text: displayPrefix, style: const TextStyle(color: Colors.blue, fontWeight: FontWeight.bold, fontSize: 18)),
                        TextSpan(text: word.replaceFirst(displayPrefix == "sh" || displayPrefix == "tr" || displayPrefix == "dr" || displayPrefix == "bl" || displayPrefix == "br" ? displayPrefix : "", ""), 
                                 style: const TextStyle(color: Colors.black, fontSize: 18)),
                      ],
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
          const Divider(),
        ],
      ),
    );
  }
}