import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class VocabularyHomeworkPage extends StatefulWidget {
  final Color themeColor;
  const VocabularyHomeworkPage({super.key, this.themeColor = Colors.blue});

  @override
  State<VocabularyHomeworkPage> createState() => _VocabularyHomeworkPageState();
}

class _VocabularyHomeworkPageState extends State<VocabularyHomeworkPage> with SingleTickerProviderStateMixin {
  final FlutterTts flutterTts = FlutterTts();
  late TabController _tabController;
  int? start, end;
  String activeText = "";

  // متغيرات حالة التوصيل بالألوان
  String? selectedWord; 
  Map<String, String> selectedMatches = {}; // تخزين التوصيلات الناجحة
  Map<String, bool?> isCorrect = {};

  @override
  void initState() {
    super.initState();
    // تم ضبط الطول على 2 (صفحة الأفعال وصفحة الأرقام)
    _tabController = TabController(length: 2, vsync: this);
    _setupTts();
  }

  void _setupTts() {
    flutterTts.setLanguage("en-US");
    flutterTts.setSpeechRate(0.4);
    flutterTts.setProgressHandler((text, start, end, word) => setState(() {
          this.start = start;
          this.end = end;
        }));
    flutterTts.setCompletionHandler(() => setState(() {
          start = null;
          end = null;
          activeText = "";
        }));
  }

  Future<void> _speak(String text) async {
    setState(() { activeText = text; });
    await flutterTts.stop();
    await flutterTts.speak(text);
  }

  List<TextSpan> _buildHighlight(String text, {Color defaultColor = Colors.black}) {
    if (activeText == text && start != null && end != null && end! <= text.length) {
      return [
        TextSpan(text: text.substring(0, start), style: TextStyle(color: defaultColor)),
        TextSpan(
          text: text.substring(start!, end!),
          style: TextStyle(color: Colors.white, backgroundColor: widget.themeColor, fontWeight: FontWeight.bold),
        ),
        TextSpan(text: text.substring(end!), style: TextStyle(color: defaultColor)),
      ];
    }
    return [TextSpan(text: text, style: TextStyle(color: defaultColor))];
  }

