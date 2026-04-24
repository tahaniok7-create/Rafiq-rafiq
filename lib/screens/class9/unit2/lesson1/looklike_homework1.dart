import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class LookLikeHomework1 extends StatefulWidget {
  const LookLikeHomework1({super.key});

  @override
  State<LookLikeHomework1> createState() => _LookLikeHomework1State();
}

class _LookLikeHomework1State extends State<LookLikeHomework1> {
  final FlutterTts _flutterTts = FlutterTts();
  int? _highlightedIndex;

  // متغيرات القسم D - الصفحة 18
  String? selectedName;
  String? selectedAge;
  String? selectedHeight;
  String? selectedWeight;
  String? selectedEyes;
  String? selectedHair;

  // بناء الجملة الوصفية بناءً على الاختيارات
  String _buildFullDescription() {
    String name = selectedName ?? "..........";
    String age = selectedAge ?? "..........";
    String height = selectedHeight ?? "..........";
    String weight = selectedWeight ?? "..........";
    String eyes = selectedEyes ?? "..........";
    String hair = selectedHair ?? "..........";
    return "My name is $name. I am $age years old. My height is $height cm and my weight is $weight kg. My eyes are $eyes and I have got $hair hair.";
  }

  Future<void> _speak(String text, int index) async {
    setState(() => _highlightedIndex = index);
    await _flutterTts.setLanguage("en-US");
    await _flutterTts.setPitch(1.0);
    await _flutterTts.speak(text);
    _flutterTts.setCompletionHandler(() {
      setState(() => _highlightedIndex = null);
    });
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Unit 2 Workbook", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
          backgroundColor: const Color(0xFF673AB7),
          centerTitle: true,
          bottom: const TabBar(
            indicatorColor: Colors.white,
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            tabs: [
              Tab(text: "Page 18"),
              Tab(text: "Page 19"),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildPage18(),
            _buildPage19(),
          ],
        ),
      ),
    );
  }

  // --- الصفحة 18 ---
  Widget _buildPage18() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionHeader("A. Listen to Bill and Tom. Take notes", "أ. استمع لـ بيل وتوم ودون ملاحظاتك"),
          _buildTableA(),
          const SizedBox(height: 25),
          _sectionHeader("B. Work it out", "ب. أوجد الحل"),
          _buildWorkItOutB(),
          const SizedBox(height: 25),
          _sectionHeader("C. Complete Bill's description of Tom", "ج. أكمل وصف بيل لتوم"),
          _buildDescriptionC(),
          const SizedBox(height: 25),
          _sectionHeader("D. Write about yourself", "د. اكتب عن نفسك"),
          _buildAboutSelfD(),
        ],
      ),
    );
  }

  Widget _sectionHeader(String title, String subtitle) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF673AB7))),
          Text(subtitle, style: const TextStyle(fontSize: 12, color: Colors.grey)),
        ],
      ),
    );
  }

  Widget _buildTableA() {
    final data = [
      {"label": "Name:", "tom": "Tom", "bill": "Bill", "tr": "الاسم"},
      {"label": "Age:", "tom": "14", "bill": "13", "tr": "العمر"},
      {"label": "Height:", "tom": "187 cm", "bill": "160 cm", "tr": "الطول"},
      {"label": "Weight:", "tom": "79 kg", "bill": "55 kg", "tr": "الوزن"},
      {"label": "Eyes:", "tom": "Brown", "bill": "Blue", "tr": "العيون"},
      {"label": "Hair:", "tom": "Short dark", "bill": "Short curly", "tr": "الشعر"},
    ];
    return Container(
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15), border: Border.all(color: Colors.grey.shade200)),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: Colors.grey.shade50, borderRadius: const BorderRadius.vertical(top: Radius.circular(15)), border: Border(bottom: BorderSide(color: Colors.grey.shade200))),
            child: const Row(children: [SizedBox(width: 80), Expanded(child: Text("Tom", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.deepPurple))), Expanded(child: Text("Bill", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.deepPurple)))]),
          ),
          ...data.asMap().entries.map((entry) {
            int idx = entry.key;
            var item = entry.value;
            bool isHigh = _highlightedIndex == idx;
            return InkWell(
              onTap: () => _speak("${item['label']} Tom is ${item['tom']}, Bill is ${item['bill']}", idx),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(color: isHigh ? Colors.deepPurple.withOpacity(0.1) : Colors.transparent, border: Border(bottom: BorderSide(color: Colors.grey.shade100))),
                child: Row(
                  children: [
                    SizedBox(width: 80, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(item['label']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)), Text(item['tr']!, style: const TextStyle(fontSize: 10, color: Colors.blueGrey))])),
                    Expanded(child: Text(item['tom']!, style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold))),
                    Expanded(child: Text(item['bill']!, style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold))),
                  ],
                ),
              ),
            );
          }).toList(),
        ],
      ),
    );
  }

  Widget _buildWorkItOutB() {
    return Column(children: [
      _buildClickableRow("Is Tom tall, very tall, short or very short?", "Very tall", "هل توم طويل، طويل جداً، قصير أم قصير جداً؟", 101), 
      const SizedBox(height: 10), 
      _buildClickableRow("Is he slim or a bit fat?", "Slim", "هل هو نحيف أم سمين قليلاً؟", 102)
    ]);
  }

  Widget _buildClickableRow(String question, String answer, String translation, int index) {
    bool isHigh = _highlightedIndex == index;
    return InkWell(
      onTap: () => _speak("$question $answer", index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: double.infinity,
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(color: isHigh ? Colors.deepPurple.withOpacity(0.05) : Colors.white, borderRadius: BorderRadius.circular(15), border: Border.all(color: isHigh ? Colors.deepPurple : Colors.grey.shade200)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(question, style: const TextStyle(fontWeight: FontWeight.w500)), 
          Text(translation, style: const TextStyle(fontSize: 12, color: Colors.grey, fontStyle: FontStyle.italic)), 
          const SizedBox(height: 4), 
          Text(answer, style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold, decoration: TextDecoration.underline))
        ]),
      ),
    );
  }

  Widget _buildDescriptionC() {
    bool isHigh = _highlightedIndex == 300;
    String fullText = "Tom is 14 years old. He is 187 centimetres and he weighs 79 kilos. He is tall and slim. His eyes are brown and he has got short dark hair.";
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(color: isHigh ? Colors.yellow.shade100 : Colors.white, borderRadius: BorderRadius.circular(15), border: Border.all(color: isHigh ? Colors.orange : Colors.grey.shade200)),
      child: InkWell(
        onTap: () => _speak(fullText, 300),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            RichText(
              text: TextSpan(
                style: const TextStyle(fontSize: 17, color: Colors.black, height: 1.6),
                children: [
                  const TextSpan(text: "Tom is "), _redSpan("14"), const TextSpan(text: " years old. He is "), _redSpan("187"), const TextSpan(text: " centimetres and he weighs "), _redSpan("79 kilos"), const TextSpan(text: ". He is "), _redSpan("tall"), const TextSpan(text: " and "), _redSpan("slim"), const TextSpan(text: ". His eyes are "), _redSpan("brown"), const TextSpan(text: " and he has got "), _redSpan("short dark hair"), const TextSpan(text: "."),
                ],
              ),
            ),
            const Divider(),
            const Text("توم يبلغ من العمر 14 عاماً. طوله 187 سم ووزنه 79 كجم. هو طويل ونحيف. عيناه بنيتان ولديه شعر داكن قصير.", style: TextStyle(fontSize: 13, color: Colors.grey)),
            const Align(alignment: Alignment.centerRight, child: Icon(Icons.volume_up, color: Colors.grey, size: 20)),
          ],
        ),
      ),
    );
  }

  TextSpan _redSpan(String text) => TextSpan(text: text, style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold, decoration: TextDecoration.underline));

  // --- التمرين D المحدث مع القوائم المنسدلة ---
  Widget _buildAboutSelfD() {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(color: Colors.amber.shade50, borderRadius: BorderRadius.circular(15), border: Border.all(color: Colors.amber.shade200)),
      child: Column(
        children: [
          _buildDropdownRow("Name", ["Ahmed", "Ali", "Mohammed", "Omar", "Amer", "Ammar", "Yousef", "Yasser", "Hassan", "Hussein"], selectedName, (v) => setState(() => selectedName = v), "الاسم"),
          _buildDropdownRow("Age", ["12", "13", "14", "15"], selectedAge, (v) => setState(() => selectedAge = v), "العمر"),
          _buildDropdownRow("Height", ["150", "155", "160", "165", "170", "175", "180"], selectedHeight, (v) => setState(() => selectedHeight = v), "الطول"),
          _buildDropdownRow("Weight", ["50", "55", "60", "65", "70", "75", "80"], selectedWeight, (v) => setState(() => selectedWeight = v), "الوزن"),
          _buildDropdownRow("Eyes", ["Black", "Brown", "Blue", "Green"], selectedEyes, (v) => setState(() => selectedEyes = v), "لون العيون"),
          _buildDropdownRow("Hair", ["Black", "Brown", "Blonde"], selectedHair, (v) => setState(() => selectedHair = v), "الشعر"),
          
          const Divider(height: 30),
          
          const Text("Your Description (Click to Speak):", style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.blueGrey)),
          const SizedBox(height: 10),
          
          InkWell(
            onTap: () => _speak(_buildFullDescription(), 400),
            child: Container(
              padding: const EdgeInsets.all(12),
              width: double.infinity,
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10), border: Border.all(color: Colors.red.shade200)),
              child: Text(
                _buildFullDescription(),
                style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 15),
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDropdownRow(String label, List<String> items, String? currentVal, ValueChanged<String?> onChanged, String translation) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Expanded(child: Text("$label ($translation):", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13))),
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8), border: Border.all(color: Colors.grey.shade300)),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: currentVal,
                  isExpanded: true,
                  hint: const Text("Select", style: TextStyle(fontSize: 12)),
                  items: items.map((v) => DropdownMenuItem(value: v, child: Text(v, style: const TextStyle(fontSize: 13)))).toList(),
                  onChanged: onChanged,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // --- الصفحة 19 ---
  Widget _buildPage19() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionHeader("A. Write questions", "أ. اكتب الأسئلة"),
          const Text("Look at Exercise 2.2A and write Bill's questions.", style: TextStyle(fontSize: 13, color: Colors.blueGrey, fontStyle: FontStyle.italic)),
          const SizedBox(height: 15),
          _buildTableQuestionsA(),
          const SizedBox(height: 30),
          _sectionHeader("B. Listen and check", "ب. استمع وتحقق"),
          _buildSimpleActionBox("Press to listen to the correct questions", "اضغط للاستماع إلى الأسئلة الصحيحة", Icons.headphones, 600),
          const SizedBox(height: 30),
          _sectionHeader("C. Find out about someone in the class", "ج. اكتشف معلومات عن شخص ما في الفصل"),
          const Text("Ask the questions and write the answers.", style: TextStyle(fontSize: 13, color: Colors.blueGrey)),
          const SizedBox(height: 10),
          _buildClassInterviewTableC(),
          const SizedBox(height: 30),
          _sectionHeader("D. Use the answers to describe the Pupil", "د. استخدم الإجابات لوصف التلميذ"),
          _buildWritingLinesD(),
        ],
      ),
    );
  }

  Widget _buildTableQuestionsA() {
    final qa = [
      {"q": "1. How old is he?", "a": "He is 14 years old."},
      {"q": "2. How tall is he?", "a": "He is 187 cm tall."},
      {"q": "3. How much does he weigh?", "a": "He weighs 79 kilos."},
      {"q": "4. What color are his eyes?", "a": "His eyes are brown."},
      {"q": "5. What is his hair like?", "a": "He has short dark hair."},
    ];
    return Container(
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.grey.shade200)),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            color: Colors.deepPurple.withOpacity(0.05),
            child: const Row(children: [Expanded(child: Text("Questions", style: TextStyle(fontWeight: FontWeight.bold))), Expanded(child: Text("Answers", style: TextStyle(fontWeight: FontWeight.bold)))]),
          ),
          ...qa.asMap().entries.map((e) {
            return InkWell(
              onTap: () => _speak("${e.value['q']} ${e.value['a']}", 700 + e.key),
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(border: Border(top: BorderSide(color: Colors.grey.shade100))),
                child: Row(
                  children: [
                    Expanded(child: Text(e.value['q']!, style: const TextStyle(color: Colors.red, fontWeight: FontWeight.w500))),
                    Expanded(child: Text(e.value['a']!, style: const TextStyle(color: Colors.blueGrey))),
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildSimpleActionBox(String text, String tr, IconData icon, int index) {
    return InkWell(
      onTap: () => _speak("How old is he? How tall is he? How much does he weigh? What color are his eyes? What is his hair like?", index),
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.deepPurple.shade100)),
        child: Row(children: [Icon(icon, color: Colors.deepPurple), const SizedBox(width: 15), Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(text, style: const TextStyle(fontWeight: FontWeight.bold)), Text(tr, style: const TextStyle(fontSize: 12, color: Colors.grey))])]),
      ),
    );
  }

  Widget _buildClassInterviewTableC() {
    final List<Map<String, String>> classData = [
      {"q": "1. What's your name?", "a": "My name is Fouad."},
      {"q": "2. How old are you?", "a": "I am 15 years old."},
      {"q": "3. How tall are you?", "a": "I am 160 cm tall."},
      {"q": "4. What color are your eyes?", "a": "My eyes are black."},
      {"q": "5. What is your hair like?", "a": "I have short curly hair."},
    ];
    return Table(
      border: TableBorder.all(color: Colors.grey.shade300),
      columnWidths: const {0: FlexColumnWidth(1.2), 1: FlexColumnWidth(1)},
      children: [
        TableRow(
          decoration: BoxDecoration(color: Colors.grey.shade100),
          children: const [
            Padding(padding: EdgeInsets.all(8), child: Text("Question", style: TextStyle(fontWeight: FontWeight.bold))),
            Padding(padding: EdgeInsets.all(8), child: Text("Pupil's Answer", style: TextStyle(fontWeight: FontWeight.bold))),
          ],
        ),
        ...classData.asMap().entries.map((entry) {
          int idx = entry.key;
          var item = entry.value;
          return TableRow(
            children: [
              InkWell(
                onTap: () => _speak("${item['q']} ${item['a']}", 800 + idx),
                child: Padding(padding: const EdgeInsets.all(12), child: Text(item['q']!, style: const TextStyle(color: Colors.black, fontSize: 13))),
              ),
              Padding(padding: const EdgeInsets.all(12), child: Text(item['a']!, style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 13))),
            ],
          );
        }),
      ],
    );
  }

  Widget _buildWritingLinesD() {
    final List<Map<String, String>> descriptions = [
      {"en": "His name is Fouad.", "ar": "اسمه فؤاد."},
      {"en": "He is 15 years old.", "ar": "عمره 15 عاماً."},
      {"en": "He is 160 centimetres tall.", "ar": "طوله 160 سنتيمتراً."},
      {"en": "His eyes are black.", "ar": "عيناه سوداوان."},
      {"en": "He has got short curly hair.", "ar": "لديه شعر قصير ومجعد."},
      {"en": "He is a good student.", "ar": "هو طالب جيد."},
    ];

    return Column(
      children: descriptions.asMap().entries.map((entry) {
        int idx = entry.key;
        return InkWell(
          onTap: () => _speak(entry.value['en']!, 900 + idx),
          child: Container(
            margin: const EdgeInsets.only(bottom: 12),
            width: double.infinity,
            decoration: BoxDecoration(border: Border(bottom: BorderSide(color: Colors.grey.shade300))),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(entry.value['en']!, style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 15)),
                Text(entry.value['ar']!, style: TextStyle(color: Colors.grey.shade400, fontSize: 11, fontStyle: FontStyle.italic)),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}