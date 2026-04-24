import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class PresentPastLesson extends StatefulWidget {
  const PresentPastLesson({super.key});

  @override
  State<PresentPastLesson> createState() => _PresentPastLessonState();
}

class _PresentPastLessonState extends State<PresentPastLesson> with SingleTickerProviderStateMixin {
  final FlutterTts flutterTts = FlutterTts();
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _configureTts();
  }

  void _configureTts() async {
    await flutterTts.setLanguage("en-US");
    await flutterTts.setSpeechRate(0.4);
    await flutterTts.setPitch(1.0);
  }

  Future<void> _speak(String text) async {
    await flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Unit 8: Grammar & Verbs", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 2,
        centerTitle: true,
        bottom: TabBar(
          controller: _tabController,
          labelColor: Colors.blueAccent,
          unselectedLabelColor: Colors.grey,
          indicatorColor: Colors.blueAccent,
          tabs: const [
            Tab(icon: Icon(Icons.grid_view_rounded), text: "Verbs List"),
            Tab(icon: Icon(Icons.compare_arrows_rounded), text: "Grammar Rule"),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildVerbsTab(),    // التبويب الأول: كودك الأصلي بدون تغيير
          _buildGrammarTab(),  // التبويب الثاني: الشرح الأكاديمي المقارن
        ],
      ),
    );
  }

  // --- التبويب الأول: كودك الأصلي للأفعال (لم يتغير شيء) ---
  Widget _buildVerbsTab() {
    final List<Map<String, String>> verbData = [
      {"id": "1", "present": "pray", "past": "prayed", "icon": "🙏"},
      {"id": "2", "present": "phone", "past": "phoned", "icon": "📞"},
      {"id": "3", "present": "visit", "past": "visited", "icon": "🏠"},
      {"id": "4", "present": "come", "past": "came", "icon": "🚶‍♀️"},
      {"id": "5", "present": "go", "past": "went", "icon": "🏃‍♂️"},
      {"id": "6", "present": "run", "past": "ran", "icon": "👟"},
      {"id": "7", "present": "drive", "past": "drove", "icon": "🚗"},
      {"id": "8", "present": "read", "past": "read", "icon": "📖"},
      {"id": "9", "present": "buy", "past": "bought", "icon": "🛍️"},
      {"id": "10", "present": "give", "past": "gave", "icon": "🍎"},
      {"id": "11", "present": "see", "past": "saw", "icon": "👁️"},
      {"id": "12", "present": "hear", "past": "heard", "icon": "👂"},
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              childAspectRatio: 0.8,
              crossAxisSpacing: 10,
              mainAxisSpacing: 15,
            ),
            itemCount: verbData.length,
            itemBuilder: (context, index) => _buildVerbCard(verbData[index]),
          ),
          const SizedBox(height: 30),
          _buildAuxiliaryTable(),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  // دالة بناء الكرت (نفس الكود الأصلي)
  Widget _buildVerbCard(Map<String, String> data) {
    return GestureDetector(
      onTap: () => _speak("${data['present']} ... ${data['past']}"),
      child: Column(
        children: [
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black12),
                borderRadius: BorderRadius.circular(8),
                color: const Color(0xFFF8FAFC),
              ),
              child: Center(child: Text(data['icon']!, style: const TextStyle(fontSize: 40))),
            ),
          ),
          const SizedBox(height: 5),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(data['id']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
              const SizedBox(width: 5),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(data['present']!, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500)),
                  Text(data['past']!, style: const TextStyle(fontSize: 13, color: Colors.blueAccent)),
                ],
              ),
            ],
          )
        ],
      ),
    );
  }

  // دالة أفعال المساعدة (نفس الكود الأصلي)
  Widget _buildAuxiliaryTable() {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      alignment: WrapAlignment.center,
      children: [
        _auxBox("13", "am/is", "was"),
        _auxBox("14", "are", "were"),
        _auxBox("15", "have/has", "had"),
        _auxBox("16", "do/does", "did"),
      ],
    );
  }

  Widget _auxBox(String id, String pres, String past) {
    return GestureDetector(
      onTap: () => _speak("$pres ... $past"),
      child: Container(
        width: 80,
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(border: Border.all(color: Colors.black)),
        child: Column(
          children: [
            Align(alignment: Alignment.topLeft, child: Text(id, style: const TextStyle(fontSize: 10))),
            Text(pres, style: const TextStyle(fontWeight: FontWeight.bold)),
            const Divider(color: Colors.black),
            Text(past, style: const TextStyle(color: Colors.blueAccent, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }

  // --- التبويب الثاني: الشرح الأكاديمي المقارن (تصميم جديد) ---
  Widget _buildGrammarTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _grammarHeader("Present Simple vs. Past Simple"),
          const SizedBox(height: 20),
          
          _sectionTitle("1. Definition & Usage | التعريف والاستخدام"),
          _comparisonRow(
            "Present Simple", "Habits and facts.\n(العادات والحقائق الثابتة)",
            "Past Simple", "Completed actions.\n(أحداث بدأت وانتهت تماماً)",
          ),
          
          const SizedBox(height: 25),
          _sectionTitle("2. Keywords | الكلمات الدالة"),
          _comparisonRow(
            "Present", "Every day, Always,\nOften, Usually.",
            "Past", "Yesterday, Last week,\nIn the past, Ago.",
          ),

          const SizedBox(height: 25),
          _sectionTitle("3. Grammar Structure | صياغة القاعدة"),
          _buildStructureTable(),

          const SizedBox(height: 25),
          _sectionTitle("4. Examples | أمثلة تطبيقية"),
          _exampleComparison("I usually drink tea.", "أنا عادةً أشرب الشاي", "I drank tea yesterday.", "شربت الشاي أمس"),
          _exampleComparison("She doesn't cry.", "هي لا تبكي", "She didn't cry.", "هي لم تبكِ"),
          _exampleComparison("Do they play?", "هل يلعبون؟", "Did they play?", "هل لعبوا؟"),
          
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _grammarHeader(String title) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Color(0xFF1E293B), Color(0xFF334155)]),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(title, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
    );
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.blueAccent)),
    );
  }

  Widget _comparisonRow(String title1, String desc1, String title2, String desc2) {
    return Row(
      children: [
        Expanded(child: _infoBox(title1, desc1, Colors.green.shade50)),
        const SizedBox(width: 10),
        Expanded(child: _infoBox(title2, desc2, Colors.orange.shade50)),
      ],
    );
  }

  Widget _infoBox(String title, String desc, Color color) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(8), border: Border.all(color: Colors.black12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
          const Divider(),
          Text(desc, style: const TextStyle(fontSize: 12, color: Colors.black87)),
        ],
      ),
    );
  }

  Widget _buildStructureTable() {
    return Table(
      border: TableBorder.all(color: Colors.grey.shade300, borderRadius: BorderRadius.circular(8)),
      columnWidths: const {0: FlexColumnWidth(1), 1: FlexColumnWidth(1.5), 2: FlexColumnWidth(1.5)},
      children: [
        _tableHeaderRow(["Form", "Present", "Past"]),
        _tableDataRow("Affirmative (الإثبات)", "Verb (+s/es)", "Verb (+ed) / V2"),
        _tableDataRow("Negative (النفي)", "don't / doesn't", "didn't + Verb"),
        _tableDataRow("Question (السؤال)", "Do / Does ...?", "Did ...?"),
      ],
    );
  }

  TableRow _tableHeaderRow(List<String> cells) {
    return TableRow(
      decoration: BoxDecoration(color: Colors.grey.shade100),
      children: cells.map((c) => Padding(padding: const EdgeInsets.all(8), child: Text(c, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)))).toList(),
    );
  }

  TableRow _tableDataRow(String form, String pres, String past) {
    return TableRow(
      children: [
        Padding(padding: const EdgeInsets.all(8), child: Text(form, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500))),
        Padding(padding: const EdgeInsets.all(8), child: Text(pres, style: const TextStyle(fontSize: 11))),
        Padding(padding: const EdgeInsets.all(8), child: Text(past, style: const TextStyle(fontSize: 11))),
      ],
    );
  }

  Widget _exampleComparison(String en1, String ar1, String en2, String ar2) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(border: Border.all(color: Colors.blue.withOpacity(0.1)), borderRadius: BorderRadius.circular(10)),
      child: Column(
        children: [
          _clickableExample(en1, ar1, "Present"),
          const Divider(height: 20),
          _clickableExample(en2, ar2, "Past"),
        ],
      ),
    );
  }

  Widget _clickableExample(String eng, String arb, String label) {
    return InkWell(
      onTap: () => _speak(eng),
      child: Row(
        children: [
          const Icon(Icons.volume_up, size: 16, color: Colors.blueAccent),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RichText(text: TextSpan(style: const TextStyle(color: Colors.black, fontSize: 14), children: [
                  TextSpan(text: "[$label] ", style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.blueGrey)),
                  TextSpan(text: eng, style: const TextStyle(fontWeight: FontWeight.w500)),
                ])),
                Text(arb, style: const TextStyle(color: Colors.black26, fontSize: 12)), // ترجمة باهتة
              ],
            ),
          ),
        ],
      ),
    );
  }
}