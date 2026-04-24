import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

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

  Widget buildHighlightedText(String text, String id, {double fontSize = 16, bool isTitle = false, Color color = Colors.black}) {
    bool isSpeaking = currentlySpeakingId == id;
    if (!isSpeaking || start == null || end == null) {
      return Text(text, style: TextStyle(fontSize: fontSize, fontWeight: isTitle ? FontWeight.bold : FontWeight.normal, color: color));
    }
    int safeStart = start!.clamp(0, text.length);
    int safeEnd = end!.clamp(0, text.length);
    return RichText(
      text: TextSpan(
        style: TextStyle(color: color, fontSize: fontSize, fontWeight: isTitle ? FontWeight.bold : FontWeight.normal),
        children: [
          TextSpan(text: text.substring(0, safeStart)),
          TextSpan(text: text.substring(safeStart, safeEnd), style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
          TextSpan(text: text.substring(safeEnd)),
        ],
      ),
    );
  }
}

class VocabularyGrammarPage extends StatefulWidget {
  final Color themeColor;
  const VocabularyGrammarPage({super.key, required this.themeColor});
  @override
  State<VocabularyGrammarPage> createState() => _VocabularyGrammarPageState();
}

class _VocabularyGrammarPageState extends State<VocabularyGrammarPage> with TtsHelper, SingleTickerProviderStateMixin {
  late TabController _tabController;

  final Map<String, List<Map<String, String>>> vocabularyData = {
    "Places (الأماكن - 20 كلمة)": [
      {"en": "Post Office", "ar": "مكتب البريد"}, {"en": "Supermarket", "ar": "سوبر ماركت"},
      {"en": "Hospital", "ar": "مستشفى"}, {"en": "Mosque", "ar": "مسجد"},
      {"en": "Bakery", "ar": "مخبز"}, {"en": "School", "ar": "مدرسة"},
      {"en": "Park", "ar": "منتزه"}, {"en": "Library", "ar": "مكتبة"},
      {"en": "Pharmacy", "ar": "صيدلية"}, {"en": "Bank", "ar": "بنك"},
      {"en": "Restaurant", "ar": "مطعم"}, {"en": "Cinema", "ar": "سينما"},
      {"en": "Airport", "ar": "مطار"}, {"en": "Police Station", "ar": "مركز شرطة"},
      {"en": "Museum", "ar": "متحف"}, {"en": "Hotel", "ar": "فندق"},
      {"en": "Gym", "ar": "صالة ألعاب"}, {"en": "Zoo", "ar": "حديقة حيوان"},
      {"en": "Mall", "ar": "مركز تسوق"}, {"en": "Cafe", "ar": "مقهى"},
    ],
    "The House (تفاصيل المنزل)": [
      {"en": "Living room", "ar": "غرفة المعيشة"}, {"en": "Bedroom", "ar": "غرفة النوم"},
      {"en": "Kitchen", "ar": "المطبخ"}, {"en": "Bathroom", "ar": "الحمام"},
      {"en": "Dining room", "ar": "غرفة الطعام"}, {"en": "Garden", "ar": "الحديقة"},
      {"en": "Garage", "ar": "المرآب"}, {"en": "Balcony", "ar": "الشرفة"},
      {"en": "Stairs", "ar": "الدرج"}, {"en": "Roof", "ar": "السطح"},
      {"en": "Hallway", "ar": "الممر"}, {"en": "Basement", "ar": "القبو"},
      {"en": "Attic", "ar": "العلية"}, {"en": "Laundry room", "ar": "غرفة الغسيل"},
      {"en": "Wall", "ar": "حائط"}, {"en": "Floor", "ar": "أرضية"},
      {"en": "Ceiling", "ar": "سقف"}, {"en": "Window", "ar": "نافذة"},
      {"en": "Door", "ar": "باب"}, {"en": "Chimney", "ar": "مدخنة"},
    ],
    "Furniture (الأثاث - 20 كلمة)": [
      {"en": "Sofa", "ar": "أريكة"}, {"en": "Armchair", "ar": "كرسي مريح"},
      {"en": "Bed", "ar": "سرير"}, {"en": "Wardrobe", "ar": "خزانة ملابس"},
      {"en": "Table", "ar": "طاولة"}, {"en": "Chair", "ar": "كرسي"},
      {"en": "Shelf", "ar": "رف"}, {"en": "Desk", "ar": "مكتب"},
      {"en": "Carpet", "ar": "سجادة"}, {"en": "Curtains", "ar": "ستائر"},
      {"en": "Mirror", "ar": "مرآة"}, {"en": "Clock", "ar": "ساعة حائط"},
      {"en": "Lamp", "ar": "مصباح"}, {"en": "Cushion", "ar": "وسادة صغيرة"},
      {"en": "Drawer", "ar": "درج"}, {"en": "Cabinet", "ar": "خزانة"},
      {"en": "Bookcase", "ar": "خزانة كتب"}, {"en": "Television", "ar": "تلفاز"},
      {"en": "Fridge", "ar": "ثلاجة"}, {"en": "Cooker", "ar": "موقد"},
    ],
  };

