import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
//import 'package:url_launcher/url_launcher.dart';

class Lesson1Presents extends StatefulWidget {
  const Lesson1Presents({super.key});

  @override
  State<Lesson1Presents> createState() => _Lesson1PresentsState();
}

class _Lesson1PresentsState extends State<Lesson1Presents> {
  final FlutterTts flutterTts = FlutterTts();
  String? currentlyReading;

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    flutterTts.setLanguage("en-US");
    flutterTts.setSpeechRate(0.4);
    flutterTts.setPitch(1.0);
    flutterTts.setCompletionHandler(() {
      setState(() => currentlyReading = null);
    });
  }

  Future<void> _speak(String text) async {
    String cleanText = text;

    // 1. إذا كان النص يحتوي على رموز القاعدة مثل (+) أو (-) أو (?) أو (A)
    // نقوم بإزالتها أولاً لكي لا يحذف الـ split الجملة كاملة
    cleanText = cleanText.replaceAll(RegExp(r'\(\+\)|\(-\)|\(\?\)|\(A\)'), '');

    // 2. إزالة أي ترجمة عربية بين الأقواس أو بعدها
    if (cleanText.contains('(')) {
      cleanText = cleanText.split('(')[0];
    }

    // 3. تنظيف المسافات والإيموجي
    cleanText = cleanText.trim().replaceAll(
      RegExp(r'[\u{1F600}-\u{1F64F}]|[\u{1F300}-\u{1F5FF}]|[\u{1F680}-\u{1F6FF}]|[\u{2600}-\u{26FF}]|[\u{2700}-\u{27BF}]', unicode: true), 
      ''
    );

    if (cleanText.isNotEmpty) {
      setState(() => currentlyReading = text);
      await flutterTts.speak(cleanText);
    }
  }

  // ... (بقية الدوال _playLocalVideo و build تظل كما هي)

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: const Color(0xFFFDFCF0),
        appBar: AppBar(
          title: const Text("Unit 1: Presents from London", 
            style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold, fontSize: 16)),
          backgroundColor: Colors.white,
          elevation: 1,
          bottom: const TabBar(
            labelColor: Colors.blue,
            indicatorColor: Colors.blue,
            tabs: [
              Tab(text: "Presents"),
              Tab(text: "Grammar"),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildLessonContent(), 
            _buildGrammarContent(), 
          ],
        ),
      ),
    );
  }

  // ... (ويدجت _buildLessonContent و _buildCategoryColumn تظل كما هي)

  Widget _buildLessonContent() {
    return SingleChildScrollView(
      child: Column(
        children: [
          _buildHeaderSection(),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: _buildCategoryColumn("Clothes (ملابس)", [
                    {"name": "Shorts (شورت) 🩳", "icon": Icons.checkroom_rounded},
                    {"name": "Sandals (صندل) 👡", "icon": Icons.wb_sunny_rounded},
                    {"name": "Scarf (وشاح) 🧣", "icon": Icons.waves_rounded},
                    {"name": "Vest (سترة) 🎽", "icon": Icons.accessibility_new_rounded},
                    {"name": "T-shirt (قميص) 👕", "icon": Icons.stadium_rounded},
                  ], Colors.blue),
                ),
                Expanded(
                  child: _buildCategoryColumn("Jewellery (مجوهرات)", [
                    {"name": "Earrings (أقراط) 👂", "icon": Icons.earbuds_rounded},
                    {"name": "Necklace (قلادة) 📿", "icon": Icons.brightness_7_rounded},
                    {"name": "Watch (ساعة) ⌚", "icon": Icons.watch_rounded},
                    {"name": "Ring (خاتم) 💍", "icon": Icons.blur_circular_rounded},
                    {"name": "Bracelet (سوار) 📿", "icon": Icons.circle_outlined},
                  ], Colors.purple),
                ),
              ],
            ),
          ),
          _buildMiddleDialogue(),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: _buildCategoryColumn("Toys & Games (ألعاب)", [
                    {"name": "Football (كرة قدم) ⚽", "icon": Icons.sports_soccer_rounded},
                    {"name": "Coloring Set (ألوان) 🎨", "icon": Icons.palette_rounded},
                    {"name": "Chess (شطرنج) ♟️", "icon": Icons.grid_4x4_rounded},
                  ], Colors.green),
                ),
                Expanded(
                  child: _buildCategoryColumn("Other Presents (هدايا أخرى)", [
                    {"name": "Camera (كاميرا) 📷", "icon": Icons.camera_alt_rounded},
                    {"name": "Cassette tape (شريط) 📼", "icon": Icons.cases_outlined},
                    {"name": "Postcards (بطاقات) 📮", "icon": Icons.picture_in_picture_rounded},
                  ], Colors.orange),
                ),
              ],
            ),
          ),
          const SizedBox(height: 30),
        ],
      ),
    );
  }

  Widget _buildGrammarContent() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildGrammarHeader("The Present Simple Tense", "زمن المضارع البسيط"),
          const SizedBox(height: 15),
          _buildCardWrapper("Definition (تعريف الزمن)", [
            _buildClickableText(
              "The Present Simple is a verb tense used to talk about things that happen repeatedly or are facts.",
              const TextStyle(fontWeight: FontWeight.w500, color: Colors.black87),
            ),
            const Text(
              "(المضارع البسيط هو زمن يستخدم للتحدث عن أشياء تحدث بشكل متكرر أو حقائق ثابتة)",
              style: TextStyle(fontSize: 11, color: Colors.black26),
            ),
          ]),
          _buildCardWrapper("Usage (متى نستخدم القاعدة؟)", [
            _buildClickableText("• Facts: Things that are always true.", const TextStyle(fontWeight: FontWeight.w600)),
            const Text("(حقائق: أشياء حقيقية دائماً)", style: TextStyle(fontSize: 11, color: Colors.black38)),
            const SizedBox(height: 8),
            _buildClickableText("• Habits: Things we do regularly.", const TextStyle(fontWeight: FontWeight.w600)),
            const Text("(عادات: أشياء نفعلها بانتظام)", style: TextStyle(fontSize: 11, color: Colors.black38)),
          ]),
          _buildCardWrapper("Key Words (الكلمات الدالة)", [
            Wrap(
              spacing: 15,
              runSpacing: 10,
              children: [
                _wordWithSub("Always", "دائماً"),
                _wordWithSub("Usually", "عادةً"),
                _wordWithSub("Often", "غالباً"),
                _wordWithSub("Sometimes", "أحياناً"),
                _wordWithSub("Never", "أبداً"),
                _wordWithSub("Every day", "كل يوم"),
              ],
            ),
          ]),
          _buildCardWrapper("Sentence Structure (هيكل القاعدة)", [
            _buildClickableText("Subject (He, She, It) + V + (s / es / ies)", 
                const TextStyle(fontWeight: FontWeight.bold, color: Colors.red)),
            _buildClickableText("Subject (I, You, We, They) + V (Base Form)", 
                const TextStyle(fontWeight: FontWeight.bold, color: Colors.blue)),
          ]),
          
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 15),
            child: Text("Practice Examples (أمثلة تدريبية):", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blueGrey)),
          ),

          _buildFullExample(1, "He plays football.", "هو يلعب كرة القدم", "He doesn't play football.", "هو لا يلعب كرة القدم", "Does he play football?", "هل هو يلعب كرة القدم؟", "Yes, he does.", "نعم، هو يفعل"),
          _buildFullExample(2, "They watch TV.", "هم يشاهدون التلفاز", "They don't watch TV.", "هم لا يشاهدون التلفاز", "Do they watch TV?", "هل يشاهدون التلفاز؟", "No, they don't.", "لا، هم لا يفعلون"),
          _buildFullExample(3, "She studies hard.", "هي تذاكر بجد", "She doesn't study hard.", "هي لا تذاكر بجد", "Does she study hard?", "هل تذاكر بجد؟", "Yes, she does.", "نعم، هي تفعل"),
          _buildFullExample(4, "I eat an apple.", "أنا آكل تفاحة", "I don't eat an apple.", "أنا لا آكل تفاحة", "Do you eat an apple?", "هل تأكل تفاحة؟", "Yes, I do.", "نعم، أنا أفعل"),
          _buildFullExample(5, "It rains in winter.", "إنها تمطر في الشتاء", "It doesn't rain in winter.", "إنها لا تمطر في الشتاء", "Does it rain in winter?", "هل تمطر في الشتاء؟", "No, it doesn't.", "لا، هي لا تمطر"),
          _buildFullExample(6, "We speak English.", "نحن نتحدث الإنجليزية", "We don't speak English.", "نحن لا نتحدث الإنجليزية", "Do you speak English?", "هل تتحدثون الإنجليزية؟", "Yes, we do.", "نعم، نحن نفعل"),
          _buildFullExample(7, "Taha likes presents.", "طه يحب الهدايا", "Taha doesn't like presents.", "طه لا يحب الهدايا", "Does Taha like presents?", "هل يحب طه الهدايا؟", "Yes, he does.", "نعم، هو يحبها"),

          const SizedBox(height: 40),
        ],
      ),
    );
  }

  // ... (بقية الويجتات _buildHeaderSection, _chatLine, _exampleLine تظل كما هي في كودك)

  Widget _exampleLine(String text, String translation, Color color, double size, {bool isItalic = false, bool isBold = false}) {
    bool isReading = currentlyReading == text;
    return GestureDetector(
      onTap: () => _speak(text), 
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 4),
        decoration: BoxDecoration(
          color: isReading ? Colors.yellow.withOpacity(0.4) : Colors.transparent,
          borderRadius: BorderRadius.circular(4),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(text, style: TextStyle(
              color: color, 
              fontSize: size, 
              fontStyle: isItalic ? FontStyle.italic : FontStyle.normal,
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal
            )),
            Text(translation, style: const TextStyle(fontSize: 10, color: Colors.black26)),
          ],
        ),
      ),
    );
  }

  // دالة المساعدة للنصوص القابلة للنقر
  Widget _buildClickableText(String text, TextStyle style, {bool isCentered = false}) {
    bool isReading = currentlyReading == text;
    return GestureDetector(
      onTap: () => _speak(text),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        color: isReading ? Colors.yellow.withOpacity(0.4) : Colors.transparent,
        child: Text(text, textAlign: isCentered ? TextAlign.center : TextAlign.start, style: style),
      ),
    );
  }

  // دوال إضافية للتنسيق
  Widget _buildGrammarHeader(String title, String arabic) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.blue)),
      Text(arabic, style: const TextStyle(fontSize: 14, color: Colors.black26)),
    ]);
  }

  Widget _wordWithSub(String eng, String arb) {
    return Column(
      children: [
        _buildClickableText(eng, const TextStyle(fontWeight: FontWeight.bold, color: Colors.green)),
        Text(arb, style: const TextStyle(fontSize: 10, color: Colors.black26)),
      ],
    );
  }

  Widget _buildCardWrapper(String title, List<Widget> children) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.blueGrey)),
        const Divider(),
        ...children,
      ]),
    );
  }

  Widget _buildFullExample(int num, String pos, String posAr, String neg, String negAr, String ques, String quesAr, String ans, String ansAr) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.blue.withOpacity(0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Example $num:", style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.blueGrey, fontSize: 11)),
          _exampleLine("(+) $pos", posAr, Colors.black, 14),
          _exampleLine("(-) $neg", negAr, Colors.black54, 14),
          _exampleLine("(?) $ques", quesAr, Colors.black, 14, isItalic: true),
          _exampleLine("(A) $ans", ansAr, Colors.blue, 14, isBold: true),
        ],
      ),
    );
  }
  
  // دالة بناء الأعمدة للفئات
  Widget _buildCategoryColumn(String title, List<Map<String, dynamic>> items, Color color) {
    return Column(
      children: [
        GestureDetector(
          onTap: () => _speak(title),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 8),
            margin: const EdgeInsets.symmetric(horizontal: 5, vertical: 10),
            decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(10)),
            child: Text(title, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          ),
        ),
        ...items.map((item) {
          bool isReading = currentlyReading == item['name'];
          return GestureDetector(
            onTap: () => _speak(item['name']!),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 5),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: isReading ? Colors.yellow.withOpacity(0.5) : Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: isReading ? color : color.withOpacity(0.2)),
              ),
              child: Row(
                children: [
                  Icon(item['icon'] as IconData, size: 20, color: color),
                  const SizedBox(width: 10),
                  Expanded(child: Text(item['name'] as String, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600))),
                ],
              ),
            ),
          );
        }).toList(),
      ],
    );
  }

  Widget _buildHeaderSection() {
    return Column(
      children: [
        const SizedBox(height: 15),
        _buildClickableText("Presents from London", const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.red)),
        const SizedBox(height: 5),
        _buildClickableText("Mr Al Sabri and his wife , Arwa and their children , Taha and Amna  are in London On holiday.", const TextStyle(fontSize: 15, fontStyle: FontStyle.italic, color: Colors.black54), isCentered: true),
      ],
    );
  }

  Widget _buildMiddleDialogue() {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 20, horizontal: 15),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(color: const Color(0xFFF1F5F9), borderRadius: BorderRadius.circular(15)),
      child: Column(
        children: [
          _chatLine("Taha", "What can I buy for Saleh?", true),
          _chatLine("Mr Al Sabri", "How old is he?", false),
        ],
      ),
    );
  }

  Widget _chatLine(String name, String text, bool isBlue) {
    bool isReading = currentlyReading == text;
    return InkWell(
      onTap: () => _speak(text),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        color: isReading ? Colors.yellow.withOpacity(0.3) : Colors.transparent,
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          children: [
            Text("$name: ", style: TextStyle(fontWeight: FontWeight.bold, color: isBlue ? Colors.blue : Colors.brown)),
            Expanded(child: Text(text, style: const TextStyle(fontSize: 14))),
          ],
        ),
      ),
    );
  }
}