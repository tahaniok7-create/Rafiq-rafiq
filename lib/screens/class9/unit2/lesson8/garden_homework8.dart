import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class GardenHomework8 extends StatefulWidget {
  const GardenHomework8({super.key});

  @override
  State<GardenHomework8> createState() => _GardenHomework8State();
}

class _GardenHomework8State extends State<GardenHomework8> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final FlutterTts _tts = FlutterTts();
  
  final Map<String, bool> _showSolution = {};
  String? _currentlyReading;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _initTts();
  }

  void _initTts() {
    _tts.setLanguage("en-US");
    _tts.setSpeechRate(0.4);
    _tts.setCompletionHandler(() {
      setState(() => _currentlyReading = null);
    });
  }

  Future<void> _speak(String text, String key) async {
    setState(() {
      _currentlyReading = key;
      _showSolution[key] = true;
    });
    await _tts.speak(text);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _tts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Gardening Homework", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.green[800],
        foregroundColor: Colors.white,
        bottom: TabBar(
          controller: _tabController,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          indicatorColor: Colors.orange,
          indicatorWeight: 4,
          tabs: const [
            Tab(text: "Exercise 2.11"),
            Tab(text: "Exercise 2.12"),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildExercise211(),
          _buildExercise212(),
        ],
      ),
    );
  }

  Widget _buildExercise211() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _buildHeader("2.11", "A  Read the text and answer these questions."),
        const SizedBox(height: 15),
        _buildQuestionBox(
          "1", 
          "What are the girls going to grow?", 
          "ماذا ستزرع الفتيات؟", 
          "They are going to grow vegetables and flowers.", 
          "سوف يزرعن الخضروات والزهور",
          "211_q1"
        ),
        _buildQuestionBox(
          "2", 
          "Do they know how to make a garden?", 
          "هل يعرفن كيف ينشئن حديقة؟", 
          "No, they don't.", 
          "لا، لا يعرفن",
          "211_q2"
        ),
        _buildQuestionBox(
          "3", 
          "How are they going to find out about gardening?", 
          "كيف سيعرفن عن البستنة؟", 
          "They are going to read about it.", 
          "سوف يقرأن عنها",
          "211_q3"
        ),
        const SizedBox(height: 30),
        const Divider(thickness: 2),
        _buildHeader("B", "Who is going to bring what? Listen and draw lines."),
        const SizedBox(height: 15),
        _buildMatchingItem("Nadia", "a watering can", "ناديا - مرشة ماء"),
        _buildMatchingItem("Mariam", "a hoe", "مريم - معزقة"),
        _buildMatchingItem("Yasmin", "a spade", "ياسمين - مجرفة"),
        _buildMatchingItem("Aisha", "a fork", "عائشة - شوكة زراعية"),

        const SizedBox(height: 30),
        const Divider(thickness: 2),
        _buildHeader("C", "Use your answers in Exercise B to write sentences."),
        const SizedBox(height: 15),
        _buildQuestionBox("1", "Nadia is going to bring", "نادية ستجلب...", "a watering can.", "مرشة ماء", "211_c1"),
        _buildQuestionBox("2", "Mariam", "مريم...", "is going to bring a hoe.", "ستجلب معزقة", "211_c2"),
        _buildQuestionBox("3", "Yasmin", "ياسمين...", "is going to bring a spade.", "ستجلب مجرفة", "211_c3"),
        _buildQuestionBox("4", "Aisha", "عائشة...", "is going to bring a fork.", "ستجلب شوكة زراعية", "211_c4"),
      ],
    );
  }

  Widget _buildExercise212() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _buildHeader("2.12", "A  Find words that mean the following:"),
        const SizedBox(height: 15),
        _buildVocabLine("1", "the things you need to do a job", "الأشياء التي تحتاجها للقيام بعمل ما", "tools", "أدوات", "212_v1"),
        _buildVocabLine("2", "the ground you grow things in", "الأرض التي تزرع فيها الأشياء", "soil", "تربة", "212_v2"),
        _buildVocabLine("3", "food for plants", "غذاء للنباتات", "fertilizer", "سماد", "212_v3"),
        _buildVocabLine("4", "natural fertilizer", "سماد طبيعي", "manure", "روث/سماد عضوي", "212_v4"),
        _buildVocabLine("5", "the opposite of 'natural'", "عكس كلمة طبيعي", "artificial", "اصطناعي", "212_v5"),
        _buildVocabLine("6", "the things plants grow from", "الأشياء التي تنمو منها النباتات", "seeds", "بذور", "212_v6"),
        _buildVocabLine("7", "things that kill plants", "الأشياء التي تقتل النباتات", "weeds", "أعشاب ضارة", "212_v7"),
        
        const SizedBox(height: 30),
        const Divider(thickness: 2),
        _buildHeader("B", "Answer these questions about the text."),
        const SizedBox(height: 15),
        _buildQuestionBox("1", "Which tools can you use for digging?", "أي الأدوات يمكنك استخدامها للحفر؟", "A spade or a fork.", "مجرفة أو شوكة", "212_q1"),
        _buildQuestionBox("2", "What do fertilizers do?", "ماذا تفعل الأسمدة؟", "They make plants grow well.", "تجعل النباتات تنمو جيداً", "212_q2"),
        _buildQuestionBox("3", "Why do you not use a hose to water seeds?", "لماذا لا تستخدم الخرطوم لسقي البذور؟", "Because it will wash the seeds away.", "لأنه سيجرف البذور بعيداً", "212_q3"),
        _buildQuestionBox("4", "What do you not want to grow in your garden?", "ما الذي لا تريد أن ينمو في حديقتك؟", "Weeds.", "الأعشاب الضارة", "212_q4"),
        _buildQuestionBox("5", "Which tool do you use to get rid of weeds?", "أي أداة تستخدم للتخلص من الأعشاب الضارة؟", "A hoe.", "المعزقة", "212_q5"),
      ],
    );
  }

  Widget _buildHeader(String num, String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
          decoration: BoxDecoration(color: Colors.green[100], borderRadius: BorderRadius.circular(4)),
          child: Text(num, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.green)),
        ),
        const SizedBox(width: 12),
        Expanded(child: Text(text, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 17, color: Colors.black87))),
      ],
    );
  }

  Widget _buildQuestionBox(String num, String eng, String arb, String sol, String solArb, String key) {
    bool isVisible = _showSolution[key] ?? false;
    bool isReading = _currentlyReading == key;

    return GestureDetector(
      onTap: () => _speak("$eng... The answer is: $sol", key),
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: isReading ? Colors.green.withOpacity(0.05) : Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: isReading ? Colors.green : Colors.transparent),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("$num. $eng", style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            Text(arb, style: const TextStyle(color: Colors.black54, fontSize: 13, fontStyle: FontStyle.italic)),
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 10),
              decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: Colors.grey, width: 0.5))),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isVisible ? sol : "",
                    style: const TextStyle(color: Colors.red, fontSize: 18, fontWeight: FontWeight.bold, fontFamily: 'Courgette'),
                  ),
                  if (isVisible)
                    Text(solArb, style: TextStyle(color: Colors.grey[600], fontSize: 12)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildVocabLine(String num, String eng, String arb, String sol, String solArb, String key) {
    bool isVisible = _showSolution[key] ?? false;
    return GestureDetector(
      onTap: () => _speak("$eng. The word is $sol", key),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text("$num. ", style: const TextStyle(fontWeight: FontWeight.bold)),
                Expanded(child: Text(eng, style: const TextStyle(fontSize: 15))),
                const SizedBox(width: 5),
                Container(
                  width: 110,
                  alignment: Alignment.center,
                  decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: Colors.black))),
                  child: Text(
                    isVisible ? sol : "",
                    style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(left: 20),
              child: Row(
                children: [
                  Text(arb, style: const TextStyle(color: Colors.black54, fontSize: 12)),
                  if (isVisible) ...[
                    const Text("  -  ", style: TextStyle(color: Colors.grey)),
                    Text(solArb, style: TextStyle(color: Colors.grey[600], fontSize: 12, fontWeight: FontWeight.bold)),
                  ]
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMatchingItem(String name, String tool, String trans) {
    String key = "match_$name";
    bool isVisible = _showSolution[key] ?? false;
    return GestureDetector(
      onTap: () => _speak("$name is going to bring $tool", key),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
        child: Row(
          children: [
            SizedBox(width: 70, child: Text(name, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600))),
            const Icon(Icons.circle, size: 6, color: Colors.black54),
            Expanded(
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 10),
                height: 2,
                color: isVisible ? Colors.red : Colors.grey[300],
              ),
            ),
            if (isVisible) const Icon(Icons.arrow_forward_ios, size: 12, color: Colors.red),
            const Icon(Icons.circle, size: 6, color: Colors.black54),
            SizedBox(
              width: 140,
              child: Text(
                "  $tool",
                style: TextStyle(fontSize: 16, color: isVisible ? Colors.red : Colors.black, fontWeight: isVisible ? FontWeight.bold : FontWeight.normal),
              ),
            ),
            Text(trans, style: const TextStyle(color: Colors.black45, fontSize: 11)),
          ],
        ),
      ),
    );
  }
}