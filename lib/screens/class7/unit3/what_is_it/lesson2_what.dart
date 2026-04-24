import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:video_player/video_player.dart';

class Lesson2What extends StatefulWidget {
  const Lesson2What({super.key});

  @override
  State<Lesson2What> createState() => _Lesson2WhatState();
}

class _Lesson2WhatState extends State<Lesson2What> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final FlutterTts _flutterTts = FlutterTts();
  String _activeSpeech = "";

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.4);
  }

  Future<void> _speak(String text, {bool isArabic = false}) async {
    await _flutterTts.setLanguage(isArabic ? "ar-SA" : "en-US");
    setState(() => _activeSpeech = text);
    await _flutterTts.speak(text);
    await Future.delayed(const Duration(seconds: 2));
    if (mounted) setState(() => _activeSpeech = "");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 171, 225, 228),
      appBar: AppBar(
        title: const Text("Unit 3: What's his name?", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: const Color.fromARGB(255, 117, 183, 233),
        elevation: 0,
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.orangeAccent,
          indicatorWeight: 4,
          tabs: const [
            Tab(icon: Icon(Icons.forum_rounded), text: "Lesson"),
            Tab(icon: Icon(Icons.auto_stories_rounded), text: " Grammar"),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildChatTab(),    
          _buildGrammarTab(), 
        ],
      ),
    );
  }

  // --- التبويب الأول: فقاعات المحادثة (بدون تغيير) ---
  Widget _buildChatTab() {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
      children: [
        _buildChatBubble(
          text: "I'm Tom and I'm 11.\nI'm from England.",
          isMe: false,
          color: Colors.blue[700]!,
          avatar: "T",
        ),
        _buildChatBubble(
          text: "This is my friend.\nHis name is Bill.\nHe's 12.",
          isMe: true,
          color: Colors.green[700]!,
          avatar: "B",
        ),
        const SizedBox(height: 30),
        const Center(child: Chip(label: Text("Quick Practice"), backgroundColor: Colors.orangeAccent)),
        const SizedBox(height: 20),
        _buildCharAction("My name is Jack.", Icons.face, Colors.purple),
        _buildCharAction("Her name is Anne.", Icons.face_3, Colors.pink),
        _buildCharAction("What's your name?", Icons.help_center, Colors.teal),
      ],
    );
  }

  // --- التبويب الثاني: القواعد (مع الإضافات المطلوبة فقط) ---
  Widget _buildGrammarTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildInfoSection("أولاً: ما هي ضمائر الملكية؟", 
            "هي ضمائر تُستخدم للدلالة على الملكية، وتُستخدم بدلاً من تكرار الاسم لتجعل جملتك أكثر ذكاءً.\nThey are pronouns used to indicate possession."),
          
          _buildExampleCard("This book is mine.", "هذا الكتاب لي (بدلاً من قول my book)"),

          _buildSectionTitle("ثانياً: ضمائر الملكية في الإنجليزية (اضغط للنطق)"),
          _buildModernTable([
            ["الضمير", "الملكية", "الترجمة"],
            ["I", "Mine", "لي / خاص بي"],
            ["You", "Yours", "لك / خاص بك"],
            ["He", "His", "له"],
            ["She", "Hers", "لها"],
            ["It", "Its", "له/لها (غير عاقل)"],
            ["We", "Ours", "لنا"],
            ["They", "Theirs", "لهم"],
          ]),

          _buildSectionTitle("ثالثاً: الفرق بين صفة الملكية وضمير الملكية"),
          
          _buildSubHeader("1️⃣ صفات الملكية (Possessive Adjectives)"),
          _buildGrammarCard("تأتي قبل الاسم مباشرة لتصف من يملكه. (اضغط للنطق)"),
          _buildModernTable([
            ["الضمير", "الصفة", "الترجمة"],
            ["I", "My", "ـي (كتابي)"],
            ["You", "Your", "ـك (كتابك)"],
            ["He", "His", "ـه (كتابه)"],
            ["She", "Her", "ـها (كتابها)"],
            ["We", "Our", "ـنا (كتابنا)"],
            ["They", "Their", "ـهم (كتابهم)"],
          ]),
          _buildVoiceExample("This is my car.", "هذه سيارتي"),

          const SizedBox(height: 15),

          _buildSubHeader("2️⃣ ضمائر الملكية (Possessive Pronouns)"),
          _buildGrammarCard("تأتي بدلاً من الاسم ولا يأتي بعدها اسم أبداً."),
          _buildModernTable([
            ["الصفة", "الضمير", "المعنى"],
            ["My", "Mine", "لي"],
            ["Your", "Yours", "لك"],
            ["His", "His", "له"],
            ["Her", "Hers", "لها"],
            ["Our", "Ours", "لنا"],
            ["Their", "Theirs", "لهم"],
          ]),
          _buildVoiceExample("This car is mine.", "هذه السيارة لي"),

          // --- الإضافة الجديدة: جدول ضمائر المفعول به ---
          _buildSectionTitle("رابعاً: ضمائر المفعول به (Object Pronouns) 🔊"),
          _buildGrammarCard("تأتي هذه الضمائر بعد الفعل أو حرف الجر للتعبير عن الشخص الذي وقع عليه الفعل."),
          _buildModernTable([
            ["الضمير", "المفعول به", "المعنى"],
            ["I", "Me", "ني (Help me)"],
            ["You", "You", "ك (I see you)"],
            ["He", "Him", "ه (Call him)"],
            ["She", "Her", "ها (Talk to her)"],
            ["We", "Us", "نا (Join us)"],
            ["They", "Them", "هم (Help them)"],
          ]),
          _buildVoiceExample("She likes me.", "هي تحبني"),
          _buildVoiceExample("I can see him.", "أستطيع رؤيته"),
          _buildVoiceExample("Give it to them.", "أعطها لهم"),

          _buildSectionTitle("خامساً: أمثلة تطبيقية 🔊"),
          _buildVoiceExample("The book is mine.", "الكتاب لي"),
          _buildVoiceExample("This pen is yours.", "هذا القلم لك"),
          _buildVoiceExample("The phone is his.", "الهاتف له"),
          _buildVoiceExample("The bag is hers.", "الحقيبة لها"),
          _buildVoiceExample("The house is ours.", "البيت لنا"),
          _buildVoiceExample("The car is theirs.", "السيارة لهم"),

          _buildSectionTitle("سادساً: ملاحظات ذهبية (اضغط لسماع القاعدة) 💡"),
          _buildGrammarCard("1️⃣ لا يأتي بعدها اسم:\nThis is mine book ❌\nThis book is mine ✅"),
          const SizedBox(height: 8),
          _buildGrammarCard("2️⃣ His و Its لا يتغيران بين الصفة والضمير."),
          const SizedBox(height: 8),
          _buildGrammarCard("3️⃣ تُستخدم غالباً بعد verb to be (is/are/was/were)."),
          _buildVoiceExample("The keys are mine.", "المفاتيح لي"),

          _buildSectionTitle("سابعاً: مثال مقارنة"),
          _buildModernTable([
            ["الجملة", "النوع", "الترجمة"],
            ["This is my book", "Adjective", "هذا كتابي"],
            ["This book is mine", "Pronoun", "هذا الكتاب لي"],
          ]),

          const SizedBox(height: 20),
          _buildSummaryBox(),
          const SizedBox(height: 30),

          // --- الإضافة الجديدة: زر الفيديو في نهاية الصفحة ---
          Center(
            child: ElevatedButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const LocalVideoPlayer(videoPath: "assets/videos/video/pronouns.mp4"),
                  ),
                );
              },
              icon: const Icon(Icons.play_circle_filled, size: 30),
              label: const Text("مشاهدة فيديو الشرح 📺", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepOrange,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
              ),
            ),
          ),
          const SizedBox(height: 50),
        ],
      ),
    );
  }

  // --- دوال التصميم والمساعدات (بدون تغيير) ---
  Widget _buildSubHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.blueGrey)),
    );
  }

  Widget _buildSummaryBox() {
    String summaryText = "my, your, his, her, come before the noun. mine, yours, hers, ours, come alone.";
    return GestureDetector(
      onTap: () => _speak(summaryText),
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.green[50],
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: Colors.green[200]!),
        ),
        child: const Column(
          children: [
            Text("✅ الخلاصة (اضغط للنطق)", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.green)),
            Divider(),
            Text("my / your / his / her ... ⬅️ تأتي قبل الاسم", style: TextStyle(fontSize: 14)),
            Text("mine / yours / hers / ours ... ⬅️ تأتي بدون اسم", style: TextStyle(fontSize: 14)),
          ],
        ),
      ),
    );
  }

  Widget _buildExampleCard(String en, String ar) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(15),
      margin: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: Colors.orange[50],
        borderRadius: BorderRadius.circular(12),
        border: const Border(left: BorderSide(color: Colors.orange, width: 5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(en, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.orange)),
          const SizedBox(height: 5),
          Align(alignment: Alignment.centerRight, child: Text(ar, style: const TextStyle(fontSize: 15))),
        ],
      ),
    );
  }

  Widget _buildChatBubble({required String text, required bool isMe, required Color color, required String avatar}) {
    bool isActive = _activeSpeech == text;
    return GestureDetector(
      onTap: () => _speak(text),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          mainAxisAlignment: isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
          children: [
            if (!isMe) CircleAvatar(backgroundColor: color, child: Text(avatar, style: const TextStyle(color: Colors.white))),
            const SizedBox(width: 10),
            Container(
              constraints: const BoxConstraints(maxWidth: 250),
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: isActive ? Colors.yellow[200] : (isMe ? color : Colors.white),
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(20),
                  topRight: const Radius.circular(20),
                  bottomLeft: isMe ? const Radius.circular(20) : Radius.zero,
                  bottomRight: isMe ? Radius.zero : const Radius.circular(20),
                ),
              ),
              child: Text(text, style: TextStyle(color: (isMe && !isActive) ? Colors.white : Colors.black87, fontSize: 16, height: 1.4)),
            ),
            const SizedBox(width: 10),
            if (isMe) CircleAvatar(backgroundColor: color, child: Text(avatar, style: const TextStyle(color: Colors.white))),
          ],
        ),
      ),
    );
  }

  Widget _buildCharAction(String text, IconData icon, Color color) {
    bool isActive = _activeSpeech == text;
    return GestureDetector(
      onTap: () => _speak(text),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isActive ? Colors.yellow[100] : Colors.white,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Row(
          children: [
            Icon(icon, color: color, size: 40),
            const SizedBox(width: 15),
            Text(text, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const Spacer(),
            const Icon(Icons.volume_up, color: Colors.grey),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 25, bottom: 10),
      child: Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color.fromARGB(255, 50, 83, 131))),
    );
  }

  Widget _buildInfoSection(String title, String content) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blue[900])),
        const SizedBox(height: 8),
        Text(content, style: const TextStyle(fontSize: 15, height: 1.5, color: Colors.black87), textAlign: TextAlign.right),
      ],
    );
  }

  Widget _buildModernTable(List<List<String>> data) {
    return Container(
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.blue[100]!)),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Table(
          columnWidths: const {0: FlexColumnWidth(1), 1: FlexColumnWidth(1), 2: FlexColumnWidth(2)},
          children: data.map((row) => TableRow(
            decoration: BoxDecoration(color: data.indexOf(row) % 2 == 0 ? Colors.white : Colors.blue[50]),
            children: row.map((cell) => InkWell( 
              onTap: () => _speak(cell),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Text(cell, textAlign: TextAlign.center, style: const TextStyle(fontSize: 14)),
              ),
            )).toList(),
          )).toList(),
        ),
      ),
    );
  }

  Widget _buildVoiceExample(String en, String ar) {
    bool isActive = _activeSpeech == en;
    return GestureDetector(
      onTap: () => _speak(en),
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isActive ? Colors.orange[50] : Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: isActive ? Colors.orange : Colors.grey[200]!),
        ),
        child: Row(
          children: [
            const Icon(Icons.play_circle_fill, color: Colors.blue),
            const SizedBox(width: 10),
            Expanded(child: Text(en, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16))),
            Text(ar, style: TextStyle(color: Colors.grey[600], fontSize: 14)),
          ],
        ),
      ),
    );
  }

  Widget _buildGrammarCard(String content) {
    return GestureDetector(
      onTap: () => _speak(content),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.blue[50], 
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.blue[100]!),
        ),
        child: Text(content, style: const TextStyle(fontSize: 15, height: 1.6), textAlign: TextAlign.right),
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

// --- مشغل الفيديو (يجب إبقاؤه ليعمل الزر) ---
class LocalVideoPlayer extends StatefulWidget {
  final String videoPath;
  const LocalVideoPlayer({super.key, required this.videoPath});
  @override
  State<LocalVideoPlayer> createState() => _LocalVideoPlayerState();
}
class _LocalVideoPlayerState extends State<LocalVideoPlayer> {
  late VideoPlayerController _controller;
  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.asset(widget.videoPath)..initialize().then((_) {
      setState(() {});
      _controller.play();
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(backgroundColor: Colors.black, foregroundColor: Colors.white),
      body: Center(child: _controller.value.isInitialized ? AspectRatio(aspectRatio: _controller.value.aspectRatio, child: VideoPlayer(_controller)) : const CircularProgressIndicator()),
    );
  }
  @override
  void dispose() { _controller.dispose(); super.dispose(); }
}