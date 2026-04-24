import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

// المكون الرئيسي الذي يدير التنقل بين صفحات الواجب
class TimSalehWorkbookPage extends StatefulWidget {
  final Color themeColor;
  const TimSalehWorkbookPage({super.key, required this.themeColor});

  @override
  State<TimSalehWorkbookPage> createState() => _TimSalehWorkbookPageState();
}

class _TimSalehWorkbookPageState extends State<TimSalehWorkbookPage> {
  int _currentPageIndex = 0;

  @override
  Widget build(BuildContext context) {
    // قائمة الصفحات الأربعة
    final List<Widget> pages = [
      Page13Content(themeColor: widget.themeColor), // صفحتك الأصلية
      const WorkbookPage10(),
      const WorkbookPage11(),
      const WorkbookPage12(),
    ];

    return Scaffold(
      body: pages[_currentPageIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentPageIndex,
        selectedItemColor: widget.themeColor,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        onTap: (index) => setState(() => _currentPageIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.looks_one), label: "P.13"),
          BottomNavigationBarItem(icon: Icon(Icons.looks_two), label: "P.10"),
          BottomNavigationBarItem(icon: Icon(Icons.looks_3), label: "P.11"),
          BottomNavigationBarItem(icon: Icon(Icons.looks_4), label: "P.12"),
        ],
      ),
    );
  }
}

// --- مكوّن مشترك (Mixin) لإدارة النطق وتلوين النص في كل الصفحات ---
mixin TtsHelper<T extends StatefulWidget> on State<T> {
  final FlutterTts flutterTts = FlutterTts();
  String? currentlySpeakingId;
  int? start, end;

  void initTts() {
    flutterTts.setLanguage("en-US");
    flutterTts.setSpeechRate(0.4);
    flutterTts.setProgressHandler((text, s, e, word) {
      if (mounted) setState(() { start = s; end = e; });
    });
    flutterTts.setCompletionHandler(() {
      if (mounted) setState(() { currentlySpeakingId = null; start = null; end = null; });
    });
  }

  void speak(String id, String text) async {
    await flutterTts.stop();
    setState(() { currentlySpeakingId = id; start = 0; end = 0; });
    await flutterTts.speak(text);
  }

  Widget buildHighlightedText(String text, String id, {double fontSize = 16, bool isTitle = false}) {
    bool isSpeaking = currentlySpeakingId == id;
    if (!isSpeaking || start == null || end == null) {
      return Text(text, style: TextStyle(fontSize: fontSize, fontWeight: isTitle ? FontWeight.bold : FontWeight.normal));
    }
    // تأمين الحدود
    int safeStart = start!.clamp(0, text.length);
    int safeEnd = end!.clamp(0, text.length);

    return RichText(
      text: TextSpan(
        style: TextStyle(color: Colors.black, fontSize: fontSize, fontWeight: isTitle ? FontWeight.bold : FontWeight.normal),
        children: [
          TextSpan(text: text.substring(0, safeStart)),
          TextSpan(text: text.substring(safeStart, safeEnd), style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
          TextSpan(text: text.substring(safeEnd)),
        ],
      ),
    );
  }
}

// --- محتوى الصفحة 13 (التي صممناها سابقاً) ---
class Page13Content extends StatefulWidget {
  final Color themeColor;
  const Page13Content({super.key, required this.themeColor});

  @override
  State<Page13Content> createState() => _Page13ContentState();
}

class _Page13ContentState extends State<Page13Content> with TtsHelper {
  final Map<String, String> quizData = {
    "A": "I live in a house behind the Post Office.",
    "C": "I have got two brothers and one sister.",
    "E": "I like listening to cassettes.",
    "G": "My family goes to the park every Thursday.",
    "B": "My house is next to the supermarket.",
    "D": "I have got one brother and two sisters.",
    "F": "My favourite pastime is playing football.",
    "H": "We go to the beach every Thursday.",
  };

  final List<Map<String, dynamic>> wordTreeData = [
    {"num": "1", "icon": Icons.fence, "answer": "WALL", "name": "Wall"},
    {"num": "2", "icon": Icons.filter_7, "answer": "SEVEN", "name": "Seven"},
    {"num": "3", "icon": Icons.chair_alt, "answer": "UNDER", "name": "Under the table"},
    {"num": "4", "icon": Icons.airplanemode_active, "answer": "PLANE", "name": "Plane"},
    {"num": "5", "icon": Icons.bakery_dining, "answer": "CHEESE", "name": "Cheese"},
    {"num": "6", "icon": Icons.view_headline, "answer": "SHELF", "name": "Shelf"},
    {"num": "7", "icon": Icons.door_front_door, "answer": "DOOR", "name": "Door"},
    {"num": "8", "icon": Icons.lightbulb, "answer": "BULB", "name": "Light bulb"},
    {"num": "9", "icon": Icons.pedal_bike, "answer": "BIKE", "name": "Bicycle"},
  ];

  @override
  void initState() { super.initState(); initTts(); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Workbook - Page 13"), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionHeader("1.12", "A  Read and do."),
            _buildQuizGrid(),
            const SizedBox(height: 30),
            _buildSectionHeader("1.12", "B  Look and write."),
            _buildWordTree(),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String num, String title) {
    return Row(
      children: [
        Container(padding: const EdgeInsets.all(4), color: Colors.grey[300], child: Text(num)),
        const SizedBox(width: 10),
        Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
      ],
    );
  }

  Widget _buildQuizGrid() {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, childAspectRatio: 3),
      itemCount: quizData.length,
      itemBuilder: (context, index) {
        String key = quizData.keys.elementAt(index);
        return GestureDetector(
          onTap: () => speak(key, quizData[key]!),
          child: Row(children: [Text("$key ___ "), Expanded(child: buildHighlightedText(quizData[key]!, key, fontSize: 12))]),
        );
      },
    );
  }

  Widget _buildWordTree() {
    return Column(
      children: [
        ...wordTreeData.map((item) => Row(
          children: [
            IconButton(icon: Icon(item['icon']), onPressed: () => speak(item['num'], item['name'])),
            ...List.generate(item['answer'].length, (i) => Container(
              width: 25, height: 25, margin: const EdgeInsets.all(2),
              decoration: BoxDecoration(border: Border.all(), color: i == 1 ? Colors.grey[300] : Colors.white),
              child: Center(child: Text(item['answer'][i])),
            ))
          ],
        )),
        const Row(children: [SizedBox(width: 65), Icon(Icons.arrow_upward), Text("What day is this?")])
      ],
    );
  }
}

