import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class Lesson7Combined extends StatefulWidget {
  const Lesson7Combined({super.key});

  @override
  State<Lesson7Combined> createState() => _Lesson7CombinedState();
}

class _Lesson7CombinedState extends State<Lesson7Combined> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final FlutterTts _flutterTts = FlutterTts();
  
  String? _currentlyReadingText;
  int? _currentWordStart;
  int? _currentWordEnd;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _initTts();
  }

  void _initTts() async {
    await _flutterTts.setLanguage("en-US");
    await _flutterTts.setSpeechRate(0.4);
    _flutterTts.setProgressHandler((text, start, end, word) {
      setState(() { 
        _currentWordStart = start; 
        _currentWordEnd = end; 
      });
    });
    _flutterTts.setCompletionHandler(() {
      setState(() { 
        _currentlyReadingText = null; 
        _currentWordStart = null; 
        _currentWordEnd = null; 
      });
    });
  }

  Future<void> _speak(String text) async {
    setState(() => _currentlyReadingText = text);
    await _flutterTts.stop();
    await _flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Unit 3: Fatma's Camera", 
          style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        centerTitle: true,
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.yellowAccent,
          tabs: const [
            Tab(icon: Icon(Icons.auto_stories), text: "The Story"),
            Tab(icon: Icon(Icons.g_translate), text: "Grammar Lab"),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [ 
          _buildStoryTab(), 
          _buildGrammarTab(),
        ],
      ),
    );
  }

  // --- التبويب الأول: القصة ---
  Widget _buildStoryTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          const Text("Who has got Fatma's camera?", 
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.indigo)),
          const SizedBox(height: 20),
          _buildChatRow("Dad, where's my camera? I can't find it.", true),
          _buildChatRow("I haven't got it. Ask your mother. Maybe she's got it.", false),
          const SizedBox(height: 10),
          _buildChatRow("Mum, where's my camera? I can't find it.", true),
          _buildChatRow("I haven't got it. Ask your brother. Maybe he's got it.", false),
          const SizedBox(height: 10),
          _buildChatRow("Hassan, where's my camera?", true),
          _buildChatRow("Amna's got it!", false),
          const SizedBox(height: 10),
          _buildChatRow("Amna!", true),
          _buildChatRow("Oh, no!", false),
        ],
      ),
    );
  }

  Widget _buildChatRow(String text, bool isFatma) {
    bool isReading = _currentlyReadingText == text;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        mainAxisAlignment: isFatma ? MainAxisAlignment.start : MainAxisAlignment.end,
        children: [
          if (isFatma) const CircleAvatar(backgroundColor: Colors.purpleAccent, child: Text("👧")),
          const SizedBox(width: 8),
          Flexible(
            child: GestureDetector(
              onTap: () => _speak(text),
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: isFatma ? Colors.purple.shade50 : Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: isReading ? Colors.orange : Colors.transparent, width: 2),
                ),
                child: _buildHighlightedText(text, isReading),
              ),
            ),
          ),
          const SizedBox(width: 8),
          if (!isFatma) const CircleAvatar(backgroundColor: Colors.blueAccent, child: Text("👦")),
        ],
      ),
    );
  }

  // --- التبويب الثاني: القاعدة مع كافة الأمثلة ---
  Widget _buildGrammarTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildAcademicHeader("The Rule of Possession", "قاعدة الملكية والامتلاك"),
          const SizedBox(height: 15),
          _buildFormulaCard(),
          const SizedBox(height: 25),
          
          // المجموعة الأولى: Have got
          _buildSectionTitle("1. Group: Have got", "أنا / أنت / نحن / هم"),
          const SizedBox(height: 10),
          _buildGrammarCard("I", "have got", "I have got a small camera.", "أنا أملك كاميرا صغيرة"),
          _buildGrammarCard("You", "have got", "You have got a fast car.", "أنت تملك سيارة سريعة"),
          _buildGrammarCard("We", "have got", "We have got a big house.", "نحن نملك منزلاً كبيراً"),
          _buildGrammarCard("They", "have got", "They have got blue pens.", "هم يملكون أقلاماً زرقاء"),
          
          const SizedBox(height: 30),
          
          // المجموعة الثانية: Has got
          _buildSectionTitle("2. Group: Has got", "هو / هي / هو وهي لغير العاقل"),
          const SizedBox(height: 10),
          _buildGrammarCard("He", "has got", "He has got a new bike.", "هو يملك دراجة جديدة"),
          _buildGrammarCard("She", "has got", "She has got a pretty doll.", "هي تملك دمية جميلة"),
          _buildGrammarCard("It", "has got", "It has got a long tail.", "إنه يملك ذيلاً طويلاً"),
          
          const SizedBox(height: 20),
          _buildNoteCard("Note: 's got = has got | 've got = have got", "ملاحظة: هذه هي الاختصارات الشائعة"),
        ],
      ),
    );
  }

  Widget _buildAcademicHeader(String eng, String arb) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(color: Colors.indigo, borderRadius: BorderRadius.circular(10)),
      child: Column(
        children: [
          Text(eng, style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
          Text(arb, style: const TextStyle(color: Colors.white70, fontSize: 14)),
        ],
      ),
    );
  }

  Widget _buildFormulaCard() {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.amber.shade50, 
        borderRadius: BorderRadius.circular(10), 
        border: Border.all(color: Colors.amber)
      ),
      child: const Column(
        children: [
          Text("Sentence Structure / تكوين الجملة", style: TextStyle(fontWeight: FontWeight.bold)),
          Divider(),
          Text("Subject + Have/Has got + Object", 
            style: TextStyle(fontSize: 18, color: Colors.brown, fontWeight: FontWeight.bold)),
          Text("(فاعل + فعل ملكية + مفعول به)", style: TextStyle(fontSize: 12, color: Colors.grey)),
        ],
      ),
    );
  }

  Widget _buildGrammarCard(String pronoun, String rule, String sentence, String translation) {
    bool isReading = _currentlyReadingText == sentence;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            // ignore: deprecated_member_use
            color: Colors.black.withOpacity(0.05),
            blurRadius: 5,
            offset: const Offset(0, 2),
          )
        ],
        border: Border.all(
          color: isReading ? Colors.orange : Colors.transparent, 
          width: 2
        ),
      ),
      child: ListTile(
        onTap: () => _speak(sentence),
        leading: CircleAvatar(
          backgroundColor: rule == "has got" ? Colors.orange.shade100 : Colors.blue.shade100,
          child: Text(pronoun[0], 
            style: TextStyle(color: rule == "has got" ? Colors.orange : Colors.blue, fontWeight: FontWeight.bold)),
        ),
        title: Row(
          children: [
            Text(pronoun, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.indigo)),
            const Icon(Icons.arrow_right_alt, size: 16, color: Colors.grey),
            Text(" $rule", 
              style: TextStyle(color: rule == "has got" ? Colors.orange : Colors.blue, 
              fontWeight: FontWeight.bold, fontSize: 14)),
          ],
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 5),
            _buildHighlightedText(sentence, isReading),
            // ignore: deprecated_member_use
            Text(translation, style: TextStyle(fontSize: 12, color: Colors.black.withOpacity(0.4))),
          ],
        ),
        trailing: Icon(
          isReading ? Icons.volume_up : Icons.play_circle_outline,
          color: isReading ? Colors.orange : Colors.grey,
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String eng, String arb) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(eng, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.grey)),
        Text(arb, style: const TextStyle(fontSize: 12, color: Colors.grey)),
      ],
    );
  }

  Widget _buildNoteCard(String eng, String arb) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.blueGrey.shade50,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.blueGrey.shade200),
      ),
      child: Row(
        children: [
          const Icon(Icons.info_outline, color: Colors.blueGrey),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(eng, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
                Text(arb, style: const TextStyle(fontSize: 11, color: Colors.grey)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHighlightedText(String text, bool isReading) {
    if (!isReading || _currentWordStart == null) {
      return Text(text, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600));
    }
    return RichText(
      text: TextSpan(
        style: const TextStyle(fontSize: 16, color: Colors.black, fontWeight: FontWeight.w600),
        children: [
          TextSpan(text: text.substring(0, _currentWordStart)),
          TextSpan(text: text.substring(_currentWordStart!, _currentWordEnd), 
            style: const TextStyle(color: Colors.red, backgroundColor: Colors.yellowAccent)),
          TextSpan(text: text.substring(_currentWordEnd!)),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    _flutterTts.stop();
    super.dispose();
  }
}