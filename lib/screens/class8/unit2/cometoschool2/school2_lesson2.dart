import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class SchoolPageLesson2 extends StatefulWidget {
  const SchoolPageLesson2({super.key});

  @override
  State<SchoolPageLesson2> createState() => _Lesson2SchoolPageState();
}

class _Lesson2SchoolPageState extends State<SchoolPageLesson2> {
  final FlutterTts flutterTts = FlutterTts();
  String activeText = "";
  int _currentWordIndex = -1;
  final String titleText = "How did they come to school yesterday?";
  List<String> titleWords = [];

  @override
  void initState() {
    super.initState();
    titleWords = titleText.split(" ");
    
    flutterTts.setProgressHandler((String text, int start, int end, String word) {
      setState(() {
        _currentWordIndex = titleWords.indexWhere((w) => w.replaceAll(RegExp(r'[?.,]'), '') == word.replaceAll(RegExp(r'[?.,]'), ''));
      });
    });

    flutterTts.setCompletionHandler(() {
      setState(() {
        activeText = "";
        _currentWordIndex = -1;
      });
    });
  }

  Future<void> _speak(String text, {bool isTitle = false}) async {
    await flutterTts.stop();
    setState(() {
      activeText = text;
      if (!isTitle) _currentWordIndex = -1;
    });
    
    await flutterTts.setLanguage("en-US");
    await flutterTts.setSpeechRate(0.4);
    await flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: const Color(0xFFF0F4F8),
        appBar: AppBar(
          title: const Text("Unit 2 - Lesson 2.2", 
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          backgroundColor: Colors.indigoAccent,
          elevation: 4,
          centerTitle: true,
          bottom: const TabBar(
            indicatorColor: Colors.orangeAccent,
            indicatorWeight: 4,
            tabs: [
              Tab(icon: Icon(Icons.school), text: "The Lesson"),
              Tab(icon: Icon(Icons.g_translate), text: "Grammar (Past)"),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildLessonTab(),
            _buildGrammarTab(),
          ],
        ),
      ),
    );
  }