  @override
  void initState() { super.initState(); initTts(); _tabController = TabController(length: 2, vsync: this); }
  @override
  void dispose() { _tabController.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Vocabulary & Grammar Guide"),
        bottom: TabBar(controller: _tabController, tabs: const [Tab(icon: Icon(Icons.book), text: "Words"), Tab(icon: Icon(Icons.g_translate), text: "Grammar")]),
      ),
      body: TabBarView(controller: _tabController, children: [_buildVocabularyPage(), _buildGrammarPage()]),
    );
  }

  Widget _buildVocabularyPage() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: vocabularyData.entries.map((entry) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(entry.key, "head_${entry.key}"),
            const SizedBox(height: 10),
            Wrap(spacing: 8, runSpacing: 8, children: entry.value.map((word) => _buildWordCard(word)).toList()),
            const SizedBox(height: 30),
          ],
        );
      }).toList(),
    );
  }

  Widget _buildWordCard(Map<String, String> word) {
    return InkWell(
      onTap: () => speak(word['en']!, word['en']!),
      child: Container(
        width: MediaQuery.of(context).size.width * 0.44,
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10), border: Border.all(color: widget.themeColor.withOpacity(0.2)), boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4)]),
        child: Column(children: [buildHighlightedText(word['en']!, word['en']!, fontSize: 15, isTitle: true), Text(word['ar']!, style: const TextStyle(color: Colors.grey, fontSize: 12))]),
      ),
    );
  }

  Widget _buildGrammarPage() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader("شرح قاعدة There is / There are", "g_intro"),
          const SizedBox(height: 10),
          const Text("تُستخدم للدلالة على وجود شيء أو أشياء في مكان معين. تعني: يوجد / هناك.", style: TextStyle(fontSize: 16)),
          const SizedBox(height: 20),
          _buildGrammarSection("1️⃣ الجملة المثبتة (Affirmative)", "There + is/are + الاسم + المكان", [
            {"en": "There is a cat in the room.", "ar": "يوجد قط في الغرفة"},
            {"en": "There are two books on the table.", "ar": "يوجد كتابان على الطاولة"},
          ]),
          _buildGrammarSection("2️⃣ الجملة المنفية (Negative)", "There + is not (isn't) / are not (aren't) + الاسم", [
            {"en": "There isn't a pen on the desk.", "ar": "لا يوجد قلم على المكتب"},
            {"en": "There aren't any apples in the basket.", "ar": "لا يوجد تفاح في السلة"},
          ]),
          _buildGrammarSection("3️⃣ السؤال (Question)", "Is there / Are there + الاسم...؟", [
            {"en": "Is there a hospital near here?", "ar": "هل يوجد مستشفى قريب؟"},
            {"en": "Are there any books in the bag?", "ar": "هل توجد كتب في الحقيبة؟"},
          ]),
          _buildGrammarSection("4️⃣ الإجابة (Short Answer)", "Yes, there is / No, there aren't", [
            {"en": "Yes, there is.", "ar": "نعم، يوجد"},
            {"en": "No, there aren't.", "ar": "لا، لا يوجد"},
          ]),
          _buildSummaryBox(),
          const SizedBox(height: 30),
          
          // زر تشغيل الفيديو الثابت في أسفل القواعد
          _buildVideoButton(),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  // ودجت زر الفيديو الثابت
  Widget _buildVideoButton() {
    return Container(
      width: double.infinity,
      height: 60,
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: widget.themeColor.withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ElevatedButton.icon(
        onPressed: () {
          // ملاحظة: قم باستدعاء صفحة مشغل الفيديو هنا وتمرير المسار التالي:
          // 'assets/videos/video/there is_there are.mp4'
          debugPrint("Playing video from: videos/video/there is_there are.mp4");
        },
        icon: const Icon(Icons.play_circle_fill, size: 30),
        label: const Text(
          "شاهد شرح القاعدة بالفيديو",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: widget.themeColor,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
      ),
    );
  }

  Widget _buildGrammarSection(String title, String rule, List<Map<String, String>> examples) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: Colors.blue.withOpacity(0.05), borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.blue.withOpacity(0.2))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blue)),
          const SizedBox(height: 5),
          Text(rule, style: const TextStyle(fontSize: 14, fontStyle: FontStyle.italic, color: Colors.black87)),
          const Divider(),
          ...examples.map((ex) => ListTile(
            leading: const Icon(Icons.volume_up, color: Colors.blue, size: 20),
            title: buildHighlightedText(ex['en']!, ex['en']!),
            subtitle: Text(ex['ar']!),
            onTap: () => speak(ex['en']!, ex['en']!),
          )),
        ],
      ),
    );
  }

  Widget _buildSummaryBox() {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(color: Colors.orange.withOpacity(0.1), borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.orange)),
      child: Column(
        children: [
          const Text("✅ خلاصة القاعدة", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          _summaryRow("There is", "المفرد / غير المعدود"),
          _summaryRow("There are", "الجمع"),
          _summaryRow("some", "الجمل المثبتة"),
          _summaryRow("any", "النفي والسؤال"),
        ],
      ),
    );
  }

  Widget _summaryRow(String label, String value) {
    return Padding(padding: const EdgeInsets.symmetric(vertical: 4), child: Row(children: [Text(label, style: const TextStyle(fontWeight: FontWeight.bold)), const Spacer(), Text(value)]));
  }

  Widget _buildHeader(String title, String id) {
    return GestureDetector(
      onTap: () => speak(id, title),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(color: widget.themeColor, borderRadius: BorderRadius.circular(8)),
        child: buildHighlightedText(title, id, isTitle: true, fontSize: 18, color: Colors.white),
      ),
    );
  }
}