import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class Unit2HomeworkLesson1 extends StatefulWidget {
  const Unit2HomeworkLesson1({super.key});

  @override
  State<Unit2HomeworkLesson1> createState() => _Unit2HomeworkPageState();
}

class _Unit2HomeworkPageState extends State<Unit2HomeworkLesson1> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final FlutterTts flutterTts = FlutterTts();
  
  // متغيرات نظام التوصيل والتلوين
  String currentWord = "";
  String? selectedQuestion;
  Map<String, String> matchedAnswers = {};

  // بيانات التوصيل
  final List<String> questions = [
    "Where did you go yesterday?",
    "What did you do at the park?",
    "Did you go to the beach?",
    "Did you go to a restaurant?"
  ];

  final Map<String, String> correctPairs = {
    "Where did you go yesterday?": "I went to the park.",
    "What did you do at the park?": "I played football.",
    "Did you go to the beach?": "Yes, I did. I went swimming.",
    "Did you go to a restaurant?": "Yes. I had a burger.",
  };

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    
    flutterTts.setProgressHandler((text, start, end, word) {
      setState(() => currentWord = word.replaceAll(RegExp(r'[.,]'), ""));
    });
    
    flutterTts.setCompletionHandler(() {
      setState(() => currentWord = "");
    });
  }

  Future<void> _speak(String text) async {
    await flutterTts.setLanguage("en-US");
    await flutterTts.setSpeechRate(0.4);
    await flutterTts.stop();
    await flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Unit 2 Workbook", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF1E293B),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: "Page 4", icon: Icon(Icons.menu_book)),
            Tab(text: "Page 5", icon: Icon(Icons.assignment_turned_in)),
          ],
          indicatorColor: Colors.redAccent,
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildPage4(),
          _buildPage5(),
        ],
      ),
    );
  }

  // --- الصفحة الرابعة: الأفعال ---
  Widget _buildPage4() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _headerText("2.1 A Write the words."),
          const SizedBox(height: 15),
          _subTitle("Regular verbs"),
          _buildVerbGrid([
            ["watch", "watched"], ["live", "lived"], ["hop", "hopped"],
            ["pray", "prayed"], ["visit", "visited"], ["help", "helped"],
            ["phone", "phoned"], ["work", "worked"],
          ]),
          const SizedBox(height: 25),
          _subTitle("Irregular verbs"),
          _buildVerbGrid([
            ["come", "came"], ["go", "went"], ["drive", "drove"],
            ["run", "ran"], ["see", "saw"], ["hear", "heard"],
            ["buy", "bought"], ["give", "gave"], ["have / has", "had"],
            ["read", "read"],
          ]),
        ],
      ),
    );
  }

  // --- الصفحة الخامسة: التوصيل والفقرة ---
  Widget _buildPage5() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _headerText("B Read and Match (Tap to Pair)"),
          const SizedBox(height: 20),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // عمود الأسئلة
              Expanded(
                child: Column(
                  children: questions.map((q) => _buildQuestionItem(q)).toList(),
                ),
              ),
              const SizedBox(width: 15),
              // عمود الإجابات
              Expanded(
                child: Column(
                  children: [
                    _buildAnswerItem("I played football."),
                    _buildAnswerItem("Yes, I did. I went swimming."),
                    _buildAnswerItem("I went to the park."),
                    _buildAnswerItem("Yes. I had a burger."),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 30),
          _headerText("C Write the words."),
          const SizedBox(height: 10),
          _interactiveParagraph(),
        ],
      ),
    );
  }

  // --- مكونات التوصيل التفاعلي ---
  Widget _buildQuestionItem(String q) {
    bool isSelected = selectedQuestion == q;
    bool isMatched = matchedAnswers.containsKey(q);

    return GestureDetector(
      onTap: () {
        _speak(q);
        setState(() => selectedQuestion = q);
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isMatched ? Colors.green[100] : (isSelected ? Colors.blue[100] : Colors.white),
          border: Border.all(color: isMatched ? Colors.green : (isSelected ? Colors.blue : Colors.grey[300]!)),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(q, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
      ),
    );
  }

  Widget _buildAnswerItem(String a) {
    bool isMatched = matchedAnswers.containsValue(a);

    return GestureDetector(
      onTap: () {
        _speak(a);
        if (selectedQuestion != null) {
          if (correctPairs[selectedQuestion] == a) {
            setState(() {
              matchedAnswers[selectedQuestion!] = a;
              selectedQuestion = null;
            });
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Try again! ❌"), duration: Duration(milliseconds: 500)),
            );
          }
        }
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isMatched ? Colors.green[100] : Colors.white,
          border: Border.all(color: isMatched ? Colors.green : Colors.grey[300]!),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(a, style: const TextStyle(fontSize: 14, color: Colors.red, fontWeight: FontWeight.bold)),
      ),
    );
  }

  // --- المكونات العامة ---
  Widget _headerText(String text) => Text(text, style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold, color: Colors.indigo));

  Widget _subTitle(String text) => Text(text, style: const TextStyle(fontSize: 16, color: Colors.blueGrey, fontWeight: FontWeight.w600));

  Widget _buildVerbGrid(List<List<String>> verbs) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: verbs.length,
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Row(
            children: [
              SizedBox(width: 25, child: Text("${index + 1}", style: const TextStyle(color: Colors.grey))),
              Expanded(child: InkWell(onTap: () => _speak(verbs[index][0]), child: Text(verbs[index][0], style: const TextStyle(fontSize: 16)))),
              Expanded(child: InkWell(onTap: () => _speak(verbs[index][1]), child: Text(verbs[index][1], style: const TextStyle(fontSize: 17, color: Colors.red, fontWeight: FontWeight.bold)))),
            ],
          ),
        );
      },
    );
  }

  Widget _interactiveParagraph() {
    String content = "Yesterday I went to the park. I played football with my friends. Then we went swimming at the beach. In the evening we went to a restaurant and had a burger.";
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.yellow[50], 
        borderRadius: BorderRadius.circular(12), 
        border: Border.all(color: Colors.orange.withOpacity(0.3))
      ),
      child: InkWell(
        onTap: () => _speak(content),
        child: RichText(
          text: TextSpan(
            style: const TextStyle(fontSize: 17, color: Colors.black, height: 1.6),
            children: content.split(" ").map((word) {
              String cleanWord = word.replaceAll(RegExp(r'[.,]'), "");
              bool isHighlight = currentWord == cleanWord;
              bool isAnswer = ["went", "played", "swimming", "had"].contains(cleanWord);
              
              return TextSpan(
                text: "$word ",
                style: TextStyle(
                  color: isHighlight ? Colors.blue : (isAnswer ? Colors.red : Colors.black),
                  fontWeight: (isHighlight || isAnswer) ? FontWeight.bold : FontWeight.normal,
                  decoration: isAnswer ? TextDecoration.underline : TextDecoration.none,
                ),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }
}