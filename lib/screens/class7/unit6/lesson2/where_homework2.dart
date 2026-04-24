import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class  WhereHomework2 extends StatefulWidget {
  const  WhereHomework2({super.key});

  @override
  State< WhereHomework2> createState() => _Unit6CombinedScreenState();
}

class _Unit6CombinedScreenState extends State< WhereHomework2> {
  final FlutterTts _flutterTts = FlutterTts();

  // --- بيانات المعمل اللغوي (الصفحة 2) ---
  final List<String> allWords = [
    "reading", "juice", "cheese", "green", "apples", "water", "swimming", "blue",
    "watching TV", "white", "tea", "oranges", "red", "lamb", "visiting friends", "milk"
  ];
  final List<String> colours = [];
  final List<String> food = [];
  final List<String> drink = [];
  final List<String> pastimes = [];
  final Set<String> selectedWords = {};

  // --- بيانات الصفحة الثالثة (6.9) ---
  final List<String> activities = [
    "swimming", "reading", "visiting friends", "playing football",
    "watching TV", "shopping", "listening to cassettes", "coming to school"
  ];
  Map<String, String?> userChoices = {};
  Map<String, String?> friendChoices = {};
  String likedActivity = "_______";
  String dislikedActivity = "_______";

  @override
  void initState() {
    super.initState();
    _initTts();
    for (var activity in activities) {
      userChoices[activity] = null;
      friendChoices[activity] = null;
    }
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.4);
    _flutterTts.setPitch(1.0);
  }

  Future<void> _speak(String text) async {
    await _flutterTts.stop();
    await _flutterTts.speak(text);
  }

  @override
  void dispose() {
    _flutterTts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: const Text("Unit 6 Activities", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
          backgroundColor: Colors.white,
          elevation: 2,
          centerTitle: true,
          bottom: const TabBar(
            labelColor: Colors.blue,
            unselectedLabelColor: Colors.grey,
            indicatorColor: Colors.blue,
            tabs: [
              Tab(icon: Icon(Icons.edit_note), text: "Homework"),
              Tab(icon: Icon(Icons.science), text: "Vocab Lab"),
              Tab(icon: Icon(Icons.person_search), text: "Survey"),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildHomeworkPage(),    // الصفحة 1
            _buildVocabLabPage(),    // الصفحة 2
            _buildSurveyPage(),      // الصفحة 3 الجديدة (6.9)
          ],
        ),
      ),
    );
  }

  // --- الصفحة الأولى: Homework ---
  Widget _buildHomeworkPage() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionHeader("6.2 Look and write", "انظر واكتب الجملة كاملة"),
          _buildWritingTask(1, "He is reading a book.", "He (is) read(ing) a book."),
          _buildWritingTask(2, "She is talking to her mother.", "She (is) talk(ing) to her mother."),
          _buildWritingTask(3, "They are eating apples.", "They (are) eat(ing) apples."),
          _buildWritingTask(4, "They are playing football.", "They (are) play(ing) football."),
          const Divider(height: 50),
          _buildSectionHeader("6.10 A. Read and draw lines", "اقرأ وصل الكلمات"),
          _buildMatchingTask("Ali likes", "shopping."),
          _buildMatchingTask("Salwa likes", "watching TV."),
          _buildMatchingTask("Fuad doesn't like", "washing the car."),
          const Divider(height: 50),
          _buildSectionHeader("B. Re-order and write", "أعد الترتيب واكتب"),
          _buildReorderTask(1, "Ali likes playing football.", "Ali / playing football / likes"),
          _buildReorderTask(2, "Salwa likes watching TV.", "watching TV / likes / Salwa"),
          _buildReorderTask(3, "Fuad doesn't like washing the car.", "doesn't like / Fuad / washing the car"),
        ],
      ),
    );
  }

  // --- الصفحة الثانية: Vocab Lab ---
  Widget _buildVocabLabPage() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(15),
      child: Column(
        children: [
          const Text("Click on words to sort them", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 15),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(border: Border.all(color: Colors.black, width: 1.5), borderRadius: BorderRadius.circular(12)),
            child: Wrap(
              spacing: 10, runSpacing: 10,
              children: allWords.map((word) => _buildWordTile(word)).toList(),
            ),
          ),
          const SizedBox(height: 30),
          GridView.count(
            shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2, mainAxisSpacing: 15, crossAxisSpacing: 15, childAspectRatio: 1.3,
            children: [
              _buildCategoryBox("Colours", Icons.palette_outlined, Colors.purple, colours),
              _buildCategoryBox("Food", Icons.restaurant, Colors.orange, food),
              _buildCategoryBox("Drink", Icons.local_drink, Colors.blue, drink),
              _buildCategoryBox("Pastimes", Icons.sports_soccer, Colors.green, pastimes),
            ],
          ),
        ],
      ),
    );
  }

  // --- الصفحة الثالثة: Survey (6.9) ---
  Widget _buildSurveyPage() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section A Header
          Row(
            children: [
              const Text("6.9", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
              const SizedBox(width: 20),
              const Text("A", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24)),
              const SizedBox(width: 10),
              _buildClickableText("Read and answer.", fontSize: 22, isBold: true),
            ],
          ),
          const SizedBox(height: 20),
          // Question Box
          Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildClickableBox("Do you like", width: 120, height: 80),
                _buildClickableBox("swimming?\nreading?", width: 120, height: 80),
                const SizedBox(width: 10),
                Column(
                  children: [
                    _buildClickableBox("Yes, I do.", width: 120, height: 40),
                    const SizedBox(height: 5),
                    _buildClickableBox("No, I don't.", width: 120, height: 40),
                  ],
                )
              ],
            ),
          ),
          const SizedBox(height: 20),
          Center(child: _buildClickableText("Yes = ✅     No = ❌", fontSize: 18, isBold: true)),
          const SizedBox(height: 10),
          // Survey Table
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                const Expanded(flex: 3, child: SizedBox()),
                Expanded(child: Center(child: _buildClickableText("You", isBold: true))),
                Expanded(child: Center(child: _buildClickableText("Your friend", isBold: true))),
              ],
            ),
          ),
          ...activities.map((activity) => _buildSurveyRow(activity)),
          const SizedBox(height: 30),
          // Section B & C
          _buildClickableText("B  Ask your friend.", fontSize: 20, isBold: true),
          const SizedBox(height: 15),
          _buildClickableText("C  Write.", fontSize: 20, isBold: true),
          const SizedBox(height: 10),
          // Final Sentences
          _buildFinalSentence("I like", likedActivity, ", but"),
          _buildFinalSentence("I don't like", dislikedActivity, ""),
          const SizedBox(height: 10),
          _buildClickableText("My friend __________________________________", fontSize: 18),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildSurveyRow(String activity) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 20),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: InkWell(
              onTap: () => _speak(activity),
              child: Text(activity, style: const TextStyle(fontSize: 18)),
            ),
          ),
          // User Column
          Expanded(child: _buildChoiceDropdown(activity, true)),
          // Friend Column
          Expanded(child: _buildChoiceDropdown(activity, false)),
        ],
      ),
    );
  }

  Widget _buildChoiceDropdown(String activity, bool isUser) {
    return Center(
      child: Container(
        width: 50, height: 40,
        decoration: BoxDecoration(border: Border.all(color: Colors.grey)),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<String>(
            value: isUser ? userChoices[activity] : friendChoices[activity],
            items: ["✅", "❌"].map((String value) {
              return DropdownMenuItem<String>(value: value, child: Text(value));
            }).toList(),
            onChanged: (val) {
              setState(() {
                if (isUser) {
                  userChoices[activity] = val;
                  if (val == "✅") {
                    likedActivity = activity;
                    _speak("I like $activity");
                  } else {
                    dislikedActivity = activity;
                    _speak("I don't like $activity");
                  }
                } else {
                  friendChoices[activity] = val;
                }
              });
            },
          ),
        ),
      ),
    );
  }

  Widget _buildFinalSentence(String prefix, String value, String suffix) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: InkWell(
        onTap: () => _speak("$prefix $value $suffix"),
        child: Row(
          children: [
            Text("$prefix ", style: const TextStyle(fontSize: 18)),
            Text(value, style: const TextStyle(fontSize: 18, color: Colors.blue, fontWeight: FontWeight.bold, decoration: TextDecoration.underline)),
            Text(" $suffix", style: const TextStyle(fontSize: 18)),
          ],
        ),
      ),
    );
  }

  Widget _buildClickableBox(String text, {double? width, double? height}) {
    return InkWell(
      onTap: () => _speak(text),
      child: Container(
        width: width, height: height,
        alignment: Alignment.center,
        decoration: BoxDecoration(border: Border.all(color: Colors.black)),
        child: Text(text, textAlign: TextAlign.center, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
      ),
    );
  }

  Widget _buildClickableText(String text, {double fontSize = 16, bool isBold = false}) {
    return InkWell(
      onTap: () => _speak(text),
      child: Text(text, style: TextStyle(fontSize: fontSize, fontWeight: isBold ? FontWeight.bold : FontWeight.normal)),
    );
  }

  // --- مساعدات التصميم (Section Header, Tasks, etc. من الأكواد السابقة) ---
  Widget _buildSectionHeader(String title, String sub) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.blue)),
      Text(sub, style: TextStyle(fontSize: 14, color: Colors.grey.shade600)),
      const SizedBox(height: 15),
    ]);
  }

  Widget _buildWritingTask(int num, String full, String hint) {
    return InkWell(
      onTap: () => _speak(full),
      child: Container(
        margin: const EdgeInsets.only(bottom: 10), padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(color: Colors.blue.withOpacity(0.05), borderRadius: BorderRadius.circular(10)),
        child: Row(children: [
          CircleAvatar(radius: 12, backgroundColor: Colors.blue, child: Text("$num", style: const TextStyle(color: Colors.white, fontSize: 12))),
          const SizedBox(width: 15),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(hint, style: const TextStyle(color: Colors.grey, fontSize: 13)),
            Text(full, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
          ])),
          const Icon(Icons.volume_up, color: Colors.blue, size: 20),
        ]),
      ),
    );
  }

  Widget _buildMatchingTask(String p1, String p2) {
    return InkWell(
      onTap: () => _speak("$p1 $p2"),
      child: Padding(padding: const EdgeInsets.symmetric(vertical: 8), child: Row(children: [
        const Icon(Icons.check_circle_outline, color: Colors.green, size: 20),
        const SizedBox(width: 10),
        Text(p1, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        const Expanded(child: Center(child: Text(".......", style: TextStyle(color: Colors.grey)))),
        Text(p2, style: const TextStyle(fontSize: 16, color: Colors.blue)),
      ])),
    );
  }

  Widget _buildReorderTask(int num, String correct, String scrambled) {
    return InkWell(
      onTap: () => _speak(correct),
      child: Container(
        margin: const EdgeInsets.only(bottom: 15), padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(border: Border.all(color: Colors.grey.shade300), borderRadius: BorderRadius.circular(12)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(scrambled, style: const TextStyle(color: Colors.redAccent, fontSize: 13, fontStyle: FontStyle.italic)),
          Row(children: [
            Text("$num.", style: const TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(width: 10),
            Expanded(child: Text(correct, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.green))),
            const Icon(Icons.volume_up, color: Colors.green, size: 20),
          ]),
        ]),
      ),
    );
  }

  Widget _buildWordTile(String word) {
    bool isSelected = selectedWords.contains(word);
    return InkWell(
      onTap: () {
        if (isSelected) return;
        _speak(word);
        setState(() {
          selectedWords.add(word);
          if (["green", "blue", "white", "red"].contains(word)) {
            colours.add(word);
          // ignore: curly_braces_in_flow_control_structures
          } else if (["cheese", "apples", "oranges", "lamb"].contains(word)) food.add(word);
          // ignore: curly_braces_in_flow_control_structures
          else if (["juice", "water", "tea", "milk"].contains(word)) drink.add(word);
          // ignore: curly_braces_in_flow_control_structures
          else pastimes.add(word);
        });
      },
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 300), opacity: isSelected ? 0.2 : 1.0,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(color: isSelected ? Colors.grey.shade200 : Colors.white, borderRadius: BorderRadius.circular(8), border: Border.all(color: Colors.grey.shade400)),
          child: Text(word, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500)),
        ),
      ),
    );
  }

  Widget _buildCategoryBox(String title, IconData icon, Color color, List<String> items) {
    return Container(
      decoration: BoxDecoration(color: color.withOpacity(0.05), borderRadius: BorderRadius.circular(15), border: Border.all(color: color.withOpacity(0.3), width: 1.5)),
      child: Column(children: [
        Container(
          padding: const EdgeInsets.symmetric(vertical: 10), width: double.infinity,
          decoration: BoxDecoration(color: color, borderRadius: const BorderRadius.only(topLeft: Radius.circular(13), topRight: Radius.circular(13))),
          child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(icon, color: Colors.white, size: 18), const SizedBox(width: 8), Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold))]),
        ),
        Expanded(child: ListView.builder(padding: const EdgeInsets.all(10), itemCount: items.length, itemBuilder: (context, index) => Text("• ${items[index]}", style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)))),
      ]),
    );
  }
}