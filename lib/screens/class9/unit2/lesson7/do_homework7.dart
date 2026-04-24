import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class DoHomework7 extends StatefulWidget {
  const DoHomework7({super.key});

  @override
  State<DoHomework7> createState() => _DoHomework7State();
}

class _DoHomework7State extends State<DoHomework7> {
  final FlutterTts flutterTts = FlutterTts();

  Future<void> _speak(String text) async {
    await flutterTts.setLanguage("en-US");
    await flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Column(
            children: [
              Text("Homework - Unit 2 Lesson 7", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              Text("الواجب - الوحدة 2 الدرس 7", style: TextStyle(fontSize: 10, color: Colors.white38)),
            ],
          ),
          backgroundColor: const Color(0xFF673AB7),
          centerTitle: true,
          bottom: const TabBar(
            indicatorColor: Colors.white,
            tabs: [
              Tab(child: Column(children: [Text("Page 26"), Text("صفحة ٢٦", style: TextStyle(fontSize: 8))])),
              Tab(child: Column(children: [Text("Page 27"), Text("صفحة ٢٧", style: TextStyle(fontSize: 8))])),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildPage26(),
            _buildPage27(),
          ],
        ),
      ),
    );
  }

  Widget _buildPage26() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader("2.9   A   Ask and answer. Pupil B", "٢.٩  أ  اسأل وأجب (الطالب ب)"),
          const Text("What is Salman doing on ...?", style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500, fontStyle: FontStyle.italic)),
          const Text("ماذا يفعل سلمان في يوم...؟", style: TextStyle(fontSize: 11, color: Colors.black26)),
          const SizedBox(height: 10),
          _buildTimetableSection(),
          const SizedBox(height: 15),
          _buildQuestionAnswer("When can they meet?", "They can meet on Tuesday and Thursday.", "متى يمكنهما الالتقاء؟", "يمكنهما الالتقاء يومي الثلاثاء والخميس."),
          
          const Divider(height: 40, thickness: 1.5),

          _buildHeader("2.10   Things to do", "٢.١٠ أشياء للقيام بها"),
          const Text("This room in Tom's house is very untidy. What has Tom got to do?", style: TextStyle(fontSize: 14)),
          const Text("هذه الغرفة في منزل توم غير مرتبة. ماذا يجب عليه أن يفعل؟", style: TextStyle(fontSize: 11, color: Colors.black26)),
                                     
          const SizedBox(height: 15),
          _buildInstruction("Tasks Tom has to do: (Click to listen)", "المهام التي يجب على توم فعلها (اضغط للاستماع)"),
          _buildTasksGrid(),

          const Divider(height: 40, thickness: 1.5),

          _buildHeader("2.10   A   Read and talk.", "٢.١٠ أ  اقرأ وتحدث"),
          _buildInteractiveConversationLayout(),
        ],
      ),
    );
  }

  Widget _buildPage27() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader("C   Use these words to complete the sentences.", "ج  استخدم الكلمات لإكمال الجمل"),
          const Center(child: Text("up  -  down  -  away  -  out", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, letterSpacing: 2, color: Colors.grey))),
          const SizedBox(height: 20),
          _buildCompletionSentence("1  Put your books ", "away", ", please.", "ضع كتبك بعيداً من فضلك"),
          _buildCompletionSentence("2  Put your hands ", "up", ", please.", "ارفع يديك للأعلى من فضلك"),
          _buildCompletionSentence("3  Put your pens ", "down", ", please.", "ضع أقلامك للأسفل من فضلك"),
          _buildCompletionSentence("4  Take ", "out", " your Workbooks, please.", "أخرج دفاتر الواجب من فضلك"),
          _buildCompletionSentence("5  Please take that picture ", "down", " and put this one ", "up"),
          const Text("(من فضلك أنزل تلك الصورة وضع هذه الصورة للأعلى)", style: TextStyle(fontSize: 10, color: Colors.black12)),
          
          const Divider(height: 40, thickness: 1.5),
          
          _buildHeader("2.11   A   Answer these questions.", "٢.١١ أ  أجب عن الأسئلة"),
          _buildQuestionAnswer("1. What are the girls going to grow?", "They are going to grow flowers and vegetables.", "ماذا ستزرع الفتيات؟", "سيزرعن الزهور والخضروات."),
          _buildQuestionAnswer("2. Do they know how to make a garden?", "No, they don't.", "هل يعرفن كيف ينشئن حديقة؟", "لا، لا يعرفن."),
          _buildQuestionAnswer("3. How are they going to find out about gardening?", "They are going to find out from a book or the internet.", "كيف سيبحثن عن معلومات البستنة؟", "سيعرفن من كتاب أو الإنترنت."),
        ],
      ),
    );
  }

  Widget _buildHeader(String title, String hint) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: Color(0xFF673AB7))),
          Text(hint, style: const TextStyle(fontSize: 10, color: Colors.black12)),
        ],
      ),
    );
  }

  Widget _buildTimetableSection() {
    return Container(
      decoration: BoxDecoration(border: Border.all(color: Colors.grey.shade300), borderRadius: BorderRadius.circular(8)),
      child: Table(
        border: TableBorder.symmetric(inside: BorderSide(color: Colors.grey.shade300)),
        children: [
          TableRow(children: [
            _tableCell("Day (اليوم)", true),
            _tableCell("Salman (سلمان)", true),
            _tableCell("Hamad (حمد)", true),
          ]),
          _buildTableRow("Sat. (السبت)", "", "playing football"),
          _buildTableRow("Sun. (الأحد)", "", "seeing the doctor"),
          _buildTableRow("Mon. (الاثنين)", "", "seeing the doctor"),
          _buildTableRow("Tue. (الثلاثاء)", "", "seeing the doctor"),
          _buildTableRow("Wed. (الأربعاء)", "", "seeing the doctor"),
          _buildTableRow("Thur. (الخميس)", "", "seeing the doctor"),
          _buildTableRow("Fri. (الجمعة)", "", "seeing the doctor"),
        ],
      ),
    );
  }

  static Widget _tableCell(String text, bool isBold) => Padding(
    padding: const EdgeInsets.all(8), 
    child: Text(text, style: TextStyle(fontWeight: isBold ? FontWeight.bold : FontWeight.normal, fontSize: 10))
  );

  TableRow _buildTableRow(String day, String salman, String hamad) {
    return TableRow(children: [
      Padding(padding: const EdgeInsets.all(8), child: Text(day, style: const TextStyle(fontSize: 10))),
      Padding(padding: const EdgeInsets.all(8), child: Text(salman, style: const TextStyle(color: Colors.blue, fontSize: 10))),
      Padding(padding: const EdgeInsets.all(8), child: Text(hamad, style: const TextStyle(color: Colors.green, fontSize: 10))),
    ]);
  }

  Widget _buildTasksGrid() {
    List<Map<String, String>> tasks = [
      {"en": "wash dishes", "ar": "غسل الأطباق"},
      {"en": "mend chair", "ar": "إصلاح الكرسي"},
      {"en": "water plants", "ar": "سقي النباتات"},
    ];
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: tasks.map((task) => ActionChip(
        label: Column(
          children: [
            Text(task['en']!, style: const TextStyle(fontSize: 11)),
            Text(task['ar']!, style: const TextStyle(fontSize: 8, color: Colors.black26)),
          ],
        ),
        onPressed: () => _speak(task['en']!),
        backgroundColor: Colors.white,
      )).toList(),
    );
  }

  Widget _buildInteractiveConversationLayout() {
    return Column(
      children: [
        _buildConversationStep("Can you...", "wash the dishes, please?", "هل يمكنك غسل الأطباق من فضلك؟"),
        _buildConversationStep("I'm sorry, but", "I've got to do my homework.", "آسف، علي أداء الواجب."),
        const Icon(Icons.arrow_downward, color: Colors.grey, size: 20),
        _buildConversationStep("Response:", "Oh, well. I'll do it myself.", "حسناً، سأفعل ذلك بنفسي."),
      ],
    );
  }

  Widget _buildConversationStep(String prefix, String mainText, String hint) {
    return InkWell(
      onTap: () => _speak(mainText),
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4),
        padding: const EdgeInsets.all(10),
        width: double.infinity,
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8), border: Border.all(color: Colors.black12)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            RichText(
              text: TextSpan(
                style: const TextStyle(color: Colors.black, fontSize: 13),
                children: [
                  TextSpan(text: "$prefix ", style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.grey)),
                  TextSpan(text: mainText, style: const TextStyle(color: Color(0xFF673AB7))),
                ],
              ),
            ),
            Text(hint, style: const TextStyle(fontSize: 9, color: Colors.black12)),
          ],
        ),
      ),
    );
  }

  Widget _buildQuestionAnswer(String question, String answer, String qHint, String aHint) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(question, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
          Text(qHint, style: const TextStyle(fontSize: 10, color: Colors.black12)),
          const SizedBox(height: 4),
          InkWell(
            onTap: () => _speak(answer),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(answer, style: const TextStyle(color: Colors.red, fontSize: 14, fontWeight: FontWeight.bold)),
                Text(aHint, style: const TextStyle(fontSize: 10, color: Colors.black12)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCompletionSentence(String prefix, String answer, String suffix, [String? hint]) {
    return InkWell(
      onTap: () => _speak("$prefix $answer $suffix"),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            RichText(
              text: TextSpan(
                style: const TextStyle(fontSize: 14, color: Colors.black),
                children: [
                  TextSpan(text: prefix),
                  TextSpan(text: answer, style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold, decoration: TextDecoration.underline)),
                  TextSpan(text: suffix),
                ],
              ),
            ),
            if (hint != null) Text(hint, style: const TextStyle(fontSize: 9, color: Colors.black12)),
          ],
        ),
      ),
    );
  }

  Widget _buildInstruction(String text, String hint) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(text, style: const TextStyle(fontSize: 11, color: Colors.grey, fontStyle: FontStyle.italic)),
        Text(hint, style: const TextStyle(fontSize: 9, color: Colors.black12)),
      ],
    );
  }
}