import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class MeetHomework6 extends StatefulWidget {
  const MeetHomework6({super.key});

  @override
  State<MeetHomework6> createState() => _MeetHomework6State();
}

class _MeetHomework6State extends State<MeetHomework6> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final FlutterTts flutterTts = FlutterTts();
  final Color primaryColor = const Color(0xFF1976D2);

  int _currentWordIndex = -1;
  String _currentlySpeakingText = "";

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _initTts();
  }

  void _initTts() {
    flutterTts.setLanguage("en-US");
    flutterTts.setSpeechRate(0.4);
    flutterTts.setProgressHandler((String text, int start, int end, String word) {
      setState(() {
        _currentWordIndex = _getWordIndexAtOffset(text, start);
      });
    });
    flutterTts.setCompletionHandler(() {
      setState(() {
        _currentWordIndex = -1;
        _currentlySpeakingText = "";
      });
    });
  }

  int _getWordIndexAtOffset(String text, int offset) {
    if (offset <= 0) return 0;
    return text.substring(0, offset).split(RegExp(r'\s+')).length - 1;
  }

  Future<void> _speak(String text) async {
    setState(() {
      _currentlySpeakingText = text;
      _currentWordIndex = 0;
    });
    await flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Workbook - Unit 2", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: primaryColor,
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.orangeAccent,
          indicatorWeight: 3,
          tabs: const [
            Tab(text: "PAGE 23", icon: Icon(Icons.edit_note)),
            Tab(text: "PAGE 24", icon: Icon(Icons.check_circle_outline)),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildPage23(),
          _buildPage24(),
        ],
      ),
    );
  }

  // دالة التظليل
  Widget _highlightText(String text, {double size = 16, Color color = Colors.black87, bool isBold = false}) {
    List<String> words = text.split(RegExp(r'\s+'));
    bool isSpeaking = _currentlySpeakingText == text;
    return Wrap(
      children: List.generate(words.length, (i) {
        bool active = isSpeaking && _currentWordIndex == i;
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 1),
          decoration: BoxDecoration(
            color: active ? Colors.yellow : Colors.transparent,
            borderRadius: BorderRadius.circular(4),
          ),
          child: Text("${words[i]} ", 
            style: TextStyle(fontSize: size, color: color, fontWeight: isBold || active ? FontWeight.bold : FontWeight.normal)),
        );
      }),
    );
  }

  // محتوى الصفحة 23
  Widget _buildPage23() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionHeader("C. Listen and tick the correct answers.", "استمع وضع علامة صح بجانب الإجابات الصحيحة"),
          _questionCard(1, "The bus leaves at...", "الحافلة تغادر في تمام الساعة...", ["ten to twelve", "twelve minutes to ten", "ten minutes past ten"]),
          _questionCard(2, "It takes...", "تستغرق الرحلة...", ["twenty minutes", "thirty minutes", "forty minutes"], suffix: " to get to the bus station."),
          _questionCard(3, "They need to get to the bus station at...", "يجب أن يصلوا إلى محطة الحافلات في...", ["quarter past nine", "half past nine", "quarter to ten"]),
          _questionCard(4, "Fuad wants to get there at...", "فؤاد يريد الوصول إلى هناك في الساعة...", ["9:00", "9:10", "9:20"]),
          
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 20),
            child: Divider(thickness: 2, color: Colors.blueAccent),
          ),
          
          _sectionHeader("2.8 A. Listen and tick the correct answers.", "2.8 أ. استمع وضع علامة صح بجانب الإجابات الصحيحة"),
          _questionCard(1, "On Saturday, Fuad is meeting...", "في يوم السبت، فؤاد سيقابل...", ["his father", "his mother", "Rashid"]),
          _questionCard(2, "On Sunday, he is playing football at...", "في يوم الأحد، سيلعب كرة القدم في تمام الساعة...", ["quarter to five", "five o'clock", "quarter past five"]),
          _questionCard(3, "On Monday, he is working...", "في يوم الاثنين، سيعمل فؤاد في...", ["at school", "in the garden", "on the farm"]),
          _questionCard(4, "Fuad and Ali have an exam on...", "فؤاد وعلي لديهما امتحان في يوم...", ["Tuesday", "Wednesday", "Thursday"]),
        ],
      ),
    );
  }

  // محتوى الصفحة 24
  Widget _buildPage24() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _questionCard(5, "On Thursday, Fuad is learning how to...", "في يوم الخميس، فؤاد يتعلم كيف...", ["swim", "take photographs", "drive"]),
          _questionCard(6, "On Friday, he is going on a picnic in the...", "في يوم الجمعة، سيذهب في نزهة في...", ["morning", "afternoon", "evening"]),
          
          const SizedBox(height: 30),
          _sectionHeader("2.9 A. Ask and answer. Pupil A", "2.9 أ. اسأل وأجب. الطالب (أ)"),
          _clickableItem("What is Hamad doing on Monday?", "ماذا سيفعل حمد يوم الاثنين؟", isBold: true),
          const SizedBox(height: 15),
          
          _tableSection(),
          
          const SizedBox(height: 25),
          _clickableItem("When can they meet?", "متى يمكنهما المقابلة؟", isBold: true, color: Colors.redAccent),
          const SizedBox(height: 10),
          const TextField(
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              hintText: "Enter the day here...",
              labelText: "Answer",
            ),
          ),
        ],
      ),
    );
  }

  // عناصر واجهة المستخدم المساعدة
  Widget _sectionHeader(String en, String ar) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _clickableItem(en, ar, size: 18, isBold: true, color: primaryColor),
        const SizedBox(height: 15),
      ],
    );
  }

  Widget _questionCard(int num, String qEn, String qAr, List<String> options, {String suffix = ""}) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _clickableItem("$num. $qEn", qAr, isBold: true),
            const SizedBox(height: 10),
            ...options.map((opt) => InkWell(
              onTap: () => _speak("$opt $suffix"),
              child: Row(
                children: [
                  Radio(value: false, groupValue: true, onChanged: (v){}),
                  Expanded(child: _highlightText(opt)),
                ],
              ),
            )),
          ],
        ),
      ),
    );
  }

  Widget _tableSection() {
    return Table(
      border: TableBorder.all(color: Colors.grey.shade400),
      children: [
        TableRow(
          decoration: BoxDecoration(color: Colors.blue.shade100),
          children: [
            _tableCell("Day (اليوم)", isHeader: true),
            _tableCell("Hamad (حمد)", isHeader: true),
            _tableCell("Salman (سلمان)", isHeader: true),
          ],
        ),
        _tableRow("Sat.", "playing football", "nothing"),
        _tableRow("Sun.", "nothing", "going shopping"),
        _tableRow("Mon.", "visiting Rashid", "nothing"),
        _tableRow("Tue.", "nothing", "visiting his father"),
        _tableRow("Wed.", "working in garden", "playing football"),
        _tableRow("Thur.", "driving lesson", "nothing"),
        _tableRow("Fri.", "family picnic", "visiting Ali"),
      ],
    );
  }

  TableRow _tableRow(String day, String hamad, String salman) {
    return TableRow(children: [
      _tableCell(day, clickable: true),
      _tableCell(hamad, clickable: true),
      _tableCell(salman, clickable: true),
    ]);
  }

  Widget _tableCell(String text, {bool isHeader = false, bool clickable = false}) {
    return InkWell(
      onTap: clickable ? () => _speak(text) : null,
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: isHeader 
          ? Text(text, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)) 
          : _highlightText(text, size: 13),
      ),
    );
  }

  Widget _clickableItem(String en, String ar, {double size = 16, bool isBold = false, Color color = Colors.black87}) {
    return InkWell(
      onTap: () => _speak(en),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _highlightText(en, size: size, isBold: isBold, color: color),
          Text(ar, style: const TextStyle(fontSize: 13, color: Colors.grey, fontStyle: FontStyle.italic)),
        ],
      ),
    );
  }
}