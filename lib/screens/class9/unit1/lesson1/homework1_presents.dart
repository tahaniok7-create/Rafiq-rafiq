import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class Homework1Presents extends StatefulWidget {
  const Homework1Presents({super.key});

  @override
  State<Homework1Presents> createState() => _Homework1PresentsState();
}

class _Homework1PresentsState extends State<Homework1Presents> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final FlutterTts flutterTts = FlutterTts();
  
  String _currentlySpeakingText = "";
  int? _startOffset;
  int? _endOffset;

  // متغيرات لعبة التوصيل
  String? _selectedNumber;
  final Map<String, String> _completedMatches = {};

  @override
  void initState() {
    super.initState();
    // تم التعديل إلى 5 صفحات لاستيعاب الصفحة الجديدة
    _tabController = TabController(length: 5, vsync: this); 
    _initTts();
  }

  void _initTts() async {
    await flutterTts.setLanguage("en-US");
    await flutterTts.setSpeechRate(0.4);

    flutterTts.setProgressHandler((String text, int start, int end, String word) {
      setState(() {
        _currentlySpeakingText = text;
        _startOffset = start;
        _endOffset = end;
      });
    });

    flutterTts.setCompletionHandler(() {
      setState(() {
        _startOffset = null;
        _endOffset = null;
      });
    });
  }

  Future<void> _speak(String text) async {
    await flutterTts.speak(text);
  }

  @override
  void dispose() {
    _tabController.dispose();
    flutterTts.stop();
    super.dispose();
  }

  Widget _highlightedText(String text, {TextStyle? style, Color highlightColor = Colors.red}) {
    if (_startOffset == null || _currentlySpeakingText != text) {
      return Text(text, style: style);
    }

    return RichText(
      text: TextSpan(
        style: style ?? const TextStyle(color: Colors.black, fontSize: 16),
        children: [
          TextSpan(text: text.substring(0, _startOffset)),
          TextSpan(
            text: text.substring(_startOffset!, _endOffset),
            style: TextStyle(
              backgroundColor: highlightColor.withOpacity(0.3), 
              color: highlightColor, 
              fontWeight: FontWeight.bold
            ),
          ),
          TextSpan(text: text.substring(_endOffset!)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Workbook - Unit 1", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 1,
        iconTheme: const IconThemeData(color: Colors.black),
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          labelColor: Colors.blue.shade900,
          indicatorColor: Colors.blue.shade900,
          tabs: const [
            Tab(text: "Page 1"), 
            Tab(text: "Page 2"), 
            Tab(text: "Page 3"),
            Tab(text: "Page 4"),
            Tab(text: "Page 5"), // التبويب الجديد
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildPage1(), 
          _buildPage2(), 
          _buildPage3(),
          _buildPage4(),
          _buildPage5(), // استدعاء الصفحة الخامسة
        ],
      ),
    );
  }

  // --- Page 1 ---
  Widget _buildPage1() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(child: _highlightedText("Unit 1", style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold, fontFamily: 'serif'))),
          const SizedBox(height: 20),
          _sectionHeader("1.1", "A", "Choose presents for your family.", "Choose presents for your family."),
          _buildFamilyTable(),
          const SizedBox(height: 30),
          _sectionHeader("", "B", "Write a conversation.", "Write a conversation."),
          _buildConversationP1(),
          const SizedBox(height: 30),
          _sectionHeader("", "C", "Re-order the words below to make sentences.", "Re-order the words below to make sentences."),
          _reorderItem(1, "jewellery likes Yasmin.", "Yasmin likes jewellery."),
          _reorderItem(2, "doesn't like She reading.", "She doesn't like reading."),
          _reorderItem(3, "plays football My brother on Thursdays.", "My brother plays football on Thursdays."),
          _reorderItem(4, "have got in Yemen shops We very good.", "We have got very good shops in Yemen."),
          _reorderItem(5, "Taha by plane and Amna to London went.", "Taha and Amna went to London by plane."),
          const Align(alignment: Alignment.centerRight, child: Text("1", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18))),
        ],
      ),
    );
  }

  // --- Page 2 ---
  Widget _buildPage2() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionHeader("", "C", "Complete the table.", "Complete the table."),
          const SizedBox(height: 10),
          _buildGrammarTableP2(),
          const SizedBox(height: 30),
          _sectionHeader("1.2", "A", "Language study – count and non-count nouns", "Language study: count and non-count nouns"),
          const SizedBox(height: 10),
          _languageStudyBox(),
          const SizedBox(height: 30),
          _sectionHeader("", "B", "Write phrases. Follow the examples.", "Write phrases. Follow the examples."),
          const SizedBox(height: 10),
          _phrasesExerciseP2(),
          const SizedBox(height: 20),
          const Align(alignment: Alignment.centerRight, child: Text("2", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18))),
        ],
      ),
    );
  }

  // --- Page 3 ---
  Widget _buildPage3() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionHeader("", "C", "Read these shopping conversations aloud.", "Read these shopping conversations aloud."),
          const SizedBox(height: 15),
          _buildShoppingConversations(),
          const SizedBox(height: 30),
          _sectionHeader("", "D", "Now make your own conversations.", "Now make your own conversations. Use these:"),
          const SizedBox(height: 10),
          _buildOwnConversationExercise(),
          const SizedBox(height: 40),
          _sectionHeader("1.3", "A", "Read and draw lines.", "Read and draw lines."),
          const SizedBox(height: 15),
          _buildMatchingExercise(),
          const SizedBox(height: 20),
          const Align(alignment: Alignment.centerRight, child: Text("3", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18))),
        ],
      ),
    );
  }

  // --- Page 4 ---
  Widget _buildPage4() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionHeader("", "B", "Answer these questions. Write the numbers in words.", "Answer these questions. Write the numbers in words."),
          const SizedBox(height: 15),
          _buildNumberQuestions(),
          const SizedBox(height: 40),
          _sectionHeader("", "C", "The present simple tense. Complete these verb tables.", "The present simple tense. Complete these verb tables."),
          const SizedBox(height: 15),
          _buildVerbTable(),
          const SizedBox(height: 10),
          const Text("Note: You use verbs 'do' and 'can' with other verbs.", style: TextStyle(fontStyle: FontStyle.italic, color: Colors.grey, fontSize: 12)),
          const SizedBox(height: 30),
          const Align(alignment: Alignment.centerRight, child: Text("4", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18))),
        ],
      ),
    );
  }

  // --- Page 5 (الجديدة كلياً بناء على الصورة المرفقة) ---
  Widget _buildPage5() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionHeader("D", "Read and complete these statements about Ali.", "", "Read and complete these statements about Ali."),
          const Text("Use the correct parts of these verbs: be, have got, drive, can", style: TextStyle(fontStyle: FontStyle.italic, color: Colors.blueGrey)),
          const SizedBox(height: 20),
          _buildAliTextContent(),
          const SizedBox(height: 40),
          _sectionHeader("E", "Language study – negative statements", "", "Language study: negative statements"),
          _buildNegativeStudySection(),
          const SizedBox(height: 40),
          _sectionHeader("F", "Make the statements about Ali negative.", "", "Make the statements about Ali negative."),
          _buildAliNegativeExercise(),
          const SizedBox(height: 30),
          const Align(alignment: Alignment.centerRight, child: Text("5", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18))),
        ],
      ),
    );
  }

  // مكونات الصفحة الخامسة المساعدة
  Widget _buildAliTextContent() {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(color: Colors.grey.shade50, borderRadius: BorderRadius.circular(10), border: Border.all(color: Colors.black12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InkWell(
            onTap: () => _speak("Ali is nineteen. He has got a car. He drives to work every day. He can speak English very well."),
            child: RichText(
              text: TextSpan(
                style: const TextStyle(color: Colors.black, fontSize: 18, height: 1.8),
                children: [
                  const TextSpan(text: "Ali "),
                  TextSpan(text: "is", style: TextStyle(color: Colors.blue.shade900, fontWeight: FontWeight.bold, decoration: TextDecoration.underline)),
                  const TextSpan(text: " nineteen. He "),
                  TextSpan(text: "has got", style: TextStyle(color: Colors.blue.shade900, fontWeight: FontWeight.bold, decoration: TextDecoration.underline)),
                  const TextSpan(text: " a car. He "),
                  TextSpan(text: "drives", style: TextStyle(color: Colors.blue.shade900, fontWeight: FontWeight.bold, decoration: TextDecoration.underline)),
                  const TextSpan(text: " to work every day. He "),
                  TextSpan(text: "can", style: TextStyle(color: Colors.blue.shade900, fontWeight: FontWeight.bold, decoration: TextDecoration.underline)),
                  const TextSpan(text: " speak English very well."),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNegativeStudySection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _negativeStudyItem("1", "Use not after verbs 'be' and 'can'.", "استخدم not بعد أفعال الكينونة و can.", ["I am not ('m not) angry.", "My sister cannot (can't) swim."]),
        _negativeStudyItem("2", "Use not between 'have' and 'got'.", "استخدم not بين have و got.", ["I have not got (haven't got) a bicycle."]),
        _negativeStudyItem("3", "Use do/does + not before other verbs.", "استخدم do/does + not قبل الأفعال الأخرى.", ["We do not (don't) go to school on Fridays.", "My father does not (doesn't) go to work on Fridays."]),
      ],
    );
  }

  Widget _negativeStudyItem(String num, String eng, String arb, List<String> examples) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [Text("$num  ", style: const TextStyle(fontWeight: FontWeight.bold)), Expanded(child: InkWell(onTap: () => _speak(eng), child: _highlightedText(eng, style: const TextStyle(fontWeight: FontWeight.bold))))]),
          Text(arb, style: TextStyle(color: Colors.grey.shade400, fontSize: 12)),
          ...examples.map((ex) => Padding(padding: const EdgeInsets.only(left: 20, top: 5), child: InkWell(onTap: () => _speak(ex), child: _highlightedText(ex, style: const TextStyle(fontStyle: FontStyle.italic, color: Colors.blueGrey))))),
        ],
      ),
    );
  }

  Widget _buildAliNegativeExercise() {
    final sol = [
      "1. Ali is not nineteen.",
      "2. He hasn't got a car.",
      "3. He doesn't drive to work every day.",
      "4. He cannot speak English very well."
    ];
    return Column(
      children: sol.map((line) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 5),
        child: InkWell(
          onTap: () => _speak(line),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(10),
            decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: Colors.black12))),
            child: _highlightedText(line, style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold, fontFamily: 'serif')),
          ),
        ),
      )).toList(),
    );
  }

  // --- المساعدات (مكررة من كودك لضمان عمل الصفحات السابقة) ---
  Widget _buildNumberQuestions() {
    final questions = [
      {"q": "1. How many days are there in a year?", "a": "Three hundred and sixty-five"},
      {"q": "2. How many pupils are there in your class?", "a": "Twenty-five"},
      {"q": "3. How many pages are there in this book?", "a": "Ninety-six"},
      {"q": "4. How many pages are there in your Pupil's Book?", "a": "Eighty-eight"},
      {"q": "5. How many pieces are there in a chess set?", "a": "Thirty-two"},
      {"q": "6. How many teachers are there in your school?", "a": "Twelve"},
      {"q": "7. What is 175 plus (+) 87?", "a": "Two hundred and sixty-two"},
      {"q": "8. What is 93 plus 45?", "a": "One hundred and thirty-eight"},
    ];
    return Column(
      children: questions.map((item) => Padding(
        padding: const EdgeInsets.only(bottom: 15),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          InkWell(onTap: () => _speak(item['q']!), child: _highlightedText(item['q']!, style: const TextStyle(fontSize: 14))),
          const SizedBox(height: 5),
          InkWell(onTap: () => _speak(item['a']!), child: Container(width: double.infinity, padding: const EdgeInsets.only(bottom: 2), decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: Colors.black12))), child: _highlightedText(item['a']!, style: const TextStyle(color: Colors.blue, fontWeight: FontWeight.bold, fontSize: 15, fontFamily: 'serif')))),
        ]),
      )).toList(),
    );
  }

  Widget _buildVerbTable() {
    return Table(border: TableBorder.all(color: Colors.black26), children: [
      TableRow(decoration: const BoxDecoration(color: Color(0xFFEEEEEE)), children: [_tableHeader(""), _tableHeader("be"), _tableHeader("have got"), _tableHeader("do"), _tableHeader("can"), _tableHeader("walk")]),
      _verbRow("I", "am", "have got", "do", "can", "walk"),
      _verbRow("You", "are", "have got", "do", "can", "walk"),
      _verbRow("He/She/It", "is", "has got", "does", "can", "walks"),
      _verbRow("We", "are", "have got", "do", "can", "walk"),
      _verbRow("They", "are", "have got", "do", "can", "walk"),
    ]);
  }

  TableRow _verbRow(String subj, String be, String have, String doV, String can, String walk) {
    return TableRow(children: [_tableCell(subj, isBold: true), _tableCell(be, color: Colors.blue), _tableCell(have, color: Colors.blue), _tableCell(doV, color: Colors.blue), _tableCell(can, color: Colors.blue), _tableCell(walk, color: Colors.blue)]);
  }

  Widget _buildMatchingExercise() {
    final Map<String, String> numberToWord = {"13": "thirteen", "14": "fourteen", "15": "fifteen", "16": "sixteen", "30": "thirty", "40": "forty", "50": "fifty", "60": "sixty", "70": "seventy", "80": "eighty", "90": "ninety", "100": "one hundred", "21": "twenty-one", "32": "thirty-two", "43": "forty-three", "58": "fifty-eight", "99": "ninety-nine", "110": "one hundred and ten"};
    final List<String> numbers = numberToWord.keys.toList();
    final List<String> fixedWords = numberToWord.values.toList(); 
    return Column(children: [const Text("Match the numbers with words:", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blueGrey)), const SizedBox(height: 15), Row(crossAxisAlignment: CrossAxisAlignment.start, children: [Expanded(child: Column(children: numbers.map((n) { bool isDone = _completedMatches.containsKey(n); bool isSel = _selectedNumber == n; return GestureDetector(onTap: () { _speak(n); setState(() => _selectedNumber = n); }, child: Container(margin: const EdgeInsets.symmetric(vertical: 4), padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: isDone ? Colors.green.withOpacity(0.1) : (isSel ? Colors.blue.withOpacity(0.1) : Colors.white), border: Border.all(color: isDone ? Colors.green : (isSel ? Colors.blue : Colors.grey.shade300)), borderRadius: BorderRadius.circular(8)), child: Center(child: Text(n, style: TextStyle(fontWeight: FontWeight.bold, color: isDone ? Colors.green : Colors.black))))); }).toList())), const SizedBox(width: 20), Expanded(child: Column(children: fixedWords.map((w) { bool isDone = _completedMatches.containsValue(w); return GestureDetector(onTap: () { if (_selectedNumber != null && numberToWord[_selectedNumber] == w) { _speak("Correct!"); setState(() { _completedMatches[_selectedNumber!] = w; _selectedNumber = null; }); } else if (_selectedNumber != null) { _speak("Try again"); } }, child: Container(margin: const EdgeInsets.symmetric(vertical: 4), padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: isDone ? Colors.green.withOpacity(0.1) : Colors.white, border: Border.all(color: isDone ? Colors.green : Colors.grey.shade300), borderRadius: BorderRadius.circular(8)), child: Center(child: Text(w, textAlign: TextAlign.center, style: TextStyle(fontSize: 12, color: isDone ? Colors.green : Colors.black))))); }).toList()))])]);
  }

  Widget _buildShoppingConversations() {
    return Column(children: [_convBox(["A: Can I have some apples, please?", "B: Yes. How many do you want?", "A: Ten, please.", "B: Here you are. That's 1,000 riyals, please.", "A: Here you are.", "B: Thank you. Goodbye.", "A: Goodbye."]), const SizedBox(height: 20), _convBox(["A: I'd like some cheese, please.", "B: How much would you like?", "A: Half a kilo, please.", "B: Here you are. That's 2,500 riyals, please.", "A: Here you are.", "B: Thank you. Goodbye.", "A: Goodbye."])]);
  }

  Widget _convBox(List<String> lines) {
    return Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: Colors.grey.shade50, borderRadius: BorderRadius.circular(8), border: Border.all(color: Colors.grey.shade200)), child: Column(children: lines.map((l) => InkWell(onTap: () => _speak(l), child: Padding(padding: const EdgeInsets.symmetric(vertical: 2), child: Row(children: [Expanded(child: _highlightedText(l, style: const TextStyle(fontSize: 14)))])))).toList()));
  }

  Widget _buildOwnConversationExercise() {
    return Container(padding: const EdgeInsets.all(15), color: Colors.yellow.shade50, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [const Text("Example Solution:", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue)), const SizedBox(height: 10), _convLine(true, "B: I'm sorry. I haven't got any ", "bread."), _convLine(true, "B: Anything else?", ""), _convLine(false, "A: Yes, please. I'd like ", "some rice."), _convLine(false, "A: Or No, thanks. That's all.", "")]));
  }

  Widget _buildGrammarTableP2() {
    return Table(border: TableBorder.all(color: Colors.black26), columnWidths: const {0: FlexColumnWidth(1), 1: FlexColumnWidth(1), 2: FlexColumnWidth(1.2), 3: FlexColumnWidth(1.5)}, children: [TableRow(decoration: const BoxDecoration(color: Color(0xFFEEEEEE)), children: [_tableHeader("Who?\n(Subject)"), _tableHeader("(Verb)"), _tableHeader("What?\n(Object)"), _tableHeader("Where? How? When?\n(Adverbial)")]), _grammarRow("Yasmin", "likes", "jewellery", ""), _grammarRow("She", "doesn't like", "reading", ""), _grammarRow("My brother", "plays", "football", "on Thursdays"), _grammarRow("We", "have got", "very good shops", "in Yemen")]);
  }

  TableRow _grammarRow(String w, String v, String wt, String wh) => TableRow(children: [_tableCell(w), _tableCell(v), _tableCell(wt), _tableCell(wh)]);

  Widget _languageStudyBox() {
    return Container(padding: const EdgeInsets.all(15), decoration: BoxDecoration(border: Border.all(color: Colors.blue.shade100), color: Colors.blue.shade50.withOpacity(0.3), borderRadius: BorderRadius.circular(10)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [_bulletPoint("You can use a/an, some and numbers with count nouns and you can add 's' to them.", "يمكنك استخدام (a/an) و (some) والأرقام مع الأسماء المعدودة."), const Padding(padding: EdgeInsets.only(left: 25, bottom: 10), child: Text("Examples: a book, some books, ten books", style: TextStyle(fontStyle: FontStyle.italic, color: Colors.grey))), _bulletPoint("You cannot use a/an with non-count nouns.", "لا يمكنك استخدام (a/an) مع الأسماء غير المعدودة."), const Padding(padding: EdgeInsets.only(left: 25), child: Text("Examples: some tea, a cup of tea", style: TextStyle(fontStyle: FontStyle.italic, color: Colors.grey)))]));
  }

  Widget _bulletPoint(String t, String tr) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Row(crossAxisAlignment: CrossAxisAlignment.start, children: [const Text("• "), Expanded(child: InkWell(onTap: () => _speak(t), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [_highlightedText(t), Text(tr, style: TextStyle(color: Colors.grey.shade500, fontSize: 12))])))]), const SizedBox(height: 5)]);

  Widget _phrasesExerciseP2() => Column(children: [_phraseRow("1. apple:", "an apple, some apples, ten apples"), _phraseRow("   tomato:", "a tomato, some tomatoes, five tomatoes"), const Divider(), _phraseRow("2. sugar:", "some sugar, half a kilo of sugar"), _phraseRow("   cheese:", "some cheese, a kilo of cheese"), const Divider(), _phraseRow("3. milk:", "some milk, a carton of milk"), _phraseRow("   juice:", "some juice, a glass of juice")]);

  Widget _phraseRow(String l, String s) => Padding(padding: const EdgeInsets.symmetric(vertical: 4), child: InkWell(onTap: () => _speak("$l $s"), child: Row(children: [Text(l, style: const TextStyle(fontWeight: FontWeight.w500)), const SizedBox(width: 10), Expanded(child: _highlightedText(s, style: const TextStyle(color: Colors.blue, fontWeight: FontWeight.bold)))])));

  Widget _sectionHeader(String n, String l, String t, String s) => InkWell(onTap: () => _speak(s), child: Padding(padding: const EdgeInsets.symmetric(vertical: 8), child: Row(children: [if (n.isNotEmpty) Text("$n   ", style: const TextStyle(fontWeight: FontWeight.bold)), if (l.isNotEmpty) Container(padding: const EdgeInsets.symmetric(horizontal: 8), color: Colors.black, child: Text(l, style: const TextStyle(color: Colors.white))), const SizedBox(width: 10), Expanded(child: _highlightedText(t, style: const TextStyle(fontWeight: FontWeight.bold))), const Icon(Icons.volume_up, color: Colors.blue, size: 20)])));

  Widget _buildFamilyTable() => Table(border: TableBorder.all(color: Colors.black12), children: [const TableRow(decoration: BoxDecoration(color: Color(0xFFEEEEEE)), children: [Padding(padding: EdgeInsets.all(8), child: Text("Who?")), Padding(padding: EdgeInsets.all(8), child: Text("Name")), Padding(padding: EdgeInsets.all(8), child: Text("Present")), Padding(padding: EdgeInsets.all(8), child: Text("Why?"))]), _tableRowP1("My Brother", "Ahmed", "Camera", "Photography"), _tableRowP1("My Sister", "Muna", "Watch", "Fashion"), _tableRowP1("My Aunt", "Fatima", "Book", "Reading"), _tableRowP1("My uncle", "Ahmed", "chess", "playing"), _tableRowP1("My cousin", "Ali", "boll", "playing")]);

  TableRow _tableRowP1(String l, String s1, String s2, String s3) => TableRow(children: [InkWell(onTap: () => _speak(l), child: Padding(padding: const EdgeInsets.all(8), child: _highlightedText(l))), _solCell(s1), _solCell(s2), _solCell(s3)]);

  Widget _solCell(String t) => InkWell(onTap: () => _speak(t), child: Padding(padding: const EdgeInsets.all(8), child: _highlightedText(t, style: const TextStyle(color: Colors.blue, fontWeight: FontWeight.bold))));

  Widget _buildConversationP1() => Column(children: [_convLine(false, "What can I buy for ", "my mother?"), _convLine(true, "How old ", "is she?"), _convLine(false, "She's ", "forty-five years old."), _convLine(true, "What ", "does she like?"), _convLine(false, "She likes ", "jewellery."), _convLine(true, "How ", "about this gold ring?"), _convLine(false, "That's ", "a wonderful idea!")]);

  Widget _convLine(bool d, String p, String s) => InkWell(onTap: () => _speak(p + s), child: Padding(padding: const EdgeInsets.symmetric(vertical: 2), child: Row(children: [Icon(d ? Icons.circle : Icons.circle_outlined, size: 10), const SizedBox(width: 10), _highlightedText(p), _highlightedText(s, style: const TextStyle(color: Colors.blue, fontWeight: FontWeight.bold))])));

  Widget _reorderItem(int n, String sc, String so) => Padding(padding: const EdgeInsets.symmetric(vertical: 8), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [InkWell(onTap: () => _speak(sc), child: _highlightedText("$n. $sc", style: const TextStyle(fontStyle: FontStyle.italic, fontSize: 13))), InkWell(onTap: () => _speak(so), child: _highlightedText(so, style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold, fontSize: 14))), const Divider()]));

  static Widget _tableHeader(String t) => Padding(padding: const EdgeInsets.all(8), child: Text(t, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center));
  
  Widget _tableCell(String t, {bool isBold = false, Color? color}) => InkWell(onTap: () => _speak(t), child: Padding(padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 4), child: Center(child: _highlightedText(t, style: TextStyle(fontSize: 12, fontWeight: isBold ? FontWeight.bold : FontWeight.normal, color: color)))));
}