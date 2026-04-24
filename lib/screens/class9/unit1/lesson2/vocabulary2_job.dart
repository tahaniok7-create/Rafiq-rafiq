import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class Vocabulary2Job extends StatefulWidget {
  const Vocabulary2Job({super.key});

  @override
  State<Vocabulary2Job> createState() => _Vocabulary2JobState();
}

class _Vocabulary2JobState extends State<Vocabulary2Job> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final FlutterTts _flutterTts = FlutterTts();
  
  String? _currentlyReadingText;
  int? _startOffset;
  int? _endOffset;

  final List<Map<String, dynamic>> _jobsData = [
    {"job": "Carpenter", "def": "Makes and repairs wooden objects.", "tools": "Uses a saw, hammer, and nails.", "arJob": "نجار", "arDef": "يصنع ويصلح الأشياء الخشبية.", "arTools": "يستخدم المنشار، المطرقة، والمسامير.", "icon": Icons.handyman},
    {"job": "Teacher", "def": "Helps students to learn in school.", "tools": "Uses a whiteboard, books, and pens.", "arJob": "مدرس", "arDef": "يساعد الطلاب على التعلم في المدرسة.", "arTools": "يستخدم السبورة، الكتب، والأقلام.", "icon": Icons.school},
    {"job": "Pilot", "def": "Flies an aircraft or plane.", "tools": "Uses a cockpit and navigation systems.", "arJob": "طيار", "arDef": "يقود الطائرة.", "arTools": "يستخدم مقصورة القيادة وأنظمة الملاحة.", "icon": Icons.connecting_airports},
    {"job": "Flight Attendant (M)", "def": "Looks after passengers on a plane.", "tools": "Uses a safety kit and serving trolley.", "arJob": "مضيف طيران", "arDef": "يعتني بالمسافرين على الطائرة.", "arTools": "يستخدم أدوات السلامة وعربة التقديم.", "icon": Icons.person_pin},
    {"job": "Flight Attendant (F)", "def": "Takes care of passengers during the flight.", "tools": "Uses an intercom and safety equipment.", "arJob": "مضيفة طيران", "arDef": "تعتني بالمسافرين خلال الرحلة.", "arTools": "تستخدم نظام النداء وأدوات السلامة.", "icon": Icons.support_agent},
    {"job": "Blacksmith", "def": "Makes things out of iron and metal.", "tools": "Uses an anvil, hammer, and fire.", "arJob": "حداد", "arDef": "يصنع الأشياء من الحديد والمعادن.", "arTools": "يستخدم السندان، المطرقة، والنار.", "icon": Icons.hardware},
    {"job": "Baker", "def": "Bakes bread, cakes, and pastries.", "tools": "Uses an oven, flour, and trays.", "arJob": "خباز", "arDef": "يخبز الخبز، الكعك والمعجنات.", "arTools": "يستخدم الفرن، الدقيق، والصواني.", "icon": Icons.bakery_dining},
    {"job": "Tailor", "def": "Makes, repairs, or alters clothes.", "tools": "Uses a sewing machine, needle, and thread.", "arJob": "خياط", "arDef": "يصنع، يصلح، أو يعدل الملابس.", "arTools": "يستخدم ماكينة الخياطة، الإبرة، والخيط.", "icon": Icons.content_cut},
    {"job": "Traffic Officer", "def": "Controls the movement of cars.", "tools": "Uses a whistle and hand signals.", "arJob": "رجل مرور", "arDef": "ينظم حركة السيارات.", "arTools": "يستخدم الصفارة وإشارات اليد.", "icon": Icons.traffic},
    {"job": "Firefighter", "def": "Puts out fires and rescues people.", "tools": "Uses a hose, ladder, and water truck.", "arJob": "رجل إطفاء", "arDef": "يخمد الحرائق وينقذ الناس.", "arTools": "يستخدم الخرطوم، السلم، وشاحنة المياه.", "icon": Icons.fire_truck},
    {"job": "Farmer", "def": "Grows crops and keeps animals.", "tools": "Uses a tractor and farming tools.", "arJob": "مزارع", "arDef": "يزرع المحاصيل ويربي الحيوانات.", "arTools": "يستخدم الجرار وأدوات الزراعة.", "icon": Icons.agriculture},
    {"job": "Manager", "def": "In charge of a company or office.", "tools": "Uses a computer and a telephone.", "arJob": "مدير", "arDef": "مسؤول عن شركة أو مكتب.", "arTools": "يستخدم الكمبيوتر والهاتف.", "icon": Icons.manage_accounts},
    {"job": "Cleaner", "def": "Cleans buildings and offices.", "tools": "Uses a broom, mop, and soap.", "arJob": "عامل نظافة", "arDef": "ينظف المباني والمكاتب.", "arTools": "يستخدم المكنسة، الممسحة، والصابون.", "icon": Icons.cleaning_services},
    {"job": "Tour Guide", "def": "Shows tourists around a place.", "tools": "Uses a map and a microphone.", "arJob": "مرشد سياحي", "arDef": "يأخذ السياح في جولة حول المكان.", "arTools": "يستخدم الخريطة والميكروفون.", "icon": Icons.map},
    {"job": "Architect", "def": "Designs buildings and houses.", "tools": "Uses a ruler, pencil, and computer.", "arJob": "مهندس معماري", "arDef": "يصمم المباني والمنازل.", "arTools": "يستخدم المسطرة، القلم، والكمبيوتر.", "icon": Icons.architecture},
    {"job": "Cook / Chef", "def": "Prepares food in a restaurant.", "tools": "Uses knives, pots, and pans.", "arJob": "طباخ", "arDef": "يجهز الطعام في المطعم.", "arTools": "يستخدم السكاكين، القدور، والمقالي.", "icon": Icons.restaurant_menu},
    {"job": "Journalist", "def": "Reports news for newspapers or TV.", "tools": "Uses a camera and a notebook.", "arJob": "صحفي", "arDef": "ينقل الأخبار للصحف أو التلفاز.", "arTools": "يستخدم الكاميرا ودفتر الملاحظات.", "icon": Icons.newspaper},
    {"job": "Police Officer", "def": "Protects people and catches criminals.", "tools": "Uses a uniform and a police car.", "arJob": "شرطي", "arDef": "يحمي الناس ويقبض على المجرمين.", "arTools": "يستخدم الزي الرسمي وسيارة الشرطة.", "icon": Icons.local_police},
    {"job": "Translator", "def": "Changes words from one language to another.", "tools": "Uses a dictionary and a computer.", "arJob": "مترجم", "arDef": "يحول الكلمات من لغة إلى أخرى.", "arTools": "يستخدم القاموس والكمبيوتر.", "icon": Icons.translate},
    {"job": "Pharmacist", "def": "Prepares and sells medicines.", "tools": "Uses a scale and medicine bottles.", "arJob": "صيدلي", "arDef": "يجهز ويبيع الأدوية.", "arTools": "يستخدم الميزان وعبوات الدواء.", "icon": Icons.medication},
    {"job": "Doctor", "def": "Treats sick people in a hospital.", "tools": "Uses a stethoscope and medicine.", "arJob": "طبيب", "arDef": "يعالج المرضى في المستشفى.", "arTools": "يستخدم السماعة الطبية والدواء.", "icon": Icons.medical_services},
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _setupTts();
  }

  Future<void> _setupTts() async {
    await _flutterTts.setLanguage("en-US");
    await _flutterTts.setSpeechRate(0.38); // سرعة أبطأ قليلاً للوضوح
    
    _flutterTts.setProgressHandler((String text, int start, int end, String word) {
      setState(() {
        _startOffset = start;
        _endOffset = end;
      });
    });

    _flutterTts.setCompletionHandler(() {
      setState(() {
        _currentlyReadingText = null;
        _startOffset = null;
        _endOffset = null;
      });
    });
  }

  Future<void> _speak(String text) async {
    if (_currentlyReadingText == text) {
      await _flutterTts.stop();
      setState(() => _currentlyReadingText = null);
    } else {
      setState(() => _currentlyReadingText = text);
      await _flutterTts.speak(text);
    }
  }

  @override
  void dispose() {
    _flutterTts.stop();
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7F8),
      appBar: AppBar(
        title: const Text("Jobs Guide", style: TextStyle(fontWeight: FontWeight.w900, fontSize: 24, letterSpacing: 1.2)),
        backgroundColor: Colors.teal.shade800,
        elevation: 10,
        centerTitle: true,
        bottom: TabBar(
          controller: _tabController,
          indicator: const UnderlineTabIndicator(
            borderSide: BorderSide(width: 5, color: Colors.orangeAccent),
            insets: EdgeInsets.symmetric(horizontal: 40),
          ),
          tabs: const [
            Tab(child: Text("JOBS", style: TextStyle(fontWeight: FontWeight.bold))),
            Tab(child: Text("GRAMMAR", style: TextStyle(fontWeight: FontWeight.bold))),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildVocabTab(),
          _buildGrammarTab(),
        ],
      ),
    );
  }

  Widget _buildVocabTab() {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 20),
      itemCount: _jobsData.length,
      itemBuilder: (context, index) {
        return _buildJobCard(_jobsData[index]);
      },
    );
  }

  Widget _buildJobCard(Map<String, dynamic> item) {
    String fullText = "${item['job']}. ${item['def']} ${item['tools']}";
    bool isReading = _currentlyReadingText == fullText;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: isReading ? Colors.white : Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: isReading ? Colors.teal.withOpacity(0.3) : Colors.black.withOpacity(0.05),
            blurRadius: 15,
            offset: const Offset(0, 8),
          )
        ],
        border: Border.all(color: isReading ? Colors.teal.shade400 : Colors.white, width: 2.5),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => _speak(fullText),
          borderRadius: BorderRadius.circular(20),
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      backgroundColor: isReading ? Colors.orangeAccent : Colors.teal.shade50,
                      child: Icon(item['icon'], color: isReading ? Colors.white : Colors.teal.shade700),
                    ),
                    const SizedBox(width: 15),
                    Expanded(
                      child: Text(item['job']!, 
                          style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: Colors.teal.shade900)),
                    ),
                    Text(item['arJob']!, 
                        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.blueGrey)),
                  ],
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 12.0),
                  child: Divider(thickness: 1, height: 1),
                ),
                _buildSection("Definition", item['def']!, item['arDef']!, fullText, isReading),
                const SizedBox(height: 15),
                _buildSection("Key Tools", item['tools']!, item['arTools']!, fullText, isReading),
                if (isReading)
                  Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: LinearProgressIndicator(
                      backgroundColor: Colors.teal.shade50,
                      color: Colors.orangeAccent,
                      minHeight: 2,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSection(String title, String en, String ar, String fullText, bool isReading) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title.toUpperCase(), 
            style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.orange.shade800, letterSpacing: 1.1)),
        const SizedBox(height: 4),
        _renderRichText(en, fullText, isReading),
        Text(ar, style: const TextStyle(fontSize: 15, color: Colors.black45, fontStyle: FontStyle.italic, height: 1.5)),
      ],
    );
  }

  Widget _renderRichText(String sectionText, String fullText, bool isReading) {
    if (!isReading || _startOffset == null || _endOffset == null) {
      return Text(sectionText, style: const TextStyle(fontSize: 17, height: 1.5, fontWeight: FontWeight.w500));
    }

    int sectionStartIndex = fullText.indexOf(sectionText);
    int sectionEndIndex = sectionStartIndex + sectionText.length;

    if (_startOffset! >= sectionStartIndex && _endOffset! <= sectionEndIndex) {
      int localStart = _startOffset! - sectionStartIndex;
      int localEnd = _endOffset! - sectionStartIndex;

      if (localStart < 0) localStart = 0;
      if (localEnd > sectionText.length) localEnd = sectionText.length;

      return RichText(
        text: TextSpan(
          style: const TextStyle(fontSize: 17, height: 1.5, color: Colors.black, fontWeight: FontWeight.w500),
          children: [
            TextSpan(text: sectionText.substring(0, localStart)),
            WidgetSpan(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.yellowAccent,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  sectionText.substring(localStart, localEnd),
                  style: const TextStyle(fontSize: 17, color: Colors.red, fontWeight: FontWeight.w900),
                ),
              ),
            ),
            TextSpan(text: sectionText.substring(localEnd)),
          ],
        ),
      );
    }
    return Text(sectionText, style: const TextStyle(fontSize: 17, height: 1.5, fontWeight: FontWeight.w500));
  }

  Widget _buildGrammarTab() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        _grammarCard(
          "Asking about Jobs",
          "There are two main ways to ask someone about their occupation:",
          [
            "• What do you do? (General)",
            "• What is your job? (Direct)",
            "• What does he/she do? (Third person)"
          ],
          Icons.question_answer
        ),
        const SizedBox(height: 20),
        _grammarCard(
          "Expressing Tools",
          "When explaining what someone uses in their job, use 'Uses' or 'With':",
          [
            "• A pilot uses a cockpit to fly.",
            "• A teacher works with books.",
            "• I use a needle and thread to sew."
          ],
          Icons.build
        ),
      ],
    );
  }

  Widget _grammarCard(String title, String subtitle, List<String> examples, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.teal.shade100),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: Colors.teal),
              const SizedBox(width: 10),
              Text(title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.teal)),
            ],
          ),
          const SizedBox(height: 10),
          Text(subtitle, style: const TextStyle(fontSize: 16, color: Colors.black87)),
          const Divider(height: 25),
          ...examples.map((e) => Padding(
            padding: const EdgeInsets.only(bottom: 8.0),
            child: Text(e, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w500, color: Colors.teal)),
          )),
        ],
      ),
    );
  }
}