// --- صفحة 10: تصنيف الكلمات ---
// --- صفحة 10 المحدثة: تصنيف الكلمات التفاعلي ---
class WorkbookPage10 extends StatefulWidget {
  const WorkbookPage10({super.key});
  @override
  State<WorkbookPage10> createState() => _WorkbookPage10State();
}

class _WorkbookPage10State extends State<WorkbookPage10> with TtsHelper {
  // قائمة الكلمات مع ترجمتها
  final Map<String, String> wordTranslations = {
    "bookshop": "مكتبة", "living room": "غرفة المعيشة", "carpet": "سجادة",
    "hall": "صالة", "sofa": "أريكة", "kitchen": "مطبخ",
    "bakery": "مخبز", "pictures": "صور", "post office": "مكتب البريد",
    "stairs": "درج", "police station": "مركز شرطة", "curtains": "ستائر",
    "bedroom": "غرفة نوم", "supermarket": "سوبر ماركت", "cushion": "وسادة"
  };

  // توزيع الكلمات الصحيح
  final Map<String, List<String>> correctCategories = {
    "Places": ["bookshop", "bakery", "post office", "police station", "supermarket"],
    "Rooms": ["living room", "hall", "kitchen", "stairs", "bedroom"],
    "Furniture": ["carpet", "sofa", "pictures", "curtains", "cushion"]
  };

