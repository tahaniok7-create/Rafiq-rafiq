import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class ExamsContainerScreen extends StatefulWidget {
  const ExamsContainerScreen({super.key});

  @override
  State<ExamsContainerScreen> createState() => _ExamsContainerScreenState();
}

class _ExamsContainerScreenState extends State<ExamsContainerScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final FlutterTts _flutterTts = FlutterTts();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _flutterTts.setLanguage("en-US");
  }

  Future<void> _speak(String text) async {
    await _flutterTts.stop();
    await _flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("نماذج الاختبارات الموحدة", style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 2,
        bottom: TabBar(
          controller: _tabController,
          labelColor: Colors.blue,
          unselectedLabelColor: Colors.grey,
          tabs: const [
            Tab(text: "نموذج (2) - القطة البنية"),
            Tab(text: "نموذج (3) - الطالب محمد"),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildExamTwo(), // يبقى كما هو دون تغيير
          _buildExamThree(), // التحديث هنا
        ],
      ),
    );
  }

  // --- نموذج رقم 2 (دون أي تغيير) ---
  Widget _buildExamTwo() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _headerSection("1447(2) نموذج - Answer all the following Questions"),
          _sectionTitle("1- Read the passage below and answer the questions:"),
          _passageBox("My sister has got a brown cat. It is two years old. It likes meat, fish and milk. It can hop and can't swim."),
          _qaRow("1- What is the colour of a cat?", "brown"),
          _qaRow("2- How many legs has a cat got?", "4 legs"),
          _qaRow("3- How old is it?", "two years old"),
          _qaRow("4- My sister cat likes", "meat, fish and milk"),
          _trueFalseRow("5- A- My cat can swim.", "No"),
          _trueFalseRow("   B- My cat can hop.", "Yes"),
          const Divider(),
          _sectionTitle("2- Complete the following:"),
          _alphabetGridWithNumbers([
            {"l": "F..f", "n": "9"},
            {"l": "..H..h", "n": "10"},
            {"l": "K..k..", "n": "11"},
            {"l": "M....m", "n": "12"},
            {"l": "Q...q", "n": "13"},
            {"l": "R....r", "n": "14"},
            {"l": "U.....u", "n": "15"},
          ]),
          const Divider(),
          _sectionTitle("3- Circle the best alternatives:"),
          _grammarTable([
            ["1. It is ........ the box.", "on"],
            ["2. ........ is my bicycle.", "That"],
            ["3. I eat ........ orange.", "an"],
            ["4. Amna doesn't ...... her car.", "clean"],
            ["5. ........ name is Ali.", "My"],
            ["6. I ........ play football.", "can"],
            ["7. A bird ........ got hands.", "hasn't"],
            ["8. Amna ........ to school every day.", "goes"],
            ["9. He ........ like banana.", "doesn't"],
            ["10. I ........ 12 years old.", "am"],
          ]),
          const Divider(),
          _sectionTitle("4- Use the given words to complete the following:"),
          _passageBox("Words: [ Here - do - Anything - some - coffee ]"),
          _conversationRow("A: What", "do", "you want?"),
          _conversationRow("B: I want", "some", "water and a cup of"),
          _conversationRow("", "coffee", "."),
          _conversationRow("A:", "Here", "you are. "),
          _conversationRow("", "Anything", "else?"),
          _conversationRow("B: Thank you.", "", ""),
          const Divider(),
          _sectionTitle("5- Make the words:"),
          Wrap(
            alignment: WrapAlignment.spaceAround,
            children: [
              _wordMaker("📏", "lreru", "ruler"),
              _wordMaker("🚲", "kbei", "bike"),
              _wordMaker("🍊", "noraeg", "orange"),
              _wordMaker("🪑", "edsk", "desk"),
            ],
          ),
          const Divider(),
          _sectionTitle("6- A: Re-order the following:"),
          _qaRow("1- touch - I - my toes. - can", "I can touch my toes."),
          _qaRow("2- wants - apple - Fatma - an", "Fatma wants an apple."),
          _sectionTitle("B: Find the colours:"),
          _qaRow("dbbrownmf", "brown"),
          _qaRow("deredcjk", "red"),
        ],
      ),
    );
  }

  // --- تحديث نموذج رقم 3 ليتطابق مع الصورة ---
  Widget _buildExamThree() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _headerSection("نموذج (3) - Answer all the following Questions"),
          
          // السؤال الأول: تحت بعض
          _sectionTitle("1- Read the passage below and answer the questions:"),
          _passageBox("Mohammed is a student. He is 12 years old. He has got two brothers. He likes dates. He can swim. His father is a teacher."),
          _qaRow("1- How old is Mohammed?", "12 years old"),
          _qaRow("2- How many brothers has he got?", "He has got two brothers"),
          _trueFalseRow("3- Mohammed is a teacher.", "No"),
          _trueFalseRow("4- He can swim.", "Yes"),
          _trueFalseRow("5- His father is a student.", "No"),

          const Divider(),

          // السؤال الثاني: إكمال الأحرف الصغيرة
          _sectionTitle("2- Complete the missing small letter:"),
          _alphabetGrid(["D d", "F f", "H h", "M m", "R r", "Q q", "T t", "U u"]),

          const Divider(),

          // السؤال الثالث: تكوين كلمات مع إضافة المسطرة
          _sectionTitle("3- Make the words:"),
          Wrap(
            alignment: WrapAlignment.spaceAround,
            children: [
              _wordMaker("🛋️", "osaf", "sofa"),
              _wordMaker("✋", "danh", "hand"),
              _wordMaker("👧", "lrig", "girl"),
              _wordMaker("📏", "urrel", "ruler"),
            ],
          ),

          const Divider(),

          // السؤال الرابع: المحادثة (نورة وليلى)
          _sectionTitle("4- Complete the conversation using the words in the box:"),
          _passageBox("Words: [ sisters - many - morning - Good - got ]"),
          _conversationRow("Nora: Good", "morning", ", Laila."),
          _conversationRow("Laila:", "Good", "morning, Nora."),
          _conversationRow("Nora: How", "many", "sisters have you got?"),
          _conversationRow("Laila: I have", "got", "three"),
          _conversationRow("", "sisters", "."),

          const Divider(),

          // السؤال الخامس: اختيار من متعدد في جدول (7 أسئلة)
          _sectionTitle("5- Circle the best alternatives:"),
          _grammarTable([
            ["1. The girl ........ got two hats.", "has"],
            ["2. ........ Aisha your sister?", "Is"],
            ["3. I ........ run fast.", "can"],
            ["4. This is ........ apple.", "an"],
            ["5. ........ are my brothers.", "These"],
            ["6. The cat is ........ the box.", "in"],
            ["7. ........ you want juice?", "Do"],
          ]),

          const Divider(),

          // السؤال السادس: ترتيب الجمل
          _sectionTitle("6- Re-order the following:"),
          _qaRow("1- eggs? - he - Does - like", "Does he like eggs?"),
          _qaRow("2- Jana. - name - Her - is", "Her name is Jana."),
        ],
      ),
    );
  }

  // --- الأدوات المساعدة ---
  Widget _alphabetGridWithNumbers(List<Map<String, String>> data) {
    return Wrap(spacing: 5, runSpacing: 5, children: data.map((item) => Column(children: [Container(padding: const EdgeInsets.all(4), decoration: BoxDecoration(border: Border.all(color: Colors.grey)), child: Text(item['l']!, style: const TextStyle(fontSize: 13))), Container(width: 40, alignment: Alignment.center, decoration: BoxDecoration(border: Border.all(color: Colors.black), color: Colors.grey.shade100), child: Text(item['n']!, style: const TextStyle(fontWeight: FontWeight.bold)))] )).toList());
  }

  Widget _grammarTable(List<List<String>> rows) {
    return Table(
      border: TableBorder.all(color: Colors.grey.shade300),
      columnWidths: const {0: FlexColumnWidth(3), 1: FlexColumnWidth(1)},
      children: rows.map((row) => TableRow(
        children: [
          Padding(padding: const EdgeInsets.all(8.0), child: InkWell(onTap: () => _speak(row[0]), child: Text(row[0]))),
          Padding(padding: const EdgeInsets.all(8.0), child: Text(row[1], style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold))),
        ]
      )).toList(),
    );
  }

  Widget _conversationRow(String pre, String ans, String post) {
    return Padding(padding: const EdgeInsets.only(bottom: 4), child: Wrap(children: [if (pre.isNotEmpty) Text("$pre "), Text(ans, style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold, decoration: TextDecoration.underline)), if (post.isNotEmpty) Text(" $post")]));
  }

  Widget _headerSection(String title) {
    return Container(width: double.infinity, padding: const EdgeInsets.all(8), color: Colors.cyan.shade50, child: Text(title, textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.bold)));
  }

  Widget _sectionTitle(String title) {
    return Container(width: double.infinity, padding: const EdgeInsets.symmetric(vertical: 8), child: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.blueGrey, decoration: TextDecoration.underline)));
  }

  Widget _passageBox(String text) {
    return InkWell(onTap: () => _speak(text), child: Container(padding: const EdgeInsets.all(10), margin: const EdgeInsets.symmetric(vertical: 5), decoration: BoxDecoration(border: Border.all(color: Colors.blue.shade100), borderRadius: BorderRadius.circular(8)), child: Text(text, style: const TextStyle(fontSize: 14, height: 1.5))));
  }

  Widget _qaRow(String q, String a) {
    return Padding(padding: const EdgeInsets.symmetric(vertical: 4), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [InkWell(onTap: () => _speak(q), child: Text(q, style: const TextStyle(fontSize: 13))), Padding(padding: const EdgeInsets.only(left: 20), child: Text(a, style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 13)))]));
  }

  Widget _trueFalseRow(String q, String ans) {
    return Row(children: [Expanded(child: InkWell(onTap: () => _speak(q), child: Text(q))), const Text(" ( "), Text(ans, style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold)), const Text(" ) ")]);
  }

  Widget _alphabetGrid(List<String> letters) {
    return Wrap(spacing: 8, children: letters.map((l) => Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(border: Border.all(color: Colors.grey.shade300)), child: Text(l, style: const TextStyle(fontSize: 14)))).toList());
  }

  Widget _wordMaker(String emoji, String scrambled, String correct) {
    return Padding(padding: const EdgeInsets.all(8.0), child: Column(children: [Text(emoji, style: const TextStyle(fontSize: 30)), Text(scrambled, style: const TextStyle(letterSpacing: 4, fontSize: 12)), Text(correct, style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold, decoration: TextDecoration.underline))]));
  }
}