import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class AmnaExamScreen extends StatefulWidget {
  const AmnaExamScreen({super.key});

  @override
  State<AmnaExamScreen> createState() => _AmnaExamScreenState();
}

class _AmnaExamScreenState extends State<AmnaExamScreen> {
  final FlutterTts _flutterTts = FlutterTts();
  String _currentWord = "";
  
  // لتبديل حالة ظهور الحروف الناقصة عند الضغط
  bool _showSeven = false;
  bool _showBakery = false;
  bool _showSofa = false;

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setPitch(1.0);
    _flutterTts.setProgressHandler((text, start, end, word) {
      setState(() => _currentWord = word);
    });
    _flutterTts.setCompletionHandler(() => setState(() => _currentWord = ""));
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
        title: const Text("نموذج اختبار: آمنة", style: TextStyle(color: Colors.black, fontSize: 18)),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.volume_up, color: Colors.blue),
            onPressed: () => _speak("English Exam for Class 7."),
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12.0),
        child: Container(
          decoration: BoxDecoration(border: Border.all(color: Colors.black, width: 1.5)),
          child: Column(
            children: [
              _buildTopBar(),
              _buildQ1(),
              _buildQ2(), // المحادثة الكاملة
              _buildQ3(), // الإيموجيات والحروف التفاعلية
              _buildQ4(),
              _buildQ5(), // جدول القواعد والترتيب
              _buildFooter(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTopBar() {
    return Container(
      padding: const EdgeInsets.all(8),
      color: Colors.grey[100],
      child: const Column(
        children: [
          Text("اختبار نهاية الفصل الدراسي الاول - الصف السابع", 
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
          Divider(color: Colors.black),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Text("Subject: English", style: TextStyle(fontSize: 11)),
              Text("Time: 1:30", style: TextStyle(fontSize: 11)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildQ1() {
    return _sectionWrapper("Q1", Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _clickableText("Read the text then answer:", "اقرأ النص ثم أجب:"),
        const SizedBox(height: 5),
        _clickableText(
          "This is Amna. She gets up at 7:00 in the morning. She eats breakfast. She goes to school at 8:00. After school, she plays basketball with her friends. In the afternoon, she goes to English class. At night, she does her homework. She goes to sleep at 10:00.",
          "هذه آمنة. تستيقظ في الساعة السابعة صباحاً..."
        ),
        _ansRow("1- When does Amna get up?", "At 7:00.", "متى تستيقظ آمنة؟"),
        _ansRow("2- Does she play basketball?", "Yes, she does.", "هل تلعب كرة السلة؟"),
        _tfLine("A- Amna goes to Math class in the afternoon.", "False", ""),
        _tfLine("B- She goes to sleep at 10:00.", "True", ""),
      ],
    ));
  }

  // Q2: المحادثة مع إضافة ردود B
  Widget _buildQ2() {
    return _sectionWrapper("Q2", Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _clickableText("A: Complete the conversation:", "أكمل المحادثة:"),
        _wordBank("juice - like - food"),
        _dialogueLine("A: What color do you ", "like", "?", "B: I like red."),
        _dialogueLine("A: What's your favourite ", "food", "?", "B: I like meat."),
        _dialogueLine("A: What's your favourite drink?", "", "", "B: juice."),
      ],
    ));
  }

  // Q3: استخدام الإيموجيات والحروف التي تظهر عند الضغط
  Widget _buildQ3() {
    return _sectionWrapper("Q3", Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _clickableText("A: Underline the correct word:", "اختر الكلمة الصحيحة:"),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _emojiOption("🧥", "Jacket", "scarf", true),
            _emojiOption("🛋️", "armchair", "lamp", true),
            _emojiOption("🕌", "bank", "mosque", false),
          ],
        ),
        const Divider(),
        _clickableText("B: Write the missing letter:", "اضغط على الكلمة لإظهار الحرف:"),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _interactiveLetter("Se", "v", "en", () => setState(() => _showSeven = true), _showSeven),
            _interactiveLetter("Bake", "r", "y", () => setState(() => _showBakery = true), _showBakery),
            _interactiveLetter("So", "f", "a", () => setState(() => _showSofa = true), _showSofa),
          ],
        ),
        const Divider(),
        _clickableText("C: Make words:", "كون كلمات:"),
        _ansRow("u-n-s-a-d-y", "Sunday", ""),
        _ansRow("d-s-r-s-e", "dress", ""),
      ],
    ));
  }

  Widget _buildQ4() {
    return _sectionWrapper("Q4", Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _clickableText("Complete the past form:", "أكمل صيغة الماضي:"),
        const SizedBox(height: 8),
        Table(
          border: TableBorder.all(color: Colors.black),
          children: const [
            TableRow(children: [TCell("Present"), TCell("Past")]),
            TableRow(children: [TCell("have"), TCell("had", isAns: true)]),
            TableRow(children: [TCell("visit", isAns: true), TCell("visited")]),
            TableRow(children: [TCell("go"), TCell("went", isAns: true)]),
            TableRow(children: [TCell("see", isAns: true), TCell("saw")]),
          ],
        )
      ],
    ));
  }

  // Q5: جدول القواعد والترتيب
  Widget _buildQ5() {
    return _sectionWrapper("Q5", Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _clickableText("B: Choose the correct answer:", "اختر الإجابة الصحيحة:"),
        const SizedBox(height: 5),
        Table(
          border: TableBorder.all(color: Colors.black),
          columnWidths: const {0: FlexColumnWidth(2), 1: FlexColumnWidth(3)},
          children: [
            _grammarRow("1- She .... TV every day.", "a)watches  b)watching  c)watched", "watches"),
            _grammarRow("2- .... they talking now?", "a)Is  b)Are  c)Am", "Are"),
            _grammarRow("3- I want to ....", "a)goes  b)going  c)go", "go"),
            _grammarRow("4- There is .... pen.", "a)an  b)a  c)some", "a"),
            _grammarRow("5- Let's .... the house.", "a)clean  b)cleaned  c)cleaning", "clean"),
            _grammarRow("6- There are two ....", "a)women  b)womans  c)woman", "women"),
          ],
        ),
        const Divider(),
        _clickableText("A: Re-order the sentences:", "رتب الجملتين:"),
        _ansRow("1- goes / She / shopping / .", "She goes shopping.", ""),
        _ansRow("2- they / Did / come / ?", "Did they come?", ""),
        const Divider(),
        _clickableText("B: Complete the paragraph:", "أكمل الفقرة:"),
        _wordBank("drinking - TV - book"),
        _clickableText(
          "I am at home. My father is reading a (book). My mother is (drinking) tea. My brother is watching (TV).",
          "أنا في المنزل..."
        ),
      ],
    ));
  }

  Widget _buildFooter() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(10),
      child: const Text("Best of Luck", textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.bold)),
    );
  }

  // --- الأدوات البرمجية المساعدة ---

  Widget _sectionWrapper(String title, Widget content) {
    return Container(
      decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: Colors.black))),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(width: 35, padding: const EdgeInsets.all(5), child: Text(title, style: const TextStyle(fontWeight: FontWeight.bold))),
          Container(width: 1, color: Colors.black, height: 120),
          Expanded(child: Padding(padding: const EdgeInsets.all(10), child: content)),
        ],
      ),
    );
  }

  Widget _clickableText(String eng, String arb) {
    return InkWell(
      onTap: () => _speak(eng),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _highlightText(eng),
          if (arb.isNotEmpty) Text(arb, style: TextStyle(color: Colors.grey.shade400, fontSize: 10)),
        ],
      ),
    );
  }

  Widget _highlightText(String text, {bool isAns = false}) {
    if (_currentWord.isEmpty) {
      return Text(text, style: TextStyle(color: isAns ? Colors.red : Colors.black, fontWeight: isAns ? FontWeight.bold : FontWeight.normal));
    }
    return Wrap(
      children: text.split(' ').map((w) {
        bool active = _currentWord.replaceAll(RegExp(r'[^\w]'), "").toLowerCase() == w.replaceAll(RegExp(r'[^\w]'), "").toLowerCase();
        return Text("$w ", style: TextStyle(
          color: active ? Colors.blue : (isAns ? Colors.red : Colors.black),
          // ignore: deprecated_member_use
          backgroundColor: active ? Colors.yellow.withOpacity(0.2) : null,
          fontWeight: active || isAns ? FontWeight.bold : FontWeight.normal,
        ));
      }).toList(),
    );
  }

  Widget _ansRow(String q, String a, String tr) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      if(q.isNotEmpty) _clickableText(q, tr),
      Padding(padding: const EdgeInsets.only(left: 10), child: _highlightText(a, isAns: true)),
      const SizedBox(height: 5),
    ],
  );

  Widget _tfLine(String t, String v, String tr) => Row(children: [
    Expanded(child: _clickableText(t, tr)),
    const Text("("), _highlightText(v, isAns: true), const Text(")"),
  ]);

  Widget _wordBank(String t) => Container(
    padding: const EdgeInsets.all(5), margin: const EdgeInsets.symmetric(vertical: 5),
    decoration: BoxDecoration(border: Border.all(color: Colors.blueGrey), borderRadius: BorderRadius.circular(5)),
    child: Center(child: Text(t, style: const TextStyle(fontWeight: FontWeight.bold))),
  );

  Widget _dialogueLine(String p1, String a, String p2, String response) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(children: [_highlightText(p1), _highlightText(a, isAns: true), _highlightText(p2)]),
      Text(response, style: const TextStyle(color: Colors.blue, fontSize: 11, fontWeight: FontWeight.bold)),
      const SizedBox(height: 8),
    ],
  );

  Widget _emojiOption(String emoji, String c1, String c2, bool first) => Column(
    children: [
      Text(emoji, style: const TextStyle(fontSize: 30)),
      Row(children: [
        _highlightText(c1, isAns: first),
        const Text(" - "),
        _highlightText(c2, isAns: !first),
      ]),
    ],
  );

  Widget _interactiveLetter(String start, String letter, String end, VoidCallback onTap, bool show) => InkWell(
    onTap: onTap,
    child: Column(
      children: [
        Row(mainAxisSize: MainAxisSize.min, children: [
          Text(start),
          Text(show ? letter : "_", style: TextStyle(color: show ? Colors.red : Colors.black, fontWeight: FontWeight.bold)),
          Text(end)
        ]),
        const Text("اضغط هنا", style: TextStyle(fontSize: 8, color: Colors.blue)),
      ],
    ),
  );

  TableRow _grammarRow(String q, String options, String ans) => TableRow(
    children: [
      Padding(padding: const EdgeInsets.all(5), child: Text(q, style: const TextStyle(fontSize: 10))),
      Padding(padding: const EdgeInsets.all(5), child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(options, style: const TextStyle(fontSize: 9, color: Colors.blueGrey)),
          Text("Ans: $ans", style: const TextStyle(fontSize: 9, color: Colors.red, fontWeight: FontWeight.bold)),
        ],
      )),
    ],
  );
}

class TCell extends StatelessWidget {
  final String t; 
  final bool isAns;
  const TCell(this.t, {super.key, this.isAns = false});

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.all(5), 
    child: Text(t, textAlign: TextAlign.center, 
      style: TextStyle(color: isAns ? Colors.red : Colors.black, 
      fontWeight: isAns ? FontWeight.bold : FontWeight.normal, fontSize: 11)));
}