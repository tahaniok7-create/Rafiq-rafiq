import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class SnakeHomework10 extends StatefulWidget {
  const SnakeHomework10({super.key});

  @override
  State<SnakeHomework10> createState() => _SnakeHomework10State();
}

class _SnakeHomework10State extends State<SnakeHomework10> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final FlutterTts _flutterTts = FlutterTts();
  
  String? _currentlySpeakingParagraph;
  int? _start, _end;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _initTts();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.45);
    
    _flutterTts.setProgressHandler((text, start, end, word) {
      setState(() {
        _currentlySpeakingParagraph = text;
        _start = start;
        _end = end;
      });
    });

    _flutterTts.setCompletionHandler(() {
      setState(() {
        _currentlySpeakingParagraph = null;
      });
    });
  }

  Future<void> _speak(String text) async {
    await _flutterTts.stop();
    await _flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDFBF8),
      appBar: AppBar(
        title: const Text("Snake Lesson - Homework", 
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 2,
        bottom: TabBar(
          controller: _tabController,
          labelColor: Colors.brown[800],
          unselectedLabelColor: Colors.grey,
          indicatorColor: Colors.brown[800],
          tabs: const [
            Tab(text: "Page 31", icon: Icon(Icons.menu_book)),
            Tab(text: "Page 32", icon: Icon(Icons.assignment)),
            Tab(text: "Page 33", icon: Icon(Icons.edit_note)),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildPage31(),
          _buildPage32(),
          _buildPage33(),
        ],
      ),
    );
  }

  // --- Page 31 ---
  Widget _buildPage31() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _sectionTitle("B. True (T) or False (F)"),
        _homeworkCard("1. Khalid woke Hassan up.", "False (F). Hassan woke Khalid up.", Colors.red, "خالد أيقظ حسن (خطأ). حسن هو من أيقظ خالد."),
        _homeworkCard("2. Hassan was going to look for a black stork.", "True (T).", Colors.green[700]!, "حسن كان ذاهباً للبحث عن اللقلق الأسود (صح)."),
        _homeworkCard("3. Khalid made some sandwiches.", "False (F). Hassan made the sandwiches.", Colors.red, "خالد صنع بعض الشطائر (خطأ). حسن هو من صنع الشطائر."),
        _homeworkCard("4. They left the house at quarter past eight.", "False (F). They left at quarter to eight.", Colors.red, "غادروا المنزل في الثامنة والربع (خطأ). غادروا في الثامنة إلا ربع."),
        _homeworkCard("5. Khalid was carrying a paper bag.", "False (F). He was carrying a plastic bag.", Colors.red, "خالد كان يحمل حقيبة ورقية (خطأ). كان يحمل حقيبة بلاستيكية."),
        _homeworkCard("6. The boys ate some food at 10.30.", "True (T).", Colors.green[700]!, "الأولاد أكلوا بعض الطعام في الساعة 10:30 (صح)."),
        _homeworkCard("7. They saw a falcon.", "True (T).", Colors.green[700]!, "لقد رأوا صقراً (صح)."),
        _homeworkCard("8. The bird was sitting on the ground.", "False (F). It fell out of the sky.", Colors.red, "الطائر كان جالساً على الأرض (خطأ). لقد سقط من السماء."),
        _homeworkCard("9. It caught a gazelle.", "False (F). It caught a hare.", Colors.red, "لقد اصطاد غزالاً (خطأ). لقد اصطاد أرنباً برياً."),
      ],
    );
  }

  // --- Page 32 ---
  Widget _buildPage32() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _sectionTitle("A. Answer the questions"),
        _homeworkCard("1. At what time did Khalid get up?", "He got up at quarter past seven.", Colors.green[700]!, "في أي وقت استيقظ خالد؟ استيقظ في الساعة السابعة والربع."),
        _homeworkCard("2. What did Hassan want to see?", "He wanted to see a black stork.", Colors.green[700]!, "ماذا أراد حسن أن يرى؟ أراد أن يرى اللقلق الأسود."),
        _homeworkCard("3. What was in Khalid's bag?", "There was food and water in it.", Colors.green[700]!, "ماذا كان في حقيبة خالد؟ كان فيها طعام وماء."),
        _homeworkCard("4. Where do black storks live?", "They live in Africa and Yemen.", Colors.green[700]!, "أين تعيش اللقالق السوداء؟ تعيش في أفريقيا واليمن."),
        _homeworkCard("5. Why did the boys stop walking?", "Because Khalid was tired, hot, hungry and thirsty.", Colors.green[700]!, "لماذا توقف الأولاد عن المشي؟ لأن خالد كان متعباً وشاعراً بالحر والجوع والعطش."),
        _homeworkCard("6. What bird did they see?", "They saw a falcon.", Colors.green[700]!, "ما هو الطائر الذي رأوه؟ رأوا صقراً."),
        _homeworkCard("7. What did the bird have for lunch?", "It had a hare for lunch.", Colors.green[700]!),
        _homeworkCard("8. Did the boys see a black stork?", "No, they didn't.", Colors.green[700]!, "هل رأى الأولاد اللقلق الأسود؟ لا، لم يروه."),
        
        const Divider(height: 30),
        _sectionTitle("B. Find words that mean:"),
        _homeworkCard("1. come home", "get back", Colors.green[700]!, "العودة للمنزل"),
        _homeworkCard("2. try to find", "look for", Colors.green[700]!, "البحث عن"),
        _homeworkCard("3. answered", "replied", Colors.green[700]!, "أجاب / رد"),
        _homeworkCard("4. six months", "half the year", Colors.green[700]!, "ستة أشهر / نصف السنة"),
        _homeworkCard("5. 10.30", "half past ten", Colors.green[700]!, "العاشرة والنصف"),
        _homeworkCard("6. looking happy", "smiling", Colors.green[700]!, "يبدو سعيداً / مبتسماً"),
        _homeworkCard("7. very big stone", "rock", Colors.green[700]!, "حجر كبير جداً / صخرة"),
        _homeworkCard("8. gave", "handed", Colors.green[700]!, "أعطى / سلّم"),
        _homeworkCard("9. talked quietly", "whispered", Colors.green[700]!, "تحدث بهدوء / همس"),

        const Divider(height: 30),
        _sectionTitle("C. Summary of the story"),
        GestureDetector(
          onTap: () => _speak("Hassan and his brother, Khalid, went to look for a black stork in the mountains. Black storks live in Africa for six months and they spend the other six months in Yemen. The brothers left their house early in the morning. At ten thirty, they stopped to eat their lunch. They sat down next to a rock. Suddenly they saw a falcon in the sky. It was carrying a hare. Hassan and Khalid didn't see a black stork."),
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.shade300),
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 5)],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RichText(
                  text: TextSpan(
                    style: const TextStyle(fontSize: 16, color: Colors.black, height: 1.5),
                    children: [
                      const TextSpan(text: "Hassan and his "),
                      TextSpan(text: "brother", style: TextStyle(color: Colors.blue[800], fontWeight: FontWeight.bold)),
                      const TextSpan(text: ", Khalid, went to "),
                      TextSpan(text: "look for", style: TextStyle(color: Colors.blue[800], fontWeight: FontWeight.bold)),
                      const TextSpan(text: " a black stork in the mountains. Black storks "),
                      TextSpan(text: "live", style: TextStyle(color: Colors.blue[800], fontWeight: FontWeight.bold)),
                      const TextSpan(text: " in Africa for six months and they spend the other six months in "),
                      TextSpan(text: "Yemen", style: TextStyle(color: Colors.blue[800], fontWeight: FontWeight.bold)),
                      const TextSpan(text: ". The brothers "),
                      TextSpan(text: "left", style: TextStyle(color: Colors.blue[800], fontWeight: FontWeight.bold)),
                      const TextSpan(text: " their house early in the morning. At ten thirty, they "),
                      TextSpan(text: "stopped", style: TextStyle(color: Colors.blue[800], fontWeight: FontWeight.bold)),
                      const TextSpan(text: " to eat their "),
                      TextSpan(text: "lunch", style: TextStyle(color: Colors.blue[800], fontWeight: FontWeight.bold)),
                      const TextSpan(text: ". They sat down next to a "),
                      TextSpan(text: "rock", style: TextStyle(color: Colors.blue[800], fontWeight: FontWeight.bold)),
                      const TextSpan(text: ". Suddenly they saw a "),
                      TextSpan(text: "falcon", style: TextStyle(color: Colors.blue[800], fontWeight: FontWeight.bold)),
                      const TextSpan(text: " in the sky. It was carrying a "),
                      TextSpan(text: "hare", style: TextStyle(color: Colors.blue[800], fontWeight: FontWeight.bold)),
                      const TextSpan(text: ". Hassan and Khalid "),
                      TextSpan(text: "didn't", style: TextStyle(color: Colors.blue[800], fontWeight: FontWeight.bold)),
                      const TextSpan(text: " see a black stork."),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  "ذهب حسن وأخوه خالد للبحث عن اللقلق الأسود في الجبال. تعيش اللقالق السوداء في أفريقيا لمدة ستة أشهر وتقضي الستة أشهر الأخرى في اليمن. غادر الأخوان منزلهما في الصباح الباكر. في الساعة العاشرة والنصف، توقفا لتناول غدائهما. جلسا بجانب صخرة. فجأة رأيا صقراً في السماء كان يحمل أرنباً برياً. حسن وخالد لم يشاهدا اللقلق الأسود.",
                  style: TextStyle(color: Colors.grey, fontSize: 14, fontStyle: FontStyle.italic),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // --- Page 33 ---
  Widget _buildPage33() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _sectionTitle("A. Make nouns from verbs"),
        _buildTable(["Verb / Noun", "Translation"], [
          ["appear -> appearance", "يظهر -> مظهر"],
          ["describe -> description", "يصف -> وصف"],
          ["water -> water", "يسقي -> ماء"],
          ["plant -> plant", "يزرع -> نبات"],
          ["visit -> visit / visitor", "يزور -> زيارة / زائر"],
          ["weigh -> weight", "يزن -> وزن"],
        ]),
        
        const SizedBox(height: 30),
        _sectionTitle("B. Past simple forms"),
        _buildTable(["Infinitive / Past", "Translation"], [
          ["bite -> bit", "يعض -> عض"],
          ["shake -> shook", "يهز -> هز"],
          ["reply -> replied", "يرد -> رد"],
          ["answer -> answered", "يجيب -> أجاب"],
        ]),

        const SizedBox(height: 30),
        _sectionTitle("C. Opposites (الأضداد)"),
        _buildTable(["Word / Opposite", "Translation"], [
          ["fair x unfair", "عادل x غير عادل"],
          ["friendly x unfriendly", "ودود x غير ودود"],
          ["polite x impolite", "مؤدب x غير مؤدب"],
          ["fat x thin", "سمين x نحيف"],
          ["tidy x untidy", "مرتب x فوضوي"],
          ["artificial x natural", "اصطناعي x طبيعي"],
          ["remember x forget", "يتذكر x ينسى"],
          ["lazy x hard-working", "كسول x مجتهد"],
          ["helpful x unhelpful", "متعاون x غير متعاون"],
          ["young x old", "شاب x عجوز"],
        ]),
      ],
    );
  }

  Widget _buildTable(List<String> headers, List<List<String>> rows) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 5)],
      ),
      child: Table(
        border: TableBorder.symmetric(inside: BorderSide(color: Colors.grey.shade200)),
        columnWidths: const {
          0: FlexColumnWidth(1.5),
          1: FlexColumnWidth(1),
        },
        children: [
          TableRow(
            decoration: BoxDecoration(color: Colors.brown[50], borderRadius: const BorderRadius.vertical(top: Radius.circular(12))),
            children: headers.map((h) => Padding(
              padding: const EdgeInsets.all(12),
              child: Text(h, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            )).toList(),
          ),
          ...rows.map((row) => TableRow(
            children: [
              InkWell(
                onTap: () => _speak(row[0]),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: _buildHighlightedText(row[0], Colors.green[800]!, FontWeight.w500),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(12),
                child: Text(row[1], style: const TextStyle(color: Colors.grey, fontSize: 14, fontStyle: FontStyle.italic)),
              ),
            ],
          )).toList(),
        ],
      ),
    );
  }

  Widget _homeworkCard(String topText, String bottomText, Color answerColor, [String? translation]) {
    return GestureDetector(
      onTap: () => _speak("$topText. $bottomText"),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade300),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 5)],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHighlightedText(topText, Colors.black, FontWeight.bold),
            const SizedBox(height: 8),
            if (bottomText.isNotEmpty)
              _buildHighlightedText(bottomText, answerColor, FontWeight.w500),
            if (translation != null) ...[
              const SizedBox(height: 6),
              Text(translation, style: const TextStyle(color: Colors.grey, fontSize: 13, fontStyle: FontStyle.italic)),
            ]
          ],
        ),
      ),
    );
  }

  Widget _buildHighlightedText(String text, Color baseColor, FontWeight weight) {
    if (_currentlySpeakingParagraph == text && _start != null && _end != null) {
      return RichText(
        text: TextSpan(
          style: TextStyle(fontSize: 16, color: baseColor, fontWeight: weight),
          children: [
            TextSpan(text: text.substring(0, _start)),
            TextSpan(
              text: text.substring(_start!, _end),
              style: const TextStyle(backgroundColor: Colors.yellow, color: Colors.blue, fontWeight: FontWeight.bold),
            ),
            TextSpan(text: text.substring(_end!)),
          ],
        ),
      );
    }
    return Text(text, style: TextStyle(fontSize: 16, color: baseColor, fontWeight: weight));
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Text(title, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.brown[900])),
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    _flutterTts.stop();
    super.dispose();
  }
}