  // حالة الكلمات الحالية (أين توجد كل كلمة؟)
  List<String> availableWords = [];
  Map<String, List<String>> userSelections = {
    "Places": [],
    "Rooms": [],
    "Furniture": []
  };

  @override
  void initState() {
    super.initState();
    initTts();
    availableWords = wordTranslations.keys.toList();
  }

  void _moveWord(String word, String category) {
    // التأكد من صحة التصنيف قبل النقل (اختياري: يمكنك جعلها تنقل حتى لو خطأ ثم تصحح)
    if (correctCategories[category]!.contains(word)) {
      setState(() {
        availableWords.remove(word);
        userSelections[category]!.add(word);
      });
      speak(word, word);
    } else {
      // نطق الكلمة فقط مع تنبيه بسيط إذا كانت في المكان الخطأ
      speak(word, "No, try again");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: const Text("Workbook - Page 10"),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => setState(() {
              availableWords = wordTranslations.keys.toList();
              userSelections = {"Places": [], "Rooms": [], "Furniture": []};
            }),
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Click the word to sort it into the right box:",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 15),
            
            // منطقة الكلمات المتاحة
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                children: availableWords.map((word) {
                  return ActionChip(
                    backgroundColor: Colors.blue.shade50,
                    label: Column(
                      children: [
                        Text(word, style: const TextStyle(fontWeight: FontWeight.bold)),
                        Text(wordTranslations[word]!, 
                          style: TextStyle(fontSize: 10, color: Colors.grey.shade500)),
                      ],
                    ),
                    onPressed: () {
                      // إظهار قائمة لاختيار التصنيف عند النقر
                      _showCategoryPicker(word);
                    },
                  );
                }).toList(),
              ),
            ),
            
            const SizedBox(height: 25),

            // صناديق التصنيف
            _buildCategoryBox("Places", Colors.green, "أماكن"),
            _buildCategoryBox("Rooms", Colors.orange, "غرف البيت"),
            _buildCategoryBox("Furniture", Colors.purple, "أثاث"),
          ],
        ),
      ),
    );
  }

  void _showCategoryPicker(String word) {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: userSelections.keys.map((cat) {
              return ListTile(
                title: Text(cat),
                onTap: () {
                  Navigator.pop(context);
                  _moveWord(word, cat);
                },
              );
            }).toList(),
          ),
        );
      },
    );
  }

  Widget _buildCategoryBox(String title, Color color, String arabicTitle) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      width: double.infinity,
      decoration: BoxDecoration(
        color: color.withOpacity(0.05),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: color.withOpacity(0.3), width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
            decoration: BoxDecoration(
              color: color,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(12),
                bottomRight: Radius.circular(20),
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                const SizedBox(width: 8),
                Text(arabicTitle, style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 12)),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: userSelections[title]!.isEmpty 
                ? [Text("No items yet...", style: TextStyle(color: Colors.grey.shade400, fontSize: 12))]
                : userSelections[title]!.map((item) {
                    return Chip(
                      label: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          buildHighlightedText(item, item, fontSize: 14),
                          const SizedBox(width: 5),
                          Text("(${wordTranslations[item]})", 
                            style: const TextStyle(fontSize: 10, color: Colors.grey)),
                        ],
                      ),
                      onDeleted: () {
                        setState(() {
                          userSelections[title]!.remove(item);
                          availableWords.add(item);
                        });
                      },
                      deleteIcon: const Icon(Icons.cancel, size: 16),
                    );
                  }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}

 

// --- صفحة 11: الجمل ---
// --- صفحة 11 المحدثة: وصف الغرفة مع معاينة الصورة ---
class WorkbookPage11 extends StatefulWidget {
  const WorkbookPage11({super.key});
  @override
  State<WorkbookPage11> createState() => _WorkbookPage11State();
}

