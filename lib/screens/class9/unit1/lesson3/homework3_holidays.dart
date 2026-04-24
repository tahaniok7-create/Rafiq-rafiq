import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class Homework3Holidays extends StatefulWidget {
  const Homework3Holidays({super.key});

  @override
  State<Homework3Holidays> createState() => _Homework3HolidaysState();
}

class _Homework3HolidaysState extends State<Homework3Holidays> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final FlutterTts _flutterTts = FlutterTts();

  // --- Page 8 Data ---
  final List<bool> _myAnswers = List.generate(13, (_) => false);
  final List<bool> _partnerAnswers = List.generate(13, (_) => false);
  final TextEditingController _extraActivitiesController = TextEditingController(text: "In the morning I helped my mother.");
  int _currentReadingIndex = -1; 
  
  final List<Map<String, String>> _questionsData = [
    {"en": "Did you go away?", "ar": "هل ذهبت بعيداً؟"},
    {"en": "go to the park?", "ar": "ذهبت إلى المنتزه؟"},
    {"en": "go to any parties?", "ar": "ذهبت إلى أي حفلات؟"},
    {"en": "go shopping?", "ar": "ذهبت للتسوق؟"},
    {"en": "play games?", "ar": "لعبت ألعاباً؟"},
    {"en": "visit your friends?", "ar": "زرت أصدقاءك؟"},
    {"en": "listen to cassettes?", "ar": "استمعت إلى الكاسيت؟"},
    {"en": "watch TV?", "ar": "شاهدت التلفاز؟"},
    {"en": "read any books?", "ar": "قرأت أي كتب؟"},
    {"en": "help your mother?", "ar": "ساعدت والدتك؟"},
    {"en": "go camping?", "ar": "ذهبت للتخييم؟"},
    {"en": "go on a picnic?", "ar": "ذهبت في نزهة؟"},
    {"en": "stay at home?", "ar": "بقيت في المنزل؟"},
  ];

  // --- Page 9 Data ---
  final List<String> _wordBank = ["went", "bought", "took", "cut", "cooked", "ate", "sat", "said", "were", "was", "made"];
  final List<String?> _storyAnswers = List.generate(11, (_) => null);
  final List<String> _correctStoryOrder = ["went", "bought", "took", "cut", "cooked", "ate", "sat", "said", "was", "was", "were"];
  int _currentStoryWordIndex = 0;

  // --- Page 10 Data ---
  final List<String?> _mapAnswers = ["X", "✓", "✓", "✓", "X"];
  final List<Map<String, String>> _mapQuestionsData = [
    {"en": "Mrs White lives in a house.", "ar": "السيدة وايت تعيش في منزل."},
    {"en": "The mosque is between the park and the police station.", "ar": "المسجد يقع بين المنتزه ومركز الشرطة."},
    {"en": "The restaurant is next to the bakery.", "ar": "المطعم بجانب المخبز."},
    {"en": "The bakery is opposite the school.", "ar": "المخبز مقابل المدرسة."},
    {"en": "There's a car in front of the toy shop.", "ar": "توجد سيارة أمام محل الألعاب."}
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _setupTts();
  }

  Future<void> _setupTts() async {
    await _flutterTts.setLanguage("en-US");
    await _flutterTts.setSpeechRate(0.45);
    _flutterTts.setCompletionHandler(() => setState(() => _currentReadingIndex = -1));
  }

  Future<void> _speak(String text, int index) async {
    setState(() => _currentReadingIndex = index);
    await _flutterTts.speak(text);
  }

  void _moveWordToStory(String selectedWord) {
    if (_currentStoryWordIndex < _storyAnswers.length) {
      if (selectedWord == _correctStoryOrder[_currentStoryWordIndex]) {
        _speak(selectedWord, 50); 
        setState(() {
          _storyAnswers[_currentStoryWordIndex] = selectedWord;
          _currentStoryWordIndex++;
        });
      } else {
        _speak("Try again", 999);
      }
    }
  }

  // ويدجت مساعدة للترجمة الباهتة
  Widget _textWithAr(String en, String ar, {bool isHeading = false, bool isReading = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          en,
          style: TextStyle(
            fontSize: isHeading ? 18 : 15,
            fontWeight: isHeading ? FontWeight.w600 : FontWeight.normal,
            color: isReading ? Colors.orange : Colors.black,
          ),
        ),
        Text(
          ar,
          style: TextStyle(
            fontSize: isHeading ? 13 : 11,
            color: Colors.black.withOpacity(0.2),
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    _extraActivitiesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: InkWell(
          onTap: () => _speak("Unit 1 Homework", 1000),
          child: const Text("Unit 1 - Homework")
        ),
        backgroundColor: Colors.teal,
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.orange,
          tabs: const [
            Tab(text: "Page 8", icon: Icon(Icons.beach_access)),
            Tab(text: "Page 9", icon: Icon(Icons.history_edu)),
            Tab(text: "Page 10", icon: Icon(Icons.map)),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [_buildPage8(), _buildPage9(), _buildPage10()],
      ),
    );
  }

  // --- Page 8 ---
  Widget _buildPage8() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionHeader("1.6", "A  Read and answer the questions.", "أقرأ وأجب على الأسئلة", 80),
          
          Padding(
            padding: const EdgeInsets.only(bottom: 8.0),
            child: Row(
              children: [
                const Spacer(),
                _columnHeader("You", "أنت", 83),
                _columnHeader("Your\npartner", "زميلك", 84),
              ],
            ),
          ),

          ...List.generate(_questionsData.length, (index) {
            bool isReading = _currentReadingIndex == index;
            String en = _questionsData[index]["en"]!;
            String ar = _questionsData[index]["ar"]!;
            return Container(
              color: isReading ? Colors.orange.withOpacity(0.1) : Colors.transparent,
              child: Row(
                children: [
                  Expanded(
                    child: InkWell(
                      onTap: () => _speak(en, index),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        child: _textWithAr(en, ar, isReading: isReading),
                      ),
                    ),
                  ),
                  Checkbox(value: _myAnswers[index], activeColor: Colors.blue, onChanged: (val) => setState(() => _myAnswers[index] = val!)),
                  Checkbox(value: _partnerAnswers[index], activeColor: Colors.blue, onChanged: (val) => setState(() => _partnerAnswers[index] = val!)),
                ],
              ),
            );
          }),
          const Divider(),
          _sectionHeader("D", "Did you and your partner do anything else?", "هل فعلت أنت وزميلك أي شيء آخر؟", 81),
          InkWell(
            onTap: () => _speak(_extraActivitiesController.text, 82),
            child: TextField(
              controller: _extraActivitiesController, 
              enabled: false, 
              style: const TextStyle(color: Colors.blue, fontWeight: FontWeight.bold), 
              maxLines: 2, 
              decoration: const InputDecoration(border: OutlineInputBorder())
            ),
          ),
        ],
      ),
    );
  }

  Widget _columnHeader(String en, String ar, int index) {
    return InkWell(
      onTap: () => _speak(en, index),
      child: SizedBox(
        width: 48, 
        child: Column(
          children: [
            Text(en, textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.blue, fontSize: 10)),
            Text(ar, textAlign: TextAlign.center, style: TextStyle(color: Colors.blue.withOpacity(0.3), fontSize: 8)),
          ],
        ),
      ),
    );
  }

  // --- Page 9 ---
  Widget _buildPage9() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionHeader("1.7", "A  Read and write the missing verbs.", "أقرأ واكتب الأفعال المفقودة", 90),
          Container(
            padding: const EdgeInsets.all(10),
            width: double.infinity,
            decoration: BoxDecoration(border: Border.all(color: Colors.grey, width: 2), borderRadius: BorderRadius.circular(10)),
            child: Wrap(
              spacing: 10,
              runSpacing: 10,
              children: _wordBank.map((word) => ActionChip(
                label: Text(word, style: const TextStyle(fontWeight: FontWeight.bold)),
                backgroundColor: Colors.teal[50],
                onPressed: () => _moveWordToStory(word),
              )).toList(),
            ),
          ),
          const SizedBox(height: 20),
          InkWell(
            onTap: () => _speak("Asma and her brother Fuad like helping their mother...", 91),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RichText(
                  text: TextSpan(
                    style: const TextStyle(color: Colors.black, fontSize: 17, height: 2.2),
                    children: [
                      const TextSpan(text: "Asma and her brother Fuad like helping their mother. Last Friday they "),
                      _storySlot(0),
                      const TextSpan(text: " shopping in the market. First they "),
                      _storySlot(1),
                      const TextSpan(text: " some meat and vegetables. Next they "),
                      _storySlot(2),
                      const TextSpan(text: " the food home. Then Asma "),
                      _storySlot(3),
                      const TextSpan(text: " up the vegetables and her mother "),
                      _storySlot(4),
                      const TextSpan(text: " the meat. Then they all "),
                      _storySlot(5),
                      const TextSpan(text: " a big dinner. After dinner, they "),
                      _storySlot(6),
                      const TextSpan(text: " in the living room. Fuad "),
                      _storySlot(7),
                      const TextSpan(text: " \"The dinner "),
                      _storySlot(8),
                      const TextSpan(text: " delicious.\" Their mother "),
                      _storySlot(9),
                      const TextSpan(text: " very happy because her children "),
                      _storySlot(10),
                      const TextSpan(text: " so helpful."),
                    ],
                  ),
                ),
                Text("أسماء وأخوها فؤاد يحبون مساعدة والدتهم. الجمعة الماضية ذهبوا للتسوق...", style: TextStyle(color: Colors.black.withOpacity(0.2), fontSize: 12)),
              ],
            ),
          ),
          const Divider(height: 50, thickness: 2),
          _sectionHeader("B", "Complete this table.", "أكمل هذا الجدول", 92),
          _buildVerbTableFixed(),
        ],
      ),
    );
  }

  // --- Page 10 ---
  Widget _buildPage10() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionHeader("C", "Write sentences.", "اكتب جُملاً", 100),
          InkWell(
            onTap: () => _speak("Write three things you did yesterday.", 101), 
            child: _textWithAr("Write three things you did yesterday. Use these phrases:", "اكتب ثلاثة أشياء فعلتها بالأمس. استخدم هذه العبارات:")
          ),
          const SizedBox(height: 10),
          _buildSentenceLine("In the morning I helped my mother in the kitchen.", "في الصباح ساعدت أمي في المطبخ.", 102),
          _buildSentenceLine("In the afternoon I played football with my friends.", "في الظهيرة لعبت كرة القدم مع أصدقائي.", 103),
          _buildSentenceLine("In the evening I watched TV and did my homework.", "في المساء شاهدت التلفاز وحللت واجبي.", 104),
          
          const SizedBox(height: 30),
          const Divider(thickness: 2),

          _sectionHeader("1.8", "A  Look, read and do.", "انظر، أقرأ وافعل", 105),
          
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(border: Border.all(color: Colors.black, width: 2), color: Colors.grey[100]),
            child: Column(
              children: [
                Row(children: [_mapBuilding("Police\nStation", "مركز الشرطة", 106, flex: 2), const SizedBox(width: 40), _mapBuilding("Supermarket", "سوبرماركت", 107), _mapBuilding("Restaurant", "مطعم", 108), const SizedBox(width: 20), _mapBuilding("Car Park", "موقف سيارات", 109)]),
                const SizedBox(height: 10),
                Row(children: [_mapBuilding("Mosque", "مسجد", 110, flex: 2), const SizedBox(width: 40), _mapBuilding("Bakery", "مخبز", 111), _mapBuilding("Jewellery\nShop", "محل مجوهرات", 112, color: Colors.yellow[100]), _mapBuilding("Bookshop", "مكتبة", 113), _mapBuilding("Take-away", "طعام سفري", 114)]),
                const SizedBox(height: 10),
                Row(children: [_mapBuilding("Park", "منتزه", 115, flex: 2, color: Colors.green[100]), const SizedBox(width: 40), _mapBuilding("Boutique", "بوتيك", 116), _mapBuilding("Bank", "بنك", 117), _mapBuilding("Toy Shop", "محل ألعاب", 118), _mapBuilding("Block of flats", "عمارة شقق", 119, flex: 2)]),
                const SizedBox(height: 10),
                Row(mainAxisAlignment: MainAxisAlignment.center, children: [_mapBuilding("School", "مدرسة", 120, flex: 4, color: Colors.orange[50])]),
              ],
            ),
          ),
          
          const SizedBox(height: 20),
          InkWell(onTap: () => _speak("Yes or No", 121), child: const Text("Yes = ✓      No = X", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16))),
          const SizedBox(height: 15),

          ...List.generate(_mapQuestionsData.length, (index) {
            bool isReading = _currentReadingIndex == (index + 200);
            String en = _mapQuestionsData[index]["en"]!;
            String ar = _mapQuestionsData[index]["ar"]!;
            return Container(
              padding: const EdgeInsets.symmetric(vertical: 4),
              color: isReading ? Colors.orange.withOpacity(0.1) : Colors.transparent,
              child: Row(
                children: [
                  Text("${index + 1}  ", style: const TextStyle(fontWeight: FontWeight.bold)),
                  Expanded(
                    child: InkWell(
                      onTap: () => _speak("$en. Answer is ${_mapAnswers[index] == "✓" ? "Yes" : "No"}", index + 200),
                      child: _textWithAr(en, ar, isReading: isReading),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(border: Border.all(color: Colors.blue), borderRadius: BorderRadius.circular(5)),
                    child: Text(_mapAnswers[index] ?? "", style: const TextStyle(color: Colors.blue, fontWeight: FontWeight.bold, fontSize: 18)),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  // --- Helpers ---
  TextSpan _storySlot(int index) {
    return TextSpan(
      text: _storyAnswers[index] ?? " ________ ",
      style: TextStyle(color: _storyAnswers[index] == null ? Colors.grey : Colors.blue, fontWeight: FontWeight.bold, decoration: TextDecoration.underline),
    );
  }

  Widget _buildVerbTableFixed() {
    final verbs = [
      ["help", "helped", "يساعد / ساعد"], 
      ["watch", "watched", "يشاهد / شاهد"], 
      ["buy", "bought", "يشتري / اشترى"], 
      ["make", "made", "يصنع / صنع"], 
      ["go", "went", "يذهب / ذهب"], 
      ["do", "did", "يفعل / فعل"], 
      ["eat", "ate", "يأكل / أكل"], 
      ["sit", "sat", "يجلس / جلس"], 
      ["say", "said", "يقول / قال"]
    ];
    return Table(
      border: TableBorder.all(color: Colors.black, width: 1.5),
      children: [
        const TableRow(decoration: BoxDecoration(color: Color(0xFFE0F2F1)), children: [Padding(padding: EdgeInsets.all(10), child: Text("Infinitive")), Padding(padding: EdgeInsets.all(10), child: Text("Past tense"))]),
        ...verbs.map((v) => TableRow(children: [
          InkWell(onTap: () => _speak(v[0], 300), child: Padding(padding: const EdgeInsets.all(10), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(v[0]), Text(v[2].split(' / ')[0], style: TextStyle(color: Colors.black.withOpacity(0.2), fontSize: 10))]))),
          InkWell(onTap: () => _speak(v[1], 301), child: Padding(padding: const EdgeInsets.all(10), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(v[1], style: const TextStyle(color: Colors.blue, fontWeight: FontWeight.bold)), Text(v[2].split(' / ')[1], style: TextStyle(color: Colors.blue.withOpacity(0.2), fontSize: 10))]))),
        ])),
      ],
    );
  }

  Widget _buildSentenceLine(String en, String ar, int index) {
    return InkWell(
      onTap: () => _speak(en, index),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        width: double.infinity,
        decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: Colors.grey))),
        child: _textWithAr(en, ar, isReading: _currentReadingIndex == index),
      ),
    );
  }

  Widget _mapBuilding(String name, String ar, int index, {int flex = 1, Color? color}) {
    return Expanded(
      flex: flex,
      child: InkWell(
        onTap: () => _speak(name, index),
        child: Container(
          margin: const EdgeInsets.all(1),
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(border: Border.all(color: Colors.black54), color: color ?? Colors.white),
          child: Column(
            children: [
              Text(name, textAlign: TextAlign.center, style: const TextStyle(fontSize: 8, fontWeight: FontWeight.bold)),
              Text(ar, textAlign: TextAlign.center, style: TextStyle(fontSize: 7, color: Colors.black.withOpacity(0.2))),
            ],
          ),
        ),
      ),
    );
  }

  Widget _sectionHeader(String num, String title, String ar, int index) {
    return InkWell(
      onTap: () => _speak(title, index),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(num, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.teal)),
            const SizedBox(width: 10),
            Expanded(child: _textWithAr(title, ar, isHeading: true)),
          ],
        ),
      ),
    );
  }
}