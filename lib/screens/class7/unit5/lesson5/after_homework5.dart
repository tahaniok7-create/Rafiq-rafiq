import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class AfterHomework5 extends StatefulWidget {
  const AfterHomework5({super.key});

  @override
  State<AfterHomework5> createState() => _AfterHomework5State();
}

class _AfterHomework5State extends State<AfterHomework5> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final FlutterTts _flutterTts = FlutterTts();

  // --- بيانات الصفحة الأولى (Matching) ---
  String? selectedWord;
  Map<String, String> completedMatches = {};
  final List<String> words = [
    "watch TV", "visit friends", "read books", "play football",
    "help my mother", "go swimming", "go to the park",
    "do my homework", "go shopping", "listen to cassettes"
  ];
  final Map<String, String> wordToEmoji = {
    "watch TV": "📺", "visit friends": "🤝", "read books": "📚",
    "play football": "⚽", "help my mother": "🍽️", "go swimming": "🏊",
    "go to the park": "🌳", "do my homework": "📝", "go shopping": "🛍️",
    "listen to cassettes": "📻"
  };
  late List<String> shuffledEmojis;

  // --- بيانات الصفحة الثانية (Phonics & Schedule) ---
  final Set<String> solvedPhonics = {};
  final List<String> days = ["Sat.", "Sun.", "Mon.", "Tue.", "Wed.", "Thur.", "Fri."];
  final Map<String, List<String>> scheduleData = {
    "Tom": ["swimming", "football", "homework", "park", "football", "visit friends", "cassettes"],
    "Anne": ["help mother", "visit friends", "homework", "read books", "swimming", "park", "read books"],
  };
  final Map<String, String> activityToEmoji = {
    "swimming": "🏊", "football": "⚽", "homework": "📝", "park": "🌳",
    "visit friends": "🤝", "cassettes": "📻", "help mother": "🍽️", "read books": "📚"
  };

  // --- بيانات الصفحة الثالثة (Grammar & Re-order) ---
  Map<String, String?> grammarAnswers = {
    "play": null, "help": null, "read": null, "go": null,
    "visit": null, "watch": null, "do": null, "listen to": null,
  };

  // الجملة الأولى
  List<String> s1Available = ["reads", "After school", "Anne", "books."];
  List<String> s1Ordered = [];
  final List<String> s1Correct = ["Anne", "reads", "books.", "After school"];

  // الجملة الثانية
  List<String> s2Available = ["football.", "play", "Tom and Bill", "After school"];
  List<String> s2Ordered = [];
  final List<String> s2Correct = ["Tom and Bill", "play", "football.", "After school"];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _initTts();
    shuffledEmojis = wordToEmoji.values.toList()..shuffle();
  }

  void _initTts() async {
    await _flutterTts.setLanguage("en-US");
    await _flutterTts.setSpeechRate(0.5);
  }

  Future<void> _speak(String text) async {
    await _flutterTts.stop();
    await _flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Unit 5 Homework"),
        backgroundColor: const Color.fromARGB(255, 19, 204, 102),
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.orangeAccent,
          tabs: const [
            Tab(icon: Icon(Icons.link), text: "Matching"),
            Tab(icon: Icon(Icons.abc), text: "Phonics"),
            Tab(icon: Icon(Icons.edit_note), text: "Grammar"),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildMatchingPage(),
          _buildSchedulePage(),
          _buildGrammarPage(),
        ],
      ),
    );
  }

  // --- الصفحة الأولى: التوصيل ---
  Widget _buildMatchingPage() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.all(10),
      child: Row(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: words.length,
              itemBuilder: (context, index) {
                String word = words[index];
                bool isMatched = completedMatches.containsKey(word);
                bool isSelected = selectedWord == word;
                return GestureDetector(
                  onTap: isMatched ? null : () {
                    setState(() => selectedWord = word);
                    _speak(word);
                  },
                  child: Container(
                    height: 45,
                    margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 4),
                    decoration: BoxDecoration(
                      color: isMatched ? Colors.grey.shade100 : (isSelected ? Colors.blue.shade50 : Colors.white),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: isSelected ? Colors.blue : Colors.grey.shade300),
                    ),
                    child: Center(child: Text(word, textAlign: TextAlign.center, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold))),
                  ),
                );
              },
            ),
          ),
          const Icon(Icons.compare_arrows, color: Colors.grey),
          Expanded(
            child: ListView.builder(
              itemCount: shuffledEmojis.length,
              itemBuilder: (context, index) {
                String emoji = shuffledEmojis[index];
                String correctWord = wordToEmoji.entries.firstWhere((e) => e.value == emoji).key;
                bool isMatched = completedMatches.containsValue(emoji);
                return GestureDetector(
                  onTap: isMatched ? null : () {
                    if (selectedWord == correctWord) {
                      setState(() { completedMatches[selectedWord!] = emoji; selectedWord = null; });
                      _speak("Excellent!");
                    } else if (selectedWord != null) {
                      _speak("Try again");
                    }
                  },
                  child: Container(
                    height: 45,
                    margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 4),
                    decoration: BoxDecoration(
                      color: isMatched ? Colors.grey.shade100 : Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: Center(child: Text(emoji, style: const TextStyle(fontSize: 22))),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // --- الصفحة الثانية: الصوتيات والجدول ---
  Widget _buildSchedulePage() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(12),
      child: Column(
        children: [
          const Text("B Write the letters. Say the words.", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const Text("ee and ea", style: TextStyle(fontSize: 18, color: Colors.deepPurple, fontWeight: FontWeight.bold)),
          const SizedBox(height: 15),
          Wrap(
            spacing: 10, runSpacing: 10,
            alignment: WrapAlignment.center,
           children: [
              _buildPhonicsTile("ch", "ee", "se", "cheese"),
              _buildPhonicsTile("co", "ff", "ee", "coffee"),
              _buildPhonicsTile("", "ea", "t", "eat"),
              _buildPhonicsTile("cl", "ea", "n", "clean"),
              _buildPhonicsTile("gr", "ee", "n", "green"),
              _buildPhonicsTile("cl", "ea", "n", "clean"),
              _buildPhonicsTile("t", "ee", "th", "teeth"),
              _buildPhonicsTile("m", "ea", "t", "meat"),
              _buildPhonicsTile("pl", "ea", "se", "please"),
              _buildPhonicsTile("br", "ea", "d", "bread"),
              _buildPhonicsTile("br", "ea", "kfast", "breakfast"),
              _buildPhonicsTile("h", "ea", "d", "head"),
            ],
          ),
          const Divider(height: 40),
          Table(
            border: TableBorder.all(color: Colors.grey.shade300),
            children: [
              TableRow(children: [const Center(child: Text("Days")), ...days.map((d) => Center(child: Text(d, style: const TextStyle(fontSize: 10))))]),
              _buildScheduleRow("Tom"),
              _buildScheduleRow("Anne"),
            ],
          ),
          const SizedBox(height: 20),
          _buildInfoCard("What does Tom do on Friday?", "He listens to cassettes. 📻", Colors.blue),
          _buildInfoCard("What does Anne do on Friday?", "She reads books. 📚", Colors.pink),
        ],
      ),
    );
  }

  // --- الصفحة الثالثة: القواعد والترتيب (نظام الضغط المطور) ---
  Widget _buildGrammarPage() {
    final List<String> pool = ["football", "my mother", "books", "swimming", "friends", "TV", "my homework", "cassettes"];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("B Read and write.", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: Colors.grey.shade50, borderRadius: BorderRadius.circular(10), border: Border.all(color: Colors.grey.shade200)),
            child: Wrap(
              spacing: 8, runSpacing: 8,
              children: pool.where((w) => !grammarAnswers.values.contains(w)).map((word) => ActionChip(
                label: Text(word),
                backgroundColor: Colors.white,
                onPressed: () => _autoAssignWord(word),
              )).toList(),
            ),
          ),
          const SizedBox(height: 15),
          Wrap(
            spacing: 20, runSpacing: 10,
            children: grammarAnswers.entries.map((e) => Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text("${e.key} ", style: const TextStyle(fontWeight: FontWeight.bold)),
                Text(e.value ?? ".......", style: TextStyle(color: e.value != null ? Colors.blue : Colors.grey)),
              ],
            )).toList(),
          ),
          const Divider(height: 40),
          const Text("C Re-order and write.", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 15),
          // استدعاء نظام الترتيب بالضغط
          _buildClickOrderSection(s1Available, s1Ordered, s1Correct),
          const SizedBox(height: 30),
          _buildClickOrderSection(s2Available, s2Ordered, s2Correct),
        ],
      ),
    );
  }

  // منطق توزيع الكلمات التلقائي للتمرين (B)
  void _autoAssignWord(String word) {
    String? verb;
    if (word == "swimming") { verb = "go"; }
    else if (word == "football") { verb = "play"; }
    else if (word == "my mother") { verb = "help"; }
    else if (word == "books") { verb = "read"; }
    else if (word == "friends") { verb = "visit"; }
    else if (word == "TV") { verb = "watch"; }
    else if (word == "my homework") { verb = "do"; }
    else if (word == "cassettes") { verb = "listen to"; }

    if (verb != null) {
      setState(() => grammarAnswers[verb!] = word);
      _speak("$verb $word");
    }
  }

  // --- نظام الترتيب بالضغط (Click to Order) المحدث ---
  Widget _buildClickOrderSection(List<String> available, List<String> ordered, List<String> correct) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          constraints: const BoxConstraints(minHeight: 50),
          width: double.infinity,
          decoration: BoxDecoration(border: Border(bottom: BorderSide(color: Colors.grey.shade300, width: 2))),
          child: Wrap(
            spacing: 8,
            children: ordered.map((w) => Chip(
              label: Text(w, style: const TextStyle(color: Colors.white)),
              backgroundColor: Colors.green,
            )).toList(),
          ),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 10,
          children: available.map((word) => ActionChip(
            label: Text(word),
            backgroundColor: Colors.blue.shade50,
            onPressed: () {
              // التحقق إذا كانت الكلمة المختارة هي الكلمة التالية الصحيحة في الجملة
              if (word == correct[ordered.length]) {
                setState(() {
                  ordered.add(word);
                  available.remove(word);
                });
                _speak(word);
                if (ordered.length == correct.length) {
                  Future.delayed(const Duration(milliseconds: 500), () => _speak(correct.join(" ")));
                }
              } else {
                _speak("Try again");
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Wrong order! Try again."), backgroundColor: Colors.red, duration: Duration(milliseconds: 400))
                );
              }
            },
          )).toList(),
        ),
      ],
    );
  }

  Widget _buildPhonicsTile(String pre, String miss, String suf, String full) {
    bool solved = solvedPhonics.contains(full);
    return InkWell(
      onTap: () { setState(() => solvedPhonics.add(full)); _speak(full); },
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(border: Border.all(color: Colors.grey.shade200), borderRadius: BorderRadius.circular(5)),
        child: RichText(text: TextSpan(style: const TextStyle(color: Colors.black), children: [
          TextSpan(text: pre),
          TextSpan(text: solved ? miss : "..", style: TextStyle(color: solved ? Colors.red : Colors.black, fontWeight: FontWeight.bold)),
          TextSpan(text: suf),
        ])),
      ),
    );
  }

  TableRow _buildScheduleRow(String name) {
    return TableRow(children: [
      Center(child: Text(name, style: const TextStyle(fontWeight: FontWeight.bold))),
      ...scheduleData[name]!.map((a) => Center(child: Text(activityToEmoji[a] ?? ""))),
    ]);
  }

  Widget _buildInfoCard(String q, String a, Color c) {
    return Card(color: c.withOpacity(0.1), child: ListTile(title: Text(q, style: const TextStyle(fontSize: 12)), subtitle: Text(a), onTap: () => _speak(a)));
  }

  @override
  void dispose() {
    _tabController.dispose();
    _flutterTts.stop();
    super.dispose();
  }
}