class _WorkbookPage11State extends State<WorkbookPage11> with TtsHelper {
  // قائمة الجمل المقترحة لوصف الغرفة بناءً على القاعدة
  final List<Map<String, String>> grammarSentences = [
    {"en": "There is a television in the room.", "ar": "يوجد تلفاز في الغرفة"},
    {"en": "There is a clock on the wall.", "ar": "يوجد ساعة على الحائط"},
    {"en": "There are two armchairs next to the sofa.", "ar": "يوجد كرسيان بجانب الأريكة"},
    {"en": "There is a rug on the floor.", "ar": "يوجد سجادة على الأرض"},
    {"en": "There are some pictures on the wall.", "ar": "يوجد بعض الصور على الحائط"},
  ];

  @override
  void initState() {
    super.initState();
    initTts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Workbook - Page 11")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. قسم شرح القاعدة بشكل مبسط للطالب
            _buildGrammarCard(),
            const SizedBox(height: 20),

            // 2. قسم عرض الصورة (مساحة الصورة المطلوبة)
            const Text("Look at the picture:", style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            _buildImagePlaceholder(), // هنا تضاف الصورة

            const SizedBox(height: 20),

            // 3. قسم التمارين والجمل
            const Text("Write and Listen about the room:", style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            ...grammarSentences.map((item) => _buildSentenceTile(item)),
          ],
        ),
      ),
    );
  }

  // شرح القاعدة
  Widget _buildGrammarCard() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.blue.shade200),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Grammar: There is / There are", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue)),
          Divider(),
          Text("• There is + [Singular/مفرد] (e.g., a clock)", style: TextStyle(fontSize: 13)),
          Text("• There are + [Plural/جمع] (e.g., two chairs)", style: TextStyle(fontSize: 13)),
        ],
      ),
    );
  }

  // --- مكان إضافة الصورة وتحديد الأبعاد ---
  Widget _buildImagePlaceholder() {
    return Container(
      width: double.infinity, // يأخذ عرض الشاشة بالكامل مع الحواف
      height: 250, // الطول المناسب للصورة كما في الكتاب
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.grey.shade400),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(15),
        child: Image.asset(
          'assets/images/image/Gemini_Generated_Image_sefqn9sefqn9sefq.png', // <--- رابط الصورة هنا (مسار محلي)
          fit: BoxFit.cover, // لتغطية المساحة بشكل متناسق
          errorBuilder: (context, error, stackTrace) {
            return const Center(child: Text(" "));
          },
        ),
      ),
    );
  }

  Widget _buildSentenceTile(Map<String, String> item) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        title: buildHighlightedText(item['en']!, item['en']!),
        subtitle: Text(item['ar']!, style: const TextStyle(color: Colors.grey, fontSize: 12)),
        trailing: const Icon(Icons.volume_up, color: Colors.blue),
        onTap: () => speak(item['en']!, item['en']!),
      ),
    );
  }
}

// --- صفحة 12: فك الشفرة ---
// --- صفحة 9 المحدثة: فك الشفرة، المحادثة، وترتيب الجمل ---
// --- صفحة 12 المحدثة مع تصحيح لغة البرمجة (String Interpolation) ---
class WorkbookPage12 extends StatefulWidget {
  const WorkbookPage12({super.key});
  @override
  State<WorkbookPage12> createState() => _WorkbookPage12State();
}

class _WorkbookPage12State extends State<WorkbookPage12> with TtsHelper {
  final List<Map<String, String>> scrambledWords = [
    {"id": "a1", "scrambled": "1  oghospitalm", "answer": "hospital"},
    {"id": "a2", "scrambled": "2  nsolbeachre", "answer": "beach"},
    {"id": "a3", "scrambled": "3  eizmosquek", "answer": "mosque"},
    {"id": "a4", "scrambled": "4  drestauranti", "answer": "restaurant"},
    {"id": "a5", "scrambled": "5  sutbankoms", "answer": "bank"},
    {"id": "a6", "scrambled": "6  ceflatlruan", "answer": "cafeteria"},
  ];

  final List<Map<String, String>> reorderSentences = [
    {"id": "c1", "words": "is / Najeeb / his father's car / washing", "correct": "Najeeb is washing his father's car."},
    {"id": "c2", "words": "talking / are / Hassan and Fuad / to their friend", "correct": "Hassan and Fuad are talking to their friend."},
  ];

