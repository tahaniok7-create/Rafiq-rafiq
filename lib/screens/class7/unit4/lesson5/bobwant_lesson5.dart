import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class BobWantLesson5 extends StatefulWidget {
  const BobWantLesson5({super.key});

  @override
  State<BobWantLesson5> createState() => _BobWantLesson5State();
}

class _BobWantLesson5State extends State<BobWantLesson5> {
  final FlutterTts _flutterTts = FlutterTts();
  
  // متغيرات لمتابعة الكلمة التي يتم نطقها حالياً
  String? _currentText;
  int? _start, _end;

  @override
  void initState() {
    super.initState();
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.4);

    // معالج لتحديد الكلمة الحالية أثناء النطق
    _flutterTts.setProgressHandler((String text, int start, int end, String word) {
      setState(() {
        _currentText = text;
        _start = start;
        _end = end;
      });
    });

    // إعادة التعيين عند انتهاء النطق
    _flutterTts.setCompletionHandler(() {
      setState(() {
        _currentText = null;
        _start = null;
        _end = null;
      });
    });
  }

  Future<void> _speak(String text) async {
    await _flutterTts.speak(text);
  }

  // ودجت مخصصة لعرض النص مع تلوين الكلمة المنطوقة
  Widget _highlightedText(String text, {TextStyle? style, TextAlign textAlign = TextAlign.start}) {
    if (_currentText != text || _start == null || _end == null) {
      return Text(text, style: style, textAlign: textAlign);
    }

    return RichText(
      textAlign: textAlign,
      text: TextSpan(
        style: style ?? const TextStyle(color: Colors.black, fontSize: 16),
        children: [
          TextSpan(text: text.substring(0, _start)),
          TextSpan(
            text: text.substring(_start!, _end),
            style: const TextStyle(backgroundColor: Colors.yellow, color: Colors.red, fontWeight: FontWeight.bold),
          ),
          TextSpan(text: text.substring(_end!)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Unit 4 - Lesson 5", style: TextStyle(color: Colors.black)),
          backgroundColor: const Color(0xFFE1F5FE),
          elevation: 2,
          iconTheme: const IconThemeData(color: Colors.black),
          bottom: const TabBar(
            labelColor: Colors.blueAccent,
            unselectedLabelColor: Colors.grey,
            indicatorColor: Colors.blueAccent,
            tabs: [
              Tab(icon: Icon(Icons.book), text: "Lesson"),
              Tab(icon: Icon(Icons.rule), text: "Grammar"),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildLessonTab(),
            _buildGrammarTab(),
          ],
        ),
      ),
    );
  }

  Widget _buildLessonTab() {
    return SingleChildScrollView(
      child: Column(
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("4.7  4.8", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                Text("WB page 24", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              ],
            ),
          ),
          GestureDetector(
            onTap: () => _speak("Does Bob want some meat?"),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: _highlightedText(
                "Does Bob want some meat?",
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.blueAccent),
              ),
            ),
          ),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 10),
            decoration: BoxDecoration(border: Border.all(color: Colors.black, width: 2), color: Colors.white),
            child: Stack(
              children: [
                Image.asset(
                  'assets/lessons/bob_lesson.png',
                  width: double.infinity,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) => Container(height: 300, color: const Color.fromARGB(255, 176, 208, 235)),
                ),
                _buildSpeechBubble(20, 30, "Do you want\nsome meat? 👦"),
                _buildSpeechBubble(45, 210, "Do you want\nsome juice? 👩"),
                _buildSpeechBubble(180, 190, "Yes, please. 😋\nI like meat."),
                _buildSpeechBubble(230, 20, "No, thanks. I don't like juice.\nCan I have some water, please?"),
              ],
            ),
          ),
          const SizedBox(height: 25),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _clickableText("Does Bob like meat?"),
                    _clickableText("Does he want some juice?"),
                  ],
                ),
                const SizedBox(width: 25),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(border: Border.all(color: Colors.black45), borderRadius: BorderRadius.circular(12)),
                  child: Column(
                    children: [
                      _clickableText("Yes, he does.", color: Colors.green.shade700),
                      _clickableText("No, he doesn't.", color: Colors.red.shade700),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 30),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _grammarBox("don't = do not"),
                _grammarBox("doesn't = does not"),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGrammarTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionTitle("1. Rule Title: Present Simple", Colors.orange, "عنوان القاعدة: المضارع البسيط"),
          _sectionTitle("2. Definition", Colors.blue, "تعريف القاعدة"),
          _infoCard("The Present Simple is a verb tense used to talk about things that happen regularly or are always true.", "المضارع البسيط هو زمن يستخدم للتحدث عن أشياء تحدث بانتظام أو حقائق ثابتة."),
          _sectionTitle("3. Usage", Colors.green, "استخدامات القاعدة"),
          _usageItem("• Habits: 'I brush my teeth every day.'", "العادات: أنا أنظف أسناني كل يوم"),
          _usageItem("• Facts: 'The sun rises in the east.'", "الحقائق: الشمس تشرق من الشرق"),
          _usageItem("• General Truths: 'Water boils at 100°C.'", "حقائق عامة: الماء يغلي عند 100 درجة"),
          _sectionTitle("4. Keywords", Colors.purple, "الكلمات الدالة"),
          _infoCard("Always, Usually, Often, Sometimes, Never, Every day/week.", "دائماً، عادةً، غالباً، أحياناً، أبداً، كل يوم/أسبوع."),
          _sectionTitle("5. Grammar Form", Colors.red, "صيغة القاعدة"),
          _grammarRuleBox("Positive (+)", "Singular (He/She/It) + Verb + s/es\nPlural (I/You/We/They) + Verb", Colors.green),
          _grammarRuleBox("Negative (-)", "Singular (He/She/It) + doesn't + Verb\nPlural (I/You/We/They) + don't + Verb", Colors.red),
          _grammarRuleBox("Question (?)", "Does + (He/She/It) + Verb?\nDo + (I/You/We/They) + Verb?", Colors.blue),
          _sectionTitle("6. Adding (s/es) Rules", Colors.teal, "قواعد إضافة (s/es)"),
          _infoCard("• Add 's' to most verbs: plays, likes.\n• Add 'es' to verbs ending in (ch, sh, s, x, z, o): watches, goes.\n• Important: We don't add 's' with Plural (I, You, We, They).", "نضيف s لمعظم الأفعال، و es للأفعال المنتهية بالنهايات المذكورة، ولا نضيف شيئاً مع الجمع."),
          _sectionTitle("7. Examples", Colors.indigo, "أمثلة شاملة"),
          _exampleSet("1. Bob likes meat.", "Bob doesn't like meat.", "Does Bob like meat?", "Yes, he does / No, he doesn't."),
          _exampleSet("2. They play football.", "They don't play football.", "Do they play football?", "Yes, they do / No, they don't."),
          _exampleSet("3. She drinks juice.", "She doesn't drink juice.", "Does she drink juice?", "Yes, she does / No, he doesn't."),
          const SizedBox(height: 30),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title, Color color, String subtitle) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold, color: color)),
          Text(subtitle, style: const TextStyle(fontSize: 14, color: Colors.grey)),
        ],
      ),
    );
  }

  Widget _infoCard(String text, String translation) {
    return GestureDetector(
      onTap: () => _speak(text),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(12),
        margin: const EdgeInsets.only(bottom: 10),
        decoration: BoxDecoration(color: Colors.grey[50], borderRadius: BorderRadius.circular(10), border: Border.all(color: Colors.black12)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _highlightedText(text, style: const TextStyle(fontSize: 15, height: 1.4)),
            Text(translation, style: const TextStyle(fontSize: 13, color: Colors.grey)),
          ],
        ),
      ),
    );
  }

  Widget _usageItem(String text, String translation) {
    return GestureDetector(
      onTap: () => _speak(text),
      child: Padding(
        padding: const EdgeInsets.only(bottom: 8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _highlightedText(text, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500)),
            Text(translation, style: const TextStyle(fontSize: 13, color: Colors.grey)),
          ],
        ),
      ),
    );
  }

  Widget _buildSpeechBubble(double top, double left, String text) {
    return Positioned(
      top: top,
      left: left,
      child: GestureDetector(
        onTap: () => _speak(text),
        child: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(color: Colors.white.withOpacity(0.9), border: Border.all(color: Colors.black, width: 1.2), borderRadius: BorderRadius.circular(12)),
          child: _highlightedText(text, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
        ),
      ),
    );
  }

  Widget _clickableText(String text, {Color color = Colors.black}) {
    return InkWell(
      onTap: () => _speak(text),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: _highlightedText(text, style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600, color: color)),
      ),
    );
  }

  Widget _grammarBox(String text) {
    return GestureDetector(
      onTap: () => _speak(text.replaceAll("=", "is")),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
        decoration: BoxDecoration(border: Border.all(color: Colors.black, width: 1.5), color: Colors.grey.shade50),
        child: _highlightedText(text, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, fontFamily: 'monospace')),
      ),
    );
  }

  Widget _grammarRuleBox(String type, String rule, Color typeColor) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: typeColor.withOpacity(0.05), border: Border.all(color: typeColor.withOpacity(0.3)), borderRadius: BorderRadius.circular(10)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(type, style: TextStyle(fontWeight: FontWeight.bold, color: typeColor)),
          const Divider(),
          GestureDetector(
            onTap: () => _speak(rule),
            child: _highlightedText(rule, style: const TextStyle(fontSize: 14, fontFamily: 'monospace')),
          ),
        ],
      ),
    );
  }

  Widget _exampleSet(String pos, String neg, String q, String ans) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10), border: Border.all(color: Colors.black12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _exampleLine(pos, Colors.green, "(+) "),
          _exampleLine(neg, Colors.red, "(-) "),
          _exampleLine(q, Colors.blue, "(?) "),
          Text("Ans: $ans", style: const TextStyle(fontSize: 14, color: Colors.grey)),
        ],
      ),
    );
  }

  Widget _exampleLine(String text, Color color, String prefix) {
    return GestureDetector(
      onTap: () => _speak(text),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 2),
        child: RichText(
          text: TextSpan(
            children: [
              TextSpan(text: prefix, style: TextStyle(color: color, fontWeight: FontWeight.bold)),
              if (_currentText == text && _start != null && _end != null) ...[
                TextSpan(text: text.substring(0, _start), style: const TextStyle(color: Colors.black, fontSize: 15)),
                TextSpan(
                  text: text.substring(_start!, _end),
                  style: const TextStyle(backgroundColor: Colors.yellow, color: Colors.red, fontWeight: FontWeight.bold, fontSize: 15),
                ),
                TextSpan(text: text.substring(_end!), style: const TextStyle(color: Colors.black, fontSize: 15)),
              ] else
                TextSpan(text: text, style: const TextStyle(color: Colors.black, fontSize: 15)),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _flutterTts.stop();
    super.dispose();
  }
}