  // --- التبويب الأول: الدرس الأصلي ---
  Widget _buildLessonTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          GestureDetector(
            onTap: () => _speak(titleText, isTitle: true),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: Wrap(
                alignment: WrapAlignment.center,
                spacing: 6,
                children: List.generate(titleWords.length, (index) {
                  return AnimatedDefaultTextStyle(
                    duration: const Duration(milliseconds: 200),
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w900,
                      color: _currentWordIndex == index ? Colors.redAccent : const Color(0xFF2D3748),
                      backgroundColor: _currentWordIndex == index ? Colors.yellowAccent.withOpacity(0.3) : Colors.transparent,
                    ),
                    child: Text(titleWords[index]),
                  );
                }),
              ),
            ),
          ),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2, 
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            childAspectRatio: 1.5, 
            children: [
              _buildGridItem("A", "Yesterday Najeeb came to school by bus.", Icons.directions_bus, Colors.orange),
              _buildGridItem("B", "Aisha didn't come by bus. She walked.", Icons.directions_walk, Colors.pink),
              _buildGridItem("C", "Hassan didn't walk. He ran.", Icons.directions_run, Colors.green),
              _buildGridItem("D", "Fatma didn't run. She came by car.", Icons.directions_car, Colors.blue),
              _buildGridItem("E", "Ali didn't come by car. He came by bicycle.", Icons.directions_bike, Colors.purple),
              _buildGridItem("F", "Jack didn't come to school. He went fishing.", Icons.sailing, Colors.cyan),
            ],
          ),
        ],
      ),
    );
  }

  // --- التبويب الثاني: شرح القاعدة ---
  Widget _buildGrammarTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeaderCard("Simple Past Tense", "زمن الماضي البسيط"),
          
          _buildInfoSection("أولاً: التعريف", 
            "The Simple Past Tense is used to talk about actions that happened and finished in the past.", 
            "الماضي البسيط هو زمن يُستخدم للتعبير عن حدث وقع في الماضي وانتهى.", 
            Icons.info_outline, Colors.blue),

          _buildInfoSection("ثانياً: الاستخدامات", 
            "1️⃣ Actions finished in the past.\n2️⃣ Specific time in the past.\n3️⃣ Series of completed actions.", 
            "1️⃣ حدث وقع وانتهى. 2️⃣ وقت محدد في الماضي. 3️⃣ سلسلة أحداث متتابعة.",
            Icons.history, Colors.orange),

          _buildInfoSection("ثالثاً: الكلمات الدالة (Keywords)", 
            "Yesterday - Last night - Last week - Last month - Ago - In 2020", 
            "كلمات تدل على وقوع الفعل في الماضي",
            Icons.vpn_key, Colors.green),

          const Padding(
            padding: EdgeInsets.symmetric(vertical: 15),
            child: Divider(thickness: 2),
          ),

          const Text("رابعاً: الأمثلة الشاملة (5 Examples)", 
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.indigo)),
          const SizedBox(height: 10),

          _buildComprehensiveExample(1, "I visited my uncle yesterday.", "I didn't visit my uncle yesterday.", "Did you visit your uncle yesterday?", "Yes, I did / No, I didn't."),
          _buildComprehensiveExample(2, "She watched TV last night.", "She didn't watch TV last night.", "Did she watch TV last night?", "Yes, she did / No, she didn't."),
          _buildComprehensiveExample(3, "They played football yesterday.", "They didn't play football yesterday.", "Did they play football yesterday?", "Yes, they did / No, they didn't."),
          _buildComprehensiveExample(4, "We studied English yesterday.", "We didn't study English yesterday.", "Did you study English yesterday?", "Yes, we did / No, we didn't."),
          _buildComprehensiveExample(5, "He cleaned his room yesterday.", "He didn't clean his room yesterday.", "Did he clean his room yesterday?", "Yes, he did / No, he didn't."),

          const SizedBox(height: 20),
          _buildGrammarTable(), // تم استدعاء الدالة هنا
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  // --- دوال بناء الواجهة المساعدة (Widgets) ---

  Widget _buildHeaderCard(String en, String ar) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Colors.indigoAccent, Colors.blueAccent]),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        children: [
          Text(en, style: const TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.bold)),
          Text(ar, style: const TextStyle(color: Colors.white70, fontSize: 18)),
        ],
      ),
    );
  }

  Widget _buildInfoSection(String title, String enContent, String arContent, IconData icon, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color),
              const SizedBox(width: 8),
              Text(title, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: color)),
            ],
          ),
          InkWell(
            onTap: () => _speak(enContent),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              margin: const EdgeInsets.only(top: 8),
              decoration: BoxDecoration(
                color: Colors.white, 
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: color.withOpacity(0.1)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(enContent, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Color(0xFF2D3748))),
                  const SizedBox(height: 5),
                  Text(arContent, style: TextStyle(fontSize: 13, color: Colors.grey.shade500)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildComprehensiveExample(int num, String aff, String neg, String ques, String ans) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(radius: 14, backgroundColor: Colors.indigo, child: Text("$num", style: const TextStyle(color: Colors.white, fontSize: 12))),
          const SizedBox(height: 10),
          _buildInteractiveLine("Affirmative", aff, Colors.green),
          _buildInteractiveLine("Negative", neg, Colors.red),
          _buildInteractiveLine("Question", ques, Colors.blue),
          _buildInteractiveLine("Answer", ans, Colors.orange),
        ],
      ),
    );
  }

  Widget _buildInteractiveLine(String label, String text, Color color) {
    bool isCurrent = activeText == text;
    return GestureDetector(
      onTap: () => _speak(text),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
        margin: const EdgeInsets.symmetric(vertical: 2),
        decoration: BoxDecoration(
          color: isCurrent ? color.withOpacity(0.1) : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            Text("$label: ", style: TextStyle(fontWeight: FontWeight.bold, color: color, fontSize: 13)),
            Expanded(
              child: Text(
                text,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: isCurrent ? FontWeight.bold : FontWeight.normal,
                  color: isCurrent ? color : Colors.black87,
                ),
              ),
            ),
            if (isCurrent) Icon(Icons.volume_up, size: 16, color: color),
          ],
        ),
      ),
    );
  }

  Widget _buildGrammarTable() {
    return Table(
      border: TableBorder.all(color: Colors.grey.shade400),
      columnWidths: const {0: FlexColumnWidth(1), 1: FlexColumnWidth(2)},
      children: const [
        TableRow(decoration: BoxDecoration(color: Colors.indigo), children: [
          Padding(padding: EdgeInsets.all(8), child: Text("النوع", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
          Padding(padding: EdgeInsets.all(8), child: Text("القاعدة", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
        ]),
        TableRow(children: [
          Padding(padding: EdgeInsets.all(8), child: Text("مثبت")),
          Padding(padding: EdgeInsets.all(8), child: Text("Subject + verb (past)")),
        ]),
        TableRow(children: [
          Padding(padding: EdgeInsets.all(8), child: Text("منفي")),
          Padding(padding: EdgeInsets.all(8), child: Text("Subject + did not + verb")),
        ]),
        TableRow(children: [
          Padding(padding: EdgeInsets.all(8), child: Text("سؤال")),
          Padding(padding: EdgeInsets.all(8), child: Text("Did + subject + verb")),
        ]),
      ],
    );
  }

  Widget _buildGridItem(String letter, String text, IconData icon, Color color) {
    bool isPlaying = activeText == text;
    return GestureDetector(
      onTap: () => _speak(text),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        decoration: BoxDecoration(
          color: isPlaying ? color : Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: isPlaying ? color.withOpacity(0.4) : Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
          border: Border.all(color: isPlaying ? Colors.white : Colors.grey.shade200, width: 2),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Column(
            children: [
              Align(
                alignment: Alignment.topLeft,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: isPlaying ? Colors.black26 : color.withOpacity(0.1),
                    borderRadius: const BorderRadius.only(bottomRight: Radius.circular(20)),
                  ),
                  child: Text(letter, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: isPlaying ? Colors.white : color)),
                ),
              ),
              Expanded(child: Icon(icon, size: 40, color: isPlaying ? Colors.white : color.withOpacity(0.8))),
              AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                padding: const EdgeInsets.all(8),
                width: double.infinity,
                decoration: BoxDecoration(color: isPlaying ? Colors.black12 : Colors.grey.shade50),
                child: Text(text, textAlign: TextAlign.center, style: TextStyle(fontSize: 14, color: isPlaying ? Colors.white : Colors.black87, fontWeight: isPlaying ? FontWeight.bold : FontWeight.w500)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}