  @override
  void initState() {
    super.initState();
    initTts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Workbook - Page 12")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionHeader("1.9", "A  Find the places.", "a_title"),
            const SizedBox(height: 10),
            ...scrambledWords.map((item) => _buildScrambledTile(item)),

            const Divider(height: 40),

            _buildSectionHeader("1.9", "B  Read and talk.", "b_title"),
            const SizedBox(height: 10),
            _buildPhoneConversation(),

            const Divider(height: 40),

            _buildSectionHeader("1.9", "C  Re-order and write.", "c_title"),
            const SizedBox(height: 10),
            ...reorderSentences.map((item) => _buildReorderTile(item)),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String num, String title, String id) {
    return GestureDetector(
      onTap: () => speak(id, title),
      child: Row(
        children: [
          Container(padding: const EdgeInsets.all(4), color: Colors.grey[300], child: Text(num)),
          const SizedBox(width: 10),
          Expanded(child: buildHighlightedText(title, id, isTitle: true, fontSize: 18)),
        ],
      ),
    );
  }

  Widget _buildScrambledTile(Map<String, String> item) {
    // تم تصحيح الدمج هنا باستخدام ${item['id']}s بدلاً من علامة +
    final String scrambledId = "${item['id']}s"; 
    final String answerId = "${item['id']}a";

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: GestureDetector(
              onTap: () => speak(scrambledId, item['scrambled']!),
              child: buildHighlightedText(item['scrambled']!, scrambledId, fontSize: 14),
            ),
          ),
          const Icon(Icons.arrow_forward, size: 16, color: Colors.grey),
          Expanded(
            flex: 2,
            child: GestureDetector(
              onTap: () => speak(answerId, item['answer']!),
              child: Container(
                margin: const EdgeInsets.only(left: 10),
                decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: Colors.blue))),
                child: buildHighlightedText(item['answer']!, answerId, fontSize: 14),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPhoneConversation() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: Colors.yellow.shade50, borderRadius: BorderRadius.circular(10)),
      child: Column(
        children: [
          _buildChatLine("q1", "○  Is Saleh in?", Icons.phone),
          _buildChatLine("ans1", "●  No. He's at the supermarket.", Icons.person),
          _buildChatLine("ans2", "He's buying rice.", null),
          const SizedBox(height: 10),
          const Text("Now use these:", style: TextStyle(fontSize: 12, fontStyle: FontStyle.italic)),
          const Text("Aisha / Bakery ", style: TextStyle(fontSize: 11, color: Colors.blueGrey)),
          const Text("your brother / Past Office", style: TextStyle(fontSize: 11, color: Colors.blueGrey)),
          const Text("Ali and Hassan / Park", style: TextStyle(fontSize: 11, color: Colors.blueGrey)),
          const Text("your mother and father / a friend's house ", style: TextStyle(fontSize: 11, color: Colors.blueGrey)),
        ],
      ),
    );
  }

  Widget _buildChatLine(String id, String text, IconData? icon) {
    return ListTile(
      leading: icon != null ? Icon(icon, size: 20) : const SizedBox(width: 20),
      title: buildHighlightedText(text, id),
      onTap: () => speak(id, text),
      dense: true,
    );
  }

  Widget _buildReorderTile(Map<String, String> item) {
    // تم تصحيح الدمج هنا أيضاً باستخدام String Interpolation
    final String wordsId = "${item['id']}w";
    final String correctId = "${item['id']}c";

    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: () => speak(wordsId, item['words']!),
            child: buildHighlightedText(item['words']!, wordsId, fontSize: 13),
          ),
          const SizedBox(height: 8),
          GestureDetector(
            onTap: () => speak(correctId, item['correct']!),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(color: Colors.green.shade50, borderRadius: BorderRadius.circular(5)),
              child: buildHighlightedText(item['correct']!, correctId, fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }
}
