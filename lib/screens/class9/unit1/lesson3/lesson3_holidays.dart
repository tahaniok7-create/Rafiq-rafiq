import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class Lesson3Holidays extends StatefulWidget {
  const Lesson3Holidays({super.key});

  @override
  State<Lesson3Holidays> createState() => _Lesson3HolidaysState();
}

class _Lesson3HolidaysState extends State<Lesson3Holidays> with SingleTickerProviderStateMixin {
  final FlutterTts flutterTts = FlutterTts();
  String? currentlyReadingText;
  int? startOffset;
  int? endOffset;

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    flutterTts.setLanguage("en-US");
    flutterTts.setSpeechRate(0.4);
    flutterTts.setProgressHandler((text, start, end, word) {
      setState(() {
        currentlyReadingText = text;
        startOffset = start;
        endOffset = end;
      });
    });
    flutterTts.setCompletionHandler(() {
      setState(() {
        currentlyReadingText = null;
        startOffset = null;
        endOffset = null;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: const Text("Unit 1: The Holidays", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          backgroundColor: Colors.blue.shade800,
          elevation: 2,
          centerTitle: true,
          bottom: const TabBar(
            indicatorColor: Colors.amber,
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            tabs: [
              Tab(icon: Icon(Icons.menu_book), text: "The Lesson"),
              Tab(icon: Icon(Icons.history_edu), text: "Grammar"),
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

  // --- محتوى التبويب الأول (الدرس) ---
  Widget _buildLessonTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          _buildHeaderSection(),
          const SizedBox(height: 20),
          _buildTextItem("Mr Al Sabri and his family went to London in the holidays. What about you and your family? Did you go away, or did you stay at home? Find out about other people in your class."),
          const SizedBox(height: 25),
            _buildDialogueRow(isLeft: true, messages: ["Did you go away in the holidays?", "What did you do there?"], color: Colors.blue.shade50),
            _buildDialogueRow(isLeft: false, messages: ["Yes, I went to a village by the sea.", "Oh, I went swimming every day. And fishing. It was great!"], color: Colors.green.shade50),
            _buildDialogueRow(isLeft: true, messages: ["Did you go away in the holidays?", "What did you do all the time?"], color: Colors.orange.shade50),
            _buildDialogueRow(isLeft: false, messages: ["No, I stayed at home.", "Oh, lots of things. I..."], color: Colors.purple.shade50),
            _buildDialogueRow(isLeft: false, messages: ["Not very much. I ..."], color: Colors.red.shade50),
          const Divider(height: 50, thickness: 1.5),
          _buildTextItem("What did you do?", isTitle: true),
          const SizedBox(height: 20),
          _buildActivityGrid(),
        ],
      ),
    );
  }

  // --- محتوى التبويب الثاني (شرح القاعدة) ---
  Widget _buildGrammarTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(child: _buildTextItem("Past Simple Tense", isTitle: true)),
          const SizedBox(height: 10),
          
          _buildGrammarSectionTitle("1. Definition (التعريف)"),
          _buildTextItem("The Past Simple is used to talk about actions that finished in the past."),
          Text("(يستخدم الماضي البسيط للتحدث عن أفعال بدأت وانتهت في وقت محدد في الماضي)",
              style: TextStyle(fontSize: 14, color: Colors.grey.shade400)),
          
          const SizedBox(height: 20),
          _buildGrammarSectionTitle("2. Key Words (الكلمات الدالة)"),
          Wrap(
            spacing: 10,
            children: [
              _buildChipText("Yesterday"),
              _buildChipText("Ago"),
              _buildChipText("Last (week/month/year)"),
              _buildChipText("In the past"),
            ],
          ),

          const SizedBox(height: 20),
          _buildGrammarSectionTitle("3. Sentence Structure (طريقة الاستخدام)"),
          _buildRuleCard("Affirmative (المثبت)", "Subject + V2 (Past form)", "I / He / She / It / We / You / They + played/went"),
          _buildRuleCard("Negative (المنفي)", "Subject + did not + V1 (Base form)", "I did not (didn't) play/go"),
          _buildRuleCard("Question (السؤال)", "Did + Subject + V1?", "Did you play? / Did she go?"),

          const SizedBox(height: 20),
          _buildGrammarSectionTitle("4. Examples for all Pronouns (أمثلة لجميع الضمائر)"),
          _buildExampleTable(),
          const SizedBox(height: 30),
        ],
      ),
    );
  }

  // --- ويدجت مساعدة للنطق والتلوين ---

  Widget _buildGrammarSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: _buildTextItem(title, isTitle: true, fontSize: 18),
    );
  }

  Widget _buildChipText(String text) {
    bool isReading = currentlyReadingText == text;
    return ActionChip(
      backgroundColor: isReading ? Colors.yellow : Colors.grey.shade200,
      label: _buildHighlightedText(text, isReading),
      onPressed: () => flutterTts.speak(text),
    );
  }

  Widget _buildRuleCard(String title, String rule, String example) {
    return Card(
      color: Colors.blue.shade50,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTextItem(title, fontSize: 16, color: Colors.blue, isTitle: true),
            const Divider(),
            _buildTextItem("Rule: $rule"),
            const SizedBox(height: 5),
            _buildTextItem("Ex: $example"),
          ],
        ),
      ),
    );
  }

  Widget _buildExampleTable() {
    final List<Map<String, String>> examples = [
      {"p": "I", "s":"I worked on the farm yesterday.\n I didn't work on the farm yesterday.\nDid you work on the farm yesterday  ?."},
      {"p": "He", "s":"He went to London last year.\nHe didn't go to London last year.\nDid he go to London last year ? "},
      {"p": "She", "s":"She learned to cook ago.\nShe didn't learn to cook ago .\nDid She learn to cook ago ? "},
      {"p": "It", "s":"It rained last night.\nIt didn't rain last night.\nDid it rain last night ?"},
      {"p": "We", "s":"We saw our friends.\nWe  didn't see our friends.\nDid you saw our friends ?"},
      {"p": "You", "s":"You stayed at home.\nYou didn't stay at home.\nDid You stay at home ? "},
      {"p": "They", "s":"They went camping.\nThey didn't go camping.\n Did they go camping ?"},
    ];

    return Column(
      children: examples.map((ex) => Card(
        child: ListTile(
          leading: CircleAvatar(child: Text(ex['p']!)),
          title: _buildTextItem(ex['s']!),
          trailing: const Icon(Icons.volume_up, size: 20),
          onTap: () => flutterTts.speak(ex['s']!),
        ),
      )).toList(),
    );
  }

  Widget _buildHeaderSection() {
    return GestureDetector(
      onTap: () => flutterTts.speak("The holidays"),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 15),
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: [Colors.blue.shade800, Colors.blue.shade400]),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Center(
          child: _buildTextItem("The holidays", color: Colors.white, fontSize: 28, isTitle: true),
        ),
      ),
    );
  }

  Widget _buildActivityGrid() {
    return Wrap(
      spacing: 10,
      runSpacing: 15,
      alignment: WrapAlignment.center,
      children: [
                _buildActivityBox("I went shopping.", "🛍️"),
                _buildActivityBox("I learned to cook.", "🍳"),
                _buildActivityBox("I saw my friends every day.", "🤝"),
                _buildActivityBox("I went to a zoo.", "🦁"),
                _buildActivityBox("I worked on our farm.", "⛰️"),
                _buildActivityBox("I got up late every day.", "😴"),
                _buildActivityBox("we went camping.", "⛺"),
                _buildActivityBox("I went climbing.", "🧗"),
                _buildActivityBox("I went swimming.", "🏊"),
                _buildActivityBox("We listened to music.", "📻"),
                _buildActivityBox("I made some clothes.", "🧵"),
                _buildActivityBox("I went to a football match.", "⚽"),
                _buildActivityBox("I read lots of books.", "📚"),
      ],
    );
  }

  Widget _buildActivityBox(String text, String emoji) {
    bool isReading = currentlyReadingText == text;
    return GestureDetector(
      onTap: () => flutterTts.speak(text),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: isReading ? Colors.blue.shade100 : Colors.white,
          border: Border.all(color: isReading ? Colors.blue : Colors.black26, width: isReading ? 2 : 1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(emoji, style: const TextStyle(fontSize: 18)),
            const SizedBox(width: 8),
            _buildHighlightedText(text, isReading),
          ],
        ),
      ),
    );
  }

  Widget _buildDialogueRow({required bool isLeft, required List<String> messages, required Color color}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: isLeft ? MainAxisAlignment.start : MainAxisAlignment.end,
        children: [
          if (isLeft) CircleAvatar(backgroundColor: Colors.blue.shade100, child: const Icon(Icons.face)),
          const SizedBox(width: 8),
          Flexible(
            child: Column(
              crossAxisAlignment: isLeft ? CrossAxisAlignment.start : CrossAxisAlignment.end,
              children: messages.map((m) => _buildChatBubble(m, isLeft, color)).toList(),
            ),
          ),
          if (!isLeft) const SizedBox(width: 8),
          if (!isLeft) CircleAvatar(backgroundColor: Colors.pink.shade100, child: const Icon(Icons.face_6)),
        ],
      ),
    );
  }

  Widget _buildChatBubble(String text, bool isLeft, Color color) {
    bool isReading = currentlyReadingText == text;
    return GestureDetector(
      onTap: () => flutterTts.speak(text),
      child: Container(
        margin: const EdgeInsets.only(bottom: 4),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isReading ? Colors.yellow : color,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: Colors.black12),
        ),
        child: _buildHighlightedText(text, isReading),
      ),
    );
  }

  Widget _buildTextItem(String text, {bool isTitle = false, double fontSize = 15, Color? color}) {
    bool isReading = currentlyReadingText == text;
    return GestureDetector(
      onTap: () => flutterTts.speak(text),
      child: _buildHighlightedText(text, isReading, isTitle: isTitle, fontSize: fontSize, color: color),
    );
  }

  Widget _buildHighlightedText(String text, bool isReading, {bool isTitle = false, double fontSize = 15, Color? color}) {
    TextStyle defaultStyle = TextStyle(
      fontSize: fontSize,
      fontWeight: isTitle ? FontWeight.bold : FontWeight.normal,
      color: color ?? (isTitle ? Colors.blueGrey.shade800 : Colors.black87),
      height: 1.4,
    );

    if (!isReading || startOffset == null || endOffset == null || endOffset! > text.length) {
      return Text(text, style: defaultStyle);
    }
    return RichText(
      text: TextSpan(
        style: defaultStyle,
        children: [
          TextSpan(text: text.substring(0, startOffset)),
          TextSpan(
            text: text.substring(startOffset!, endOffset),
            style: const TextStyle(backgroundColor: Colors.yellow, color: Colors.red, fontWeight: FontWeight.bold),
          ),
          TextSpan(text: text.substring(endOffset!)),
        ],
      ),
    );
  }
}