  List<TextSpan> _buildHighlightInChain(String currentVerb, String fullChain) {
    if (activeText == fullChain && start != null && end != null) {
      String currentlySpokenWord = fullChain.substring(start!, end!).trim().toLowerCase();
      if (currentlySpokenWord == currentVerb.toLowerCase()) {
        return [
          TextSpan(
            text: currentVerb,
            style: TextStyle(color: Colors.white, backgroundColor: widget.themeColor, fontWeight: FontWeight.bold),
          )
        ];
      }
    }
    return [TextSpan(text: currentVerb, style: const TextStyle(color: Colors.black))];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Unit 1: Lessons 1.2 & 1.5", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: widget.themeColor,
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.white,
          tabs: const [
            Tab(text: "30 Verbs"),
            Tab(text: "Numbers & Skills"),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildIrregularVerbsPage(),
          _buildNumbersAndCategoriesPage(),
        ],
      ),
    );
  }

  // --- 1. صفحة الأفعال الشاذة ---
  Widget _buildIrregularVerbsPage() {
    final List<Map<String, dynamic>> verbs = [
      {'v1': 'Go', 'v2': 'Went', 'v3': 'Gone', 'a': 'يذهب', 'i': Icons.directions_run},
      {'v1': 'Eat', 'v2': 'Ate', 'v3': 'Eaten', 'a': 'يأكل', 'i': Icons.restaurant},
      {'v1': 'See', 'v2': 'Saw', 'v3': 'Seen', 'a': 'يرى', 'i': Icons.visibility},
      {'v1': 'Do', 'v2': 'Did', 'v3': 'Done', 'a': 'يفعل', 'i': Icons.task_alt},
      {'v1': 'Speak', 'v2': 'Spoke', 'v3': 'Spoken', 'a': 'يتحدث', 'i': Icons.record_voice_over},
      {'v1': 'Write', 'v2': 'Wrote', 'v3': 'Written', 'a': 'يكتب', 'i': Icons.history_edu},
      {'v1': 'Come', 'v2': 'Came', 'v3': 'Come', 'a': 'يأتي', 'i': Icons.login},
      {'v1': 'Drink', 'v2': 'Drank', 'v3': 'Drunk', 'a': 'يشرب', 'i': Icons.local_drink},
      {'v1': 'Give', 'v2': 'Gave', 'v3': 'Given', 'a': 'يعطي', 'i': Icons.card_giftcard},
      {'v1': 'Take', 'v2': 'Took', 'v3': 'Taken', 'a': 'يأخذ', 'i': Icons.back_hand},
      {'v1': 'Run', 'v2': 'Ran', 'v3': 'Run', 'a': 'يجري', 'i': Icons.directions_run},
      {'v1': 'Know', 'v2': 'Knew', 'v3': 'Known', 'a': 'يعرف', 'i': Icons.psychology},
      {'v1': 'Break', 'v2': 'Broke', 'v3': 'Broken', 'a': 'يكسر', 'i': Icons.heart_broken},
      {'v1': 'Buy', 'v2': 'Bought', 'v3': 'Bought', 'a': 'يشتري', 'i': Icons.shopping_cart},
      {'v1': 'Bring', 'v2': 'Brought', 'v3': 'Brought', 'a': 'يحضر', 'i': Icons.handyman},
      {'v1': 'Build', 'v2': 'Built', 'v3': 'Built', 'a': 'يبني', 'i': Icons.architecture},
      {'v1': 'Sleep', 'v2': 'Slept', 'v3': 'Slept', 'a': 'ينام', 'i': Icons.bedtime},
      {'v1': 'Read', 'v2': 'Read', 'v3': 'Read', 'a': 'يقرأ', 'i': Icons.book},
      {'v1': 'Say', 'v2': 'Said', 'v3': 'Said', 'a': 'يقول', 'i': Icons.chat},
      {'v1': 'Make', 'v2': 'Made', 'v3': 'Made', 'a': 'يصنع', 'i': Icons.precision_manufacturing},
      {'v1': 'Drive', 'v2': 'Drove', 'v3': 'Driven', 'a': 'يقود', 'i': Icons.directions_car},
      {'v1': 'Think', 'v2': 'Thought', 'v3': 'Thought', 'a': 'يفكر', 'i': Icons.lightbulb},
      {'v1': 'Forget', 'v2': 'Forgot', 'v3': 'Forgotten', 'a': 'ينسى', 'i': Icons.question_mark},
      {'v1': 'Feel', 'v2': 'Felt', 'v3': 'Felt', 'a': 'يشعر', 'i': Icons.favorite},
      {'v1': 'Become', 'v2': 'Became', 'v3': 'Become', 'a': 'يصبح', 'i': Icons.auto_awesome},
      {'v1': 'Begin', 'v2': 'Began', 'v3': 'Begun', 'a': 'يبدأ', 'i': Icons.play_arrow},
      {'v1': 'Tell', 'v2': 'Told', 'v3': 'Told', 'a': 'يخبر', 'i': Icons.announcement},
      {'v1': 'Keep', 'v2': 'Kept', 'v3': 'Kept', 'a': 'يحافظ', 'i': Icons.inventory},
      {'v1': 'Leave', 'v2': 'Left', 'v3': 'Left', 'a': 'يغادر', 'i': Icons.logout},
      {'v1': 'Stand', 'v2': 'Stood', 'v3': 'Stood', 'a': 'يقف', 'i': Icons.accessibility_new},
    ];

    return ListView(
      padding: const EdgeInsets.all(12),
      children: [
        _sectionTitle("Irregular Verbs (V1, V2, V3)"),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            childAspectRatio: 0.52,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
          ),
          itemCount: verbs.length,
          itemBuilder: (context, index) => _verbCard(verbs[index]),
        ),
      ],
    );
  }

  Widget _verbCard(Map<String, dynamic> item) {
    String fullChain = "${item['v1']} ${item['v2']} ${item['v3']}";
    return Container(
      decoration: _cardDecoration(),
      child: InkWell(
        onTap: () => _speak(fullChain),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Icon(item['i'], color: widget.themeColor, size: 24),
            Text(item['a'], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.blueGrey)),
            _verbText(item['v1'], fullChain),
            _verbText(item['v2'], fullChain),
            _verbText(item['v3'], fullChain),
          ],
        ),
      ),
    );
  }

  Widget _verbText(String verb, String fullChain) {
    return FittedBox(
      child: RichText(
        text: TextSpan(
          children: _buildHighlightInChain(verb, fullChain),
          style: const TextStyle(color: Colors.black, fontSize: 14, fontWeight: FontWeight.w500),
        ),
      ),
    );
  }

  // --- 2. الصفحة الثانية: التوصيل بالألوان (علوي) و التصنيف (سفلي) ---
  Widget _buildNumbersAndCategoriesPage() {
    final List<Map<String, String>> wordsList = [
      {'word': 'one', 'num': '1'}, {'word': 'two', 'num': '2'},
      {'word': 'three', 'num': '3'}, {'word': 'four', 'num': '4'},
      {'word': 'five', 'num': '5'}, {'word': 'six', 'num': '6'},
      {'word': 'seven', 'num': '7'}, {'word': 'eight', 'num': '8'},
      {'word': 'nine', 'num': '9'}, {'word': 'ten', 'num': '10'},
      {'word': 'eleven', 'num': '11'}, {'word': 'twelve', 'num': '12'},
      {'word': 'thirteen', 'num': '13'}, {'word': 'fourteen', 'num': '14'},
      {'word': 'fifteen', 'num': '15'},
    ];

    // أرقام مبعثرة للجانب الأيمن
    final List<String> shuffledNumbers = ["3", "1", "5", "2", "4", "10", "6", "9", "7", "8", "12", "15", "11", "14", "13"];

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _sectionTitle("1.2 A: Color Match Challenge"),
        const Center(child: Text("1. Tap a word ➔ 2. Tap its number", style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.blue))),
        const SizedBox(height: 20),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // عمود الكلمات (اليسار)
            Expanded(
              child: Column(
                children: wordsList.map((item) {
                  bool isMatched = selectedMatches.containsKey(item['word']);
                  bool isCurrent = selectedWord == item['word'];
                  
                  return GestureDetector(
                    onTap: () {
                      _speak(item['word']!);
                      setState(() { selectedWord = item['word']; });
                    },
                    child: Container(
                      width: double.infinity,
                      margin: const EdgeInsets.symmetric(vertical: 4),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: isMatched ? Colors.green.withOpacity(0.2) : (isCurrent ? widget.themeColor.withOpacity(0.1) : Colors.white),
                        border: Border.all(color: isMatched ? Colors.green : (isCurrent ? widget.themeColor : Colors.grey.shade300), width: 2),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Center(
                        child: RichText(
                          text: TextSpan(children: _buildHighlight(item['word']!), style: const TextStyle(fontSize: 16, color: Colors.black, fontWeight: FontWeight.bold))
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(width: 25),
            // عمود الأرقام (اليمين)
            Expanded(
              child: Column(
                children: shuffledNumbers.map((numValue) {
                  // فحص إذا كان هذا الرقم قد تم توصيله بكلمة صحيحة
                  bool isMatched = selectedMatches.containsValue(numValue);

                  return GestureDetector(
                    onTap: () {
                      if (selectedWord != null) {
                        // ابحث عن الرقم الصحيح للكلمة المختارة حالياً
                        var correctData = wordsList.firstWhere((w) => w['word'] == selectedWord);
                        if (correctData['num'] == numValue) {
                          setState(() {
                            selectedMatches[selectedWord!] = numValue;
                            selectedWord = null; // نجح التوصيل، امسح الاختيار
                          });
                        } else {
                          // إجابة خاطئة (اختياري: يمكن إضافة اهتزاز أو لون أحمر مؤقت)
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text("Try again! Wrong number."), duration: Duration(milliseconds: 500))
                          );
                        }
                      }
                    },
                    child: Container(
                      width: double.infinity,
                      margin: const EdgeInsets.symmetric(vertical: 4),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: isMatched ? Colors.green.withOpacity(0.2) : Colors.white,
                        border: Border.all(color: isMatched ? Colors.green : Colors.grey.shade300, width: 2),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Center(
                        child: Text(numValue, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ),

        const Divider(height: 60, thickness: 2),

        // الجزء السفلي (كما هو مطلوب دون تغيير)
        _sectionTitle("B: Read, Think and Write"),
        const Center(child: Text("T = Transport | F = Family", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.redAccent, fontSize: 16))),
        const SizedBox(height: 20),
        
        _buildCategoryGrid(), 
        const SizedBox(height: 40),
      ],
    );
  }

  Widget _buildCategoryGrid() {
    final List<Map<String, String>> categories = [
      {'name': 'mother', 'cat': 'F'}, {'name': 'bus', 'cat': 'T'}, {'name': 'bicycle', 'cat': 'T'},
      {'name': 'father', 'cat': 'F'}, {'name': 'plane', 'cat': 'T'}, {'name': 'sister', 'cat': 'F'},
      {'name': 'car', 'cat': 'T'}, {'name': 'brother', 'cat': 'F'}, {'name': 'boat', 'cat': 'T'},
    ];

    return Wrap(
      spacing: 15,
      runSpacing: 20,
      alignment: WrapAlignment.center,
      children: categories.map((c) {
        String id = "cat_${c['name']}";
        return Container(
          width: MediaQuery.of(context).size.width * 0.28,
          padding: const EdgeInsets.all(8),
          decoration: _cardDecoration(),
          child: Column(
            children: [
              InkWell(
                onTap: () => _speak(c['name']!),
                child: RichText(
                  text: TextSpan(children: _buildHighlight(c['name']!), style: const TextStyle(fontSize: 14, color: Colors.black, fontWeight: FontWeight.w500))
                ),
              ),
              const SizedBox(height: 5),
              TextField(
                textAlign: TextAlign.center,
                maxLength: 1,
                textCapitalization: TextCapitalization.characters,
                decoration: const InputDecoration(counterText: "", hintText: "_", isDense: true),
                onChanged: (v) => setState(() => isCorrect[id] = v.toUpperCase() == c['cat']),
              ),
              if (isCorrect[id] != null)
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Icon(isCorrect[id]! ? Icons.check_circle : Icons.cancel, color: isCorrect[id]! ? Colors.green : Colors.red, size: 20),
                ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _sectionTitle(String title) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 15), 
    child: Center(child: Text(title, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: widget.themeColor)))
  );

  BoxDecoration _cardDecoration() => BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(12),
    border: Border.all(color: Colors.grey.shade200),
    boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 4, offset: const Offset(0, 2))],
  );

  @override
  void dispose() {
    _tabController.dispose();
    flutterTts.stop();
    super.dispose();
  }
}