import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class Lesson4Postcard extends StatefulWidget {
  const Lesson4Postcard({super.key});

  @override
  State<Lesson4Postcard> createState() => _Lesson4PostcardState();
}

class _Lesson4PostcardState extends State<Lesson4Postcard> with SingleTickerProviderStateMixin {
  final FlutterTts flutterTts = FlutterTts();
  String? currentlyReadingText;
  int? startOffset;
  int? endOffset;
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _initTts();
  }

  void _initTts() {
    flutterTts.setLanguage("en-US");
    flutterTts.setSpeechRate(0.4);
    flutterTts.setProgressHandler((text, start, end, word) {
      if (mounted) {
        setState(() {
          currentlyReadingText = text;
          startOffset = start;
          endOffset = end;
        });
      }
    });
    flutterTts.setCompletionHandler(() {
      if (mounted) {
        setState(() {
          currentlyReadingText = null;
          startOffset = null;
          endOffset = null;
        });
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    flutterTts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFD4E9D7),
      appBar: AppBar(
        title: const Text("Unit 1: Lesson 4", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.blue.shade800,
        centerTitle: true,
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.orange,
          labelColor: Colors.white,
          tabs: const [
            Tab(icon: Icon(Icons.mail_outline), text: "Postcard"),
            Tab(icon: Icon(Icons.g_translate), text: "Grammar"),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildPostcardTab(),
          _buildGrammarTab(),
        ],
      ),
    );
  }

  Widget _buildPostcardTab() {
    return SingleChildScrollView(
      key: const PageStorageKey('PostcardKey'),
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("1.9  Read and write.", style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
              Text("WB Pages 11 and 12", style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
            ],
          ),
          const SizedBox(height: 10),
          Center(
            child: Column(
              children: [
                _buildSpeakableText(
                  "A postcard from London",
                  style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black),
                ),
                const Text("بطاقة بريدية من لندن", style: TextStyle(fontSize: 14, color: Colors.black38)),
              ],
            ),
          ),
          const SizedBox(height: 20),
          _buildSpeakableText(
            "When she was on holiday in London, Amna wrote a postcard to her friend, Mariam.",
            style: const TextStyle(fontSize: 18, height: 1.5),
          ),
          const Text(
            "عندما كانت في عطلة في لندن، كتبت آمنة بطاقة بريدية لصديقتها مريم.",
            style: TextStyle(fontSize: 14, color: Colors.black38),
          ),
          const SizedBox(height: 25),
          _buildPostcardWidget(),
          const SizedBox(height: 25),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.network(
              "https://images.unsplash.com/photo-1513635269975-59663e0ac1ad?q=80&w=1000&auto=format&fit=crop",
              height: 200,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 10),
          Center(
            child: Column(
              children: [
                _buildSpeakableText(
                  "The lake in Hyde Park",
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const Text("البحيرة في هايد بارك", style: TextStyle(fontSize: 14, color: Colors.black38)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGrammarTab() {
    return SingleChildScrollView(
      key: const PageStorageKey('GrammarKey'),
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionHeader("When & While Rules"),
          const SizedBox(height: 15),
          const Text(
            "These rules are used to describe actions in the past using Past Simple and Past Continuous.",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          ),
          const Text(
            "تُستخدم هذه القواعد لوصف أحداث في الماضي باستخدام الماضي البسيط والمستمر.",
            style: TextStyle(fontSize: 13, color: Colors.black38),
          ),
          const SizedBox(height: 25),
          _buildRuleTitle("1. Rule of 'When'"),
          _buildSubPoint("Usage:", "Used for a short action that interrupted a longer ongoing action.", "الاستخدام: لحدث قصير قطع حدثاً آخراً كان مستمراً."),
          _buildSubPoint("Structure:", "Past Continuous + when + Past Simple", "التركيبة: ماضي مستمر + when + ماضي بسيط"),
          _buildExampleSection("Examples:", [
            {"en": "I was studying when the phone rang.", "ar": "كنت أدرس عندما رن الهاتف."},
            {"en": "She was cooking when I arrived.", "ar": "كانت تطبخ عندما وصلت."},
            {"en": "When the teacher entered, the students were talking.", "ar": "عندما دخل المعلم كان الطلاب يتحدثون."},
          ]),
          const Divider(height: 40, thickness: 1, color: Colors.black12),
          _buildRuleTitle("2. Rule of 'While'"),
          _buildSubPoint("Usage:", "Used when two long actions were happening at the same time.", "الاستخدام: عندما يحدث حدثان مستمران في نفس الوقت."),
          _buildSubPoint("Structure:", "Past Continuous + while + Past Continuous", "التركيبة: ماضي مستمر + while + ماضي مستمر"),
          _buildExampleSection("Examples:", [
            {"en": "I was studying while my brother was watching TV.", "ar": "كنت أدرس بينما كان أخي يشاهد التلفاز."},
            {"en": "She was reading while I was writing.", "ar": "كانت تقرأ بينما كنت أكتب."},
            {"en": "While they were playing, it started to rain.", "ar": "بينما كانوا يلعبون بدأ المطر."},
          ]),
          const SizedBox(height: 30),
          _buildRuleTitle("Comparison Table"),
          _buildComparisonTable(),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  // --- Grammar UI Helpers ---
  Widget _buildSectionHeader(String title) {
    return Center(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        decoration: BoxDecoration(color: Colors.blue.shade900, borderRadius: BorderRadius.circular(20)),
        child: Text(title, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
      ),
    );
  }

  Widget _buildRuleTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Text(title, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.blue.shade800)),
    );
  }

  Widget _buildSubPoint(String label, String english, String arabic) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Colors.blueGrey)),
          Text(english, style: const TextStyle(fontSize: 15, height: 1.4, fontWeight: FontWeight.w500)),
          Text(arabic, style: const TextStyle(fontSize: 13, color: Colors.black38)),
        ],
      ),
    );
  }

  Widget _buildExampleSection(String title, List<Map<String, String>> examples) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        const SizedBox(height: 10),
        ...examples.map((ex) => Padding(
          padding: const EdgeInsets.only(bottom: 12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSpeakableText(ex['en']!, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.indigo)),
              Text(ex['ar']!, style: const TextStyle(fontSize: 13, color: Colors.black38)),
            ],
          ),
        )).toList(),
      ],
    );
  }

  Widget _buildComparisonTable() {
    return Table(
      border: TableBorder.all(color: Colors.blue.shade100),
      children: [
        const TableRow(
          decoration: BoxDecoration(color: Color(0xFFE3F2FD)),
          children: [
            Padding(padding: EdgeInsets.all(8), child: Text("Feature", style: TextStyle(fontWeight: FontWeight.bold))),
            Padding(padding: EdgeInsets.all(8), child: Text("When", style: TextStyle(fontWeight: FontWeight.bold))),
            Padding(padding: EdgeInsets.all(8), child: Text("While", style: TextStyle(fontWeight: FontWeight.bold))),
          ],
        ),
        _buildTableRow("Action Type", "Interruption", "Parallel"),
        _buildTableRow("Key Tense", "Past Simple", "Past Continuous"),
      ],
    );
  }

  TableRow _buildTableRow(String c1, String c2, String c3) {
    return TableRow(
      children: [
        Padding(padding: const EdgeInsets.all(8), child: Text(c1, style: const TextStyle(fontSize: 13))),
        Padding(padding: const EdgeInsets.all(8), child: Text(c2, style: const TextStyle(fontSize: 13))),
        Padding(padding: const EdgeInsets.all(8), child: Text(c3, style: const TextStyle(fontSize: 13))),
      ],
    );
  }

  // --- Postcard & TTS Helpers ---
  Widget _buildPostcardWidget() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(4),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 10)],
      ),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              flex: 6,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildSpeakableText("Dear Mariam", style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    const Text("عزيزتي مريم", style: TextStyle(fontSize: 12, color: Colors.black26)),
                    const SizedBox(height: 8),
                    
                    // تم تعديل هذا الجزء ليدعم الأفعال الملونة والقراءة في نفس الوقت
                    _buildSpeakableText(
                      "Today we went for a walk in the park. There were lots of birds on the lake. I wanted to give them some bread, but we didn't have any. There was a shop near the park and we bought some bread there. The birds were very hungry.",
                      style: const TextStyle(fontSize: 15, height: 1.4),
                      highlightedVerbs: ["went", "were", "wanted", "give", "have", "was", "bought"],
                    ),
                    const Text(
                      "اليوم ذهبنا للنزهة في الحديقة. كان هناك الكثير من الطيور في البحيرة. أردت إعطاءهم بعض الخبز، لكن لم يكن لدينا أي شيء. كان هناك متجر بالقرب من الحديقة واشترينا بعض الخبز من هناك. كانت الطيور جائعة جداً.",
                      style: TextStyle(fontSize: 12, color: Colors.black26),
                    ),
                    const SizedBox(height: 8),
                    
                    _buildSpeakableText(
                      "Then we went in a boat on the lake. I liked that a lot. After that we were tired, so we sat on the grass.",
                      style: const TextStyle(fontSize: 15, height: 1.4),
                      highlightedVerbs: ["went", "liked", "were", "sat"],
                    ),
                    const Text(
                      "ثم ذهبنا في قارب في البحيرة. أحببت ذلك كثيراً. بعد ذلك كنا متعبين، لذا جلسنا على العشب.",
                      style: TextStyle(fontSize: 12, color: Colors.black26),
                    ),
                    
                    const SizedBox(height: 10),
                    const Align(alignment: Alignment.centerRight, child: Text("Love,", style: TextStyle(fontSize: 15))),
                    const Align(alignment: Alignment.centerRight, child: Text("Amna", style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold))),
                  ],
                ),
              ),
            ),
            Container(width: 1.5, color: Colors.black87, margin: const EdgeInsets.symmetric(vertical: 16)),
            Expanded(
              flex: 4,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    const SizedBox(height: 10),
                    Align(
                      alignment: Alignment.topRight,
                      child: Container(
                        width: 50, height: 60,
                        color: Colors.orange.shade100,
                        child: const Icon(Icons.person, size: 40, color: Colors.orange),
                      ),
                    ),
                    const SizedBox(height: 40),
                    _buildAddressLine("Mariam Malek"),
                    _buildAddressLine("P O Box 24"),
                    _buildAddressLine("Sana'a"),
                    _buildAddressLine("Yemen"),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAddressLine(String text) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(bottom: 5),
      child: _buildSpeakableText(text, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
    );
  }

  // دالة مطورة تدعم تمييز الأفعال وتتبع القراءة في آن واحد
  Widget _buildSpeakableText(String text, {required TextStyle style, List<String>? highlightedVerbs}) {
    bool isReading = currentlyReadingText == text;
    
    return GestureDetector(
      onTap: () => flutterTts.speak(text),
      child: isReading && startOffset != null && endOffset != null && endOffset! <= text.length
          ? RichText(
              text: TextSpan(
                style: style,
                children: [
                  TextSpan(text: text.substring(0, startOffset), style: style.copyWith(color: Colors.black87)),
                  TextSpan(
                    text: text.substring(startOffset!, endOffset),
                    style: style.copyWith(backgroundColor: Colors.yellow, color: Colors.red, fontWeight: FontWeight.bold),
                  ),
                  TextSpan(text: text.substring(endOffset!), style: style.copyWith(color: Colors.black87)),
                ],
              ),
            )
          : RichText(
              text: TextSpan(
                style: style.copyWith(color: isReading ? Colors.red : Colors.black87),
                children: _buildTextSpans(text, highlightedVerbs, isReading),
              ),
            ),
    );
  }

  // دالة مساعدة لتقسيم النص وتلوين الأفعال
  List<TextSpan> _buildTextSpans(String text, List<String>? verbs, bool isReading) {
    if (verbs == null || verbs.isEmpty) return [TextSpan(text: text)];

    List<TextSpan> spans = [];
    List<String> words = text.split(' ');

    for (int i = 0; i < words.length; i++) {
      String word = words[i];
      // تنظيف الكلمة من الفواصل والنقاط للمقارنة
      String cleanWord = word.replaceAll(RegExp(r'[.,!?;]'), '').toLowerCase();
      
      bool isVerb = verbs.contains(cleanWord);
      spans.add(TextSpan(
        text: word + (i == words.length - 1 ? "" : " "),
        style: TextStyle(
          color: isVerb ? Colors.red.shade700 : (isReading ? Colors.red : Colors.black87),
          fontWeight: isVerb ? FontWeight.bold : FontWeight.normal,
        ),
      ));
    }
    return spans;
  }
}