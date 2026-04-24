import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class HomeworkPage extends StatefulWidget {
  final Color themeColor;

  const HomeworkPage({super.key, required this.themeColor});

  @override
  State<HomeworkPage> createState() => _HomeworkPageState();
}

class _HomeworkPageState extends State<HomeworkPage> with SingleTickerProviderStateMixin {
  final FlutterTts _tts = FlutterTts();
  late TabController _tabController;
  String _activeKey = "";
  final Set<String> _revealedAnswers = {};

  final List<Map<String, String>> _foodDrinkWords = [
    {"en": "juice", "ar": "عصير", "type": "drink"},
    {"en": "dates", "ar": "تمر", "type": "food"},
    {"en": "chicken", "ar": "دجاج", "type": "food"},
    {"en": "coffee", "ar": "قهوة", "type": "drink"},
    {"en": "tea", "ar": "شاي", "type": "drink"},
    {"en": "lamb", "ar": "لحم", "type": "food"},
    {"en": "milk", "ar": "حليب", "type": "drink"},
    {"en": "eggs", "ar": "بيض", "type": "food"},
    {"en": "water", "ar": "ماء", "type": "drink"},
    {"en": "rice", "ar": "أرز", "type": "food"},
  ];

  final Set<String> _classifiedEnWords = {};

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    _initTts();
  }

  void _initTts() async {
    await _tts.setLanguage("en-US");
    await _tts.setSpeechRate(0.4);
    _tts.setCompletionHandler(() {
      if (mounted) setState(() => _activeKey = "");
    });
  }

  void _speak(String key, String text) async {
    setState(() {
      _revealedAnswers.add(key);
      _activeKey = key;
    });
    await _tts.speak(text);
  }

  @override
  void dispose() {
    _tts.stop();
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Unit 1 - Homework", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: widget.themeColor,
        elevation: 0,
        centerTitle: true,
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          indicatorColor: Colors.white,
          tabs: const [
            Tab(text: "1.1 School & Colors"),
            Tab(text: "1.3 Food & Drink"),
            Tab(text: "1.4 Grammar & Days"),
            Tab(text: "1.5 Time"),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildSchoolPage(),
          _buildFoodPage(),
          _buildGrammarPage(),
          _buildPage15(), 
        ],
      ),
    );
  }

  // --- الصفحة الأولى ---
  Widget _buildSchoolPage() {
    return ListView(
      padding: const EdgeInsets.all(15),
      children: [
        _buildMainTitle("1.1", "A   Make the words."),
        const SizedBox(height: 15),
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          childAspectRatio: 2,
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          children: [
            _buildSchoolToolItem("1", "a  b  g", "bag", Icons.backpack),
            _buildSchoolToolItem("2", "b a e l t", "table", Icons.table_restaurant),
            _buildSchoolToolItem("3", "k e s d", "desk", Icons.desk),
            _buildSchoolToolItem("4", "l p e n i c", "pencil", Icons.edit),
            _buildSchoolToolItem("5", "u b r b e r", "rubber", Icons.auto_fix_high),
            _buildSchoolToolItem("6", "k o b o", "book", Icons.menu_book),
          ],
        ),
        const SizedBox(height: 30),
        _buildMainTitle("", "B   Find the colours."),
        _buildColorFindItem("1", "bryellowgs", "yellow"),
        _buildColorFindItem("2", "adbrownel", "brown"),
        _buildColorFindItem("3", "hrswhitej", "white"),
        _buildColorFindItem("4", "trbluedxc", "blue"),
        _buildColorFindItem("5", "imblacksr", "black"),
        _buildColorFindItem("6", "bkhredlru", "red"),
        _buildColorFindItem("7", "sngreenve", "green"),
      ],
    );
  }

  // --- الصفحة الثانية ---
  Widget _buildFoodPage() {
    return ListView(
      padding: const EdgeInsets.all(15),
      children: [
        _buildMainTitle("1.3", "A   Classify Food and Drink."),
        const SizedBox(height: 15),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(15), border: Border.all(color: widget.themeColor.withOpacity(0.2))),
          child: Wrap(
            spacing: 8, runSpacing: 8, alignment: WrapAlignment.center,
            children: _foodDrinkWords.map((word) {
              bool isUsed = _classifiedEnWords.contains(word['en']);
              return ActionChip(
                backgroundColor: isUsed ? Colors.grey.shade300 : Colors.white,
                label: Text(word['en']!, style: TextStyle(color: isUsed ? Colors.grey : Colors.black, fontWeight: FontWeight.bold)),
                onPressed: isUsed ? null : () {
                  _speak("word_${word['en']}", word['en']!);
                  setState(() => _classifiedEnWords.add(word['en']!));
                },
              );
            }).toList(),
          ),
        ),
        const SizedBox(height: 25),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: _buildCategoryBox("Food", Icons.restaurant, Colors.orange, "food")),
            const SizedBox(width: 12),
            Expanded(child: _buildCategoryBox("Drink", Icons.local_cafe, Colors.blue, "drink")),
          ],
        ),
        const SizedBox(height: 35),
        _buildMainTitle("B", "Read and Answer."),
        _buildInteractiveQ("q1", "Do you like dates?", "Yes, I do.", Icons.face),
        _buildInteractiveQ("q2", "Do you like coffee?", "No, I don't.", Icons.face_retouching_natural),
        const SizedBox(height: 30),
        _buildMainTitle("C", "Make Sentences."),
        _buildSentenceItem("s1", "I like chicken and rice.", "أنا أحب الدجاج والأرز"),
        _buildSentenceItem("s2", "Do you like tea? Yes, I do.", "هل تحب الشاي؟ نعم"),
        _buildSentenceItem("s3", "She doesn't like milk.", "هي لا تحب الحليب"),
        _buildSentenceItem("s4", "We like juice and eggs.", "نحن نحب العصير والبيض"),
      ],
    );
  }

  // --- الصفحة الثالثة ---
  Widget _buildGrammarPage() {
    return ListView(
      padding: const EdgeInsets.all(15),
      children: [
        _buildGrammarTip(),
        const SizedBox(height: 20),
        _buildMainTitle("1.4", "A   Re-order and write."),
        const SizedBox(height: 10),
        _buildReorderItem("g1", "I / you / Do / bananas? / like", "Do you like bananas?"),
        _buildReorderItem("g2", "cheese? / like / Does / she", "Does she like cheese?"),
        _buildReorderItem("g3", "like / Ali and Fatma / Do / fish?", "Do Ali and Fatma like fish?"),
        const SizedBox(height: 30),
        _buildMainTitle("B", "Write 1 - 7 (Days of the week)."),
        const SizedBox(height: 15),
        _buildDaysGrid(),
        const SizedBox(height: 30),
        _buildMainTitle("C", "Read and answer."),
        const SizedBox(height: 10),
        _buildSchoolDaysSection(),
      ],
    );
  }

  // --- الصفحة الرابعة (Time) المحدثة ---
  Widget _buildPage15() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        InkWell(
          onTap: () => _speak("title_15", "Unit 1.5. Ask and answer. When does Tom get up?"),
          child: _buildSectionHeader("1.5", "A   Ask and answer."),
        ),
        const SizedBox(height: 10),
        _buildTimeTable(),
        const SizedBox(height: 20),
        const Divider(),
        InkWell(
          onTap: () => _speak("title_B", "B. Write about Tom and Fatma."),
          child: _buildSectionHeader("B", "Write about Tom & Fatma."),
        ),
        const SizedBox(height: 10),
        _buildTomRoutineExercise(),
        const SizedBox(height: 15),
        _buildFatmaRoutineExercise(),
        const SizedBox(height: 20),
        const Divider(),
        InkWell(
          onTap: () => _speak("title_C", "C. Write about yourself."),
          child: _buildSectionHeader("C", "Write about yourself."),
        ),
        const SizedBox(height: 10),
        _buildYourselfExercise(),
      ],
    );
  }

  // --- الدوال المساعدة (Helpers) ---

  Widget _buildTimeTable() {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Table(
        border: TableBorder.symmetric(inside: BorderSide(color: Colors.grey.shade300)),
        columnWidths: const {0: FlexColumnWidth(1.5), 1: FlexColumnWidth(1), 2: FlexColumnWidth(1)},
        children: [
          TableRow(
            decoration: BoxDecoration(color: widget.themeColor.withOpacity(0.1)),
            children: [
              const Padding(padding: EdgeInsets.all(8), child: Text("Activity", style: TextStyle(fontWeight: FontWeight.bold))),
              Center(child: Padding(padding: const EdgeInsets.all(8), child: Text("Tom", style: TextStyle(fontWeight: FontWeight.bold, color: widget.themeColor)))),
              Center(child: Padding(padding: const EdgeInsets.all(8), child: Text("Fatma", style: TextStyle(fontWeight: FontWeight.bold, color: widget.themeColor)))),
            ],
          ),
          _buildDigitalClockRow("get up", "07:00", "06:00"),
          _buildDigitalClockRow("have breakfast", "07:30", "06:30"),
          _buildDigitalClockRow("go to school", "08:00", "07:00"),
          _buildDigitalClockRow("go home", "13:30", "12:30"),
          _buildDigitalClockRow("go to bed", "20:30", "20:00"),
        ],
      ),
    );
  }

  TableRow _buildDigitalClockRow(String activity, String tomTime, String fatmaTime) {
    return TableRow(children: [
      Padding(padding: const EdgeInsets.all(12), child: Text(activity)),
      _buildDigitalClockButton(tomTime),
      _buildDigitalClockButton(fatmaTime),
    ]);
  }

  Widget _buildDigitalClockButton(String time) {
    bool isRev = _revealedAnswers.contains("time_$time");
    return InkWell(
      onTap: () => _speak("time_$time", time),
      child: Container(
        margin: const EdgeInsets.all(4),
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: isRev ? Colors.red.withOpacity(0.1) : Colors.grey.shade50,
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: isRev ? Colors.red : Colors.grey.shade300),
        ),
        child: Text(time, textAlign: TextAlign.center, style: TextStyle(color: isRev ? Colors.red : Colors.black54, fontWeight: FontWeight.bold, fontSize: 13)),
      ),
    );
  }

  Widget _buildTomRoutineExercise() {
    String story = "Tom gets up at 7:00. He has breakfast at 7:30. He goes to school at 8:00. He goes home at 1:30. He goes to bed at 8:30.";
    bool isRev = _revealedAnswers.contains("tom_story");
    return _buildRoutineBox("Tom's Routine", story, "tom_story", isRev, Colors.blue);
  }

  Widget _buildFatmaRoutineExercise() {
    String story = "Fatma gets up at 6:00. She has breakfast at 6:30. She goes to school at 7:00. She goes home at 12:30. She goes to bed at 8:00.";
    bool isRev = _revealedAnswers.contains("fatma_story");
    return _buildRoutineBox("Fatma's Routine", story, "fatma_story", isRev, Colors.pink);
  }

  Widget _buildRoutineBox(String title, String story, String key, bool isRev, Color color) {
    return InkWell(
      onTap: () => _speak(key, story),
      child: Container(
        padding: const EdgeInsets.all(12),
        width: double.infinity,
        decoration: BoxDecoration(
          color: color.withOpacity(0.05),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: color.withOpacity(0.2)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 12)),
            const SizedBox(height: 5),
            Text(
              isRev ? story : "Click to show and listen to $title...",
              style: TextStyle(
                color: isRev ? Colors.black87 : Colors.grey,
                fontSize: 14,
                height: 1.5,
                fontWeight: isRev ? FontWeight.w500 : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildYourselfExercise() {
    final myData = [
      {"q": "I get up at", "a": "06:30", "key": "my_1"},
      {"q": "I have breakfast at", "a": "07:00", "key": "my_2"},
      {"q": "I go to school at", "a": "07:30", "key": "my_3"},
    ];

    return Column(
      children: myData.map((item) {
        bool isRev = _revealedAnswers.contains(item['key']);
        return InkWell(
          onTap: () => _speak(item['key']!, "${item['q']} ${item['a']}"),
          child: Container(
            margin: const EdgeInsets.only(bottom: 8),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              border: Border.all(color: isRev ? widget.themeColor : Colors.grey.shade300),
              borderRadius: BorderRadius.circular(8),
              color: isRev ? widget.themeColor.withOpacity(0.02) : Colors.transparent,
            ),
            child: Row(
              children: [
                Text("${item['q']} ", style: const TextStyle(fontSize: 14)),
                Text(
                  isRev ? item['a']! : "........",
                  style: TextStyle(
                    color: isRev ? Colors.red : Colors.blue,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const Spacer(),
                Icon(Icons.volume_up, size: 18, color: widget.themeColor.withOpacity(0.5)),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildSectionHeader(String num, String text) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(color: widget.themeColor.withOpacity(0.2), borderRadius: BorderRadius.circular(4)),
          child: Text(num, style: const TextStyle(fontWeight: FontWeight.bold)),
        ),
        const SizedBox(width: 10),
        Text(text, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildMainTitle(String num, String title) {
    return Row(children: [
      if (num.isNotEmpty) Container(padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2), decoration: BoxDecoration(color: Colors.grey.shade200, borderRadius: BorderRadius.circular(4)), child: Text(num, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold))),
      const SizedBox(width: 10),
      Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold))
    ]);
  }

  Widget _buildGrammarTip() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: Colors.blue.shade50, borderRadius: BorderRadius.circular(10), border: Border.all(color: Colors.blue.shade200)),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Present Simple 💡", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue)),
          Text("I / They / We / You  +  Verb (Play)", style: TextStyle(fontSize: 13)),
          Text("He / She / It  +  Verb + s (Plays)", style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Colors.red)),
        ],
      ),
    );
  }

  Widget _buildReorderItem(String key, String scrambled, String answer) {
    bool isRevealed = _revealedAnswers.contains(key);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: InkWell(
        onTap: () => _speak(key, answer),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(scrambled, style: const TextStyle(color: Colors.grey, fontSize: 13)),
            Row(children: [
              Icon(Icons.edit, size: 16, color: widget.themeColor),
              const SizedBox(width: 8),
              Expanded(child: Text(isRevealed ? answer : "..................................", style: TextStyle(color: isRevealed ? Colors.red : Colors.grey.shade300, fontWeight: FontWeight.bold, fontSize: 16))),
              Icon(Icons.volume_up, color: widget.themeColor.withOpacity(0.5)),
            ]),
          ],
        ),
      ),
    );
  }

  Widget _buildDaysGrid() {
    final List<Map<String, dynamic>> days = [
      {"name": "Saturday", "num": "1"}, {"name": "Sunday", "num": "2"}, {"name": "Monday", "num": "3"},
      {"name": "Tuesday", "num": "4"}, {"name": "Wednesday", "num": "5"}, {"name": "Thursday", "num": "6"}, {"name": "Friday", "num": "7"},
    ];
    return Wrap(
      spacing: 10, runSpacing: 10,
      children: days.map((day) {
        bool isRevealed = _revealedAnswers.contains("day_${day['name']}");
        return InkWell(
          onTap: () => _speak("day_${day['name']}", day['name']),
          child: Container(
            width: 110, padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(border: Border.all(color: Colors.grey.shade300), borderRadius: BorderRadius.circular(8)),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(day['name'], style: const TextStyle(fontSize: 12)),
                Container(width: 25, height: 25, alignment: Alignment.center, decoration: BoxDecoration(color: isRevealed ? Colors.red : Colors.grey.shade100, borderRadius: BorderRadius.circular(4)), child: Text(isRevealed ? day['num'] : "", style:  TextStyle(color: isRevealed ? Colors.white : Colors.black, fontWeight: FontWeight.bold))),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildSchoolDaysSection() {
    bool isRevealed = _revealedAnswers.contains("school_days");
    return InkWell(
      onTap: () => _speak("school_days", "I don't come to school on Friday and Saturday"),
      child: Container(
        padding: const EdgeInsets.all(12), width: double.infinity, decoration: BoxDecoration(color: widget.themeColor.withOpacity(0.05), borderRadius: BorderRadius.circular(10)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("I don't come to school on:", style: TextStyle(fontWeight: FontWeight.bold)),
            Text(isRevealed ? "Friday and Saturday" : "__________________________", style: TextStyle(color: isRevealed ? Colors.red : Colors.grey, fontSize: 18, fontWeight: FontWeight.bold)),
            if (isRevealed) const Text("أنا لا آتي إلى المدرسة يومي الجمعة والسبت", style: TextStyle(fontSize: 11, color: Colors.blueGrey)),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryBox(String title, IconData icon, Color color, String type) {
    var items = _foodDrinkWords.where((w) => w['type'] == type && _classifiedEnWords.contains(w['en'])).toList();
    return Container(
      constraints: const BoxConstraints(minHeight: 220),
      decoration: BoxDecoration(color: color.withOpacity(0.05), borderRadius: BorderRadius.circular(15), border: Border.all(color: color, width: 1.5)),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(vertical: 8), width: double.infinity,
            decoration: BoxDecoration(color: color, borderRadius: const BorderRadius.only(topLeft: Radius.circular(13), topRight: Radius.circular(13))),
            child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(icon, color: Colors.white, size: 20), const SizedBox(width: 5), Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold))]),
          ),
          ...items.map((item) => Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            child: Row(children: [const Icon(Icons.check_circle, size: 14, color: Colors.green), const SizedBox(width: 5), Expanded(child: Text(item['en']!, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.red, fontSize: 14))), Text(item['ar']!, style: const TextStyle(fontSize: 10, color: Colors.grey))]),
          )),
        ],
      ),
    );
  }

  Widget _buildSchoolToolItem(String num, String scrambled, String answer, IconData icon) {
    bool isRevealed = _revealedAnswers.contains("tool_$num");
    bool isActive = _activeKey == "tool_$num";
    return Container(
      decoration: BoxDecoration(color: isActive ? widget.themeColor.withOpacity(0.1) : Colors.white, border: Border.all(color: Colors.black, width: 1), borderRadius: BorderRadius.circular(8)),
      child: Stack(
        children: [
          Positioned(top: 2, left: 4, child: Text(num, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold))),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, size: 45, color: isRevealed ? widget.themeColor : Colors.grey.shade700),
                if (isRevealed) Text(answer.toUpperCase(), style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 14)) else Text(scrambled, style: const TextStyle(fontSize: 11, color: Colors.black54)),
                GestureDetector(onTap: () => _speak("tool_$num", answer), child: Icon(isActive ? Icons.stop_circle : Icons.volume_up, size: 22, color: widget.themeColor))
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildColorFindItem(String num, String mixed, String answer) {
    bool isRevealed = _revealedAnswers.contains("col_$num");
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Text("$num. $mixed"),
          const Spacer(),
          if (isRevealed) Text(answer, style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 16)),
          IconButton(icon: Icon(Icons.volume_up, color: widget.themeColor), onPressed: () => _speak("col_$num", answer))
        ],
      ),
    );
  }

  Widget _buildSentenceItem(String key, String eng, String arb) {
    bool isRevealed = _revealedAnswers.contains(key);
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: () => _speak(key, eng),
        child: Row(
          children: [
            Icon(Icons.edit_note, color: widget.themeColor),
            const SizedBox(width: 10),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              isRevealed ? Text(eng, style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 16)) : Text("................................................", style: TextStyle(color: Colors.grey.shade300)),
              Text(arb, style: const TextStyle(fontSize: 11, color: Colors.black54)),
            ])),
            Icon(Icons.volume_up, color: widget.themeColor.withOpacity(0.5), size: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildInteractiveQ(String key, String q, String a, IconData icon) {
    bool isRevealed = _revealedAnswers.contains(key);
    return ListTile(
      leading: Icon(icon, size: 30, color: widget.themeColor),
      title: Text(q),
      subtitle: isRevealed ? Text(a, style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold)) : null,
      trailing: IconButton(icon: const Icon(Icons.volume_up), onPressed: () => _speak(key, "$q $a")),
    );
  }
}