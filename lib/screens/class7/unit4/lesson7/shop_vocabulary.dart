import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class ShopVocabulary extends StatefulWidget {
  const ShopVocabulary({super.key});

  @override
  State<ShopVocabulary> createState() => _ShopVocabularyState();
}

class _ShopVocabularyState extends State<ShopVocabulary> {
  final FlutterTts _flutterTts = FlutterTts();
  String? _currentlyReading; 
  int? _currentWordIndex; 
  List<String> _wordsInSentence = []; 

  // المحادثة مطابقة تماماً للصور المرفقة
  final List<Map<String, dynamic>> shoppingDialogs = [
    {"speaker": "Anne", "text": "Can I have 4 apples, please?", "avatar": "👧", "color": Colors.pinkAccent},
    {"speaker": "Shopkeeper", "text": "Here you are .", "avatar": "👨‍💼", "color": Colors.blueGrey},
    {"speaker": "Anne", "text": "Thanks .", "avatar": "👧", "color": Colors.pinkAccent},
    {"speaker": "Shopkeeper", "text": "Can I have 4 bottles of Pepsi , please ?.", "avatar": "👨‍💼", "color": Colors.blueGrey},
    {"speaker": "Anne", "text": "Here you are . Anything else ?", "avatar": "👨", "color": Colors.pinkAccent},
    {"speaker": "Shopkeeper", "text": "No , thanks .", "avatar": "👨‍💼", "color": Colors.blueGrey},
    {"speaker": "Anne", "text": "Can I have a jar of coffee , please ?", "avatar": "👧", "color": Colors.pinkAccent},
    {"speaker": "Anne", "text": "Here you are .Anything else ? ", "avatar": "👧", "color": Colors.pinkAccent},
    {"speaker": "Shopkeeper", "text": " Yes , please . I want some rice and some bread .", "avatar": "👨‍💼", "color": Colors.blueGrey},
    {"speaker": "Anne", "text": "Here you are . ?", "avatar": "👨‍💼", "color": const Color.fromARGB(255, 134, 255, 64)},
    {"speaker": "Anne", "text": " Thank you ", "avatar": "👧", "color": const Color.fromARGB(255, 221, 169, 186)},
  ];

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.3); 
    _flutterTts.setPitch(1.0);

    _flutterTts.setProgressHandler((String text, int start, int end, String word) {
      setState(() {
        // تنظيف الكلمة من علامات الترقيم لمطابقتها مع القائمة
        String cleanWord = word.replaceAll(RegExp(r'[.,!?]'), '');
        _currentWordIndex = _wordsInSentence.indexWhere((w) => w.replaceAll(RegExp(r'[.,!?]'), '') == cleanWord);
      });
    });

    _flutterTts.setCompletionHandler(() {
      setState(() {
        _currentlyReading = null;
        _currentWordIndex = null;
      });
    });
  }

  Future<void> _speak(String text) async {
    setState(() {
      _currentlyReading = text;
      _wordsInSentence = text.split(' ');
      _currentWordIndex = -1;
    });
    await _flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F4F8),
      appBar: AppBar(
        title: const Text("Anne at the Shop", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22)),
        backgroundColor: Colors.blueAccent,
        centerTitle: true,
        elevation: 4,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),
            // عرض المحادثة بنظام الفقاعات
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: shoppingDialogs.length,
              itemBuilder: (context, index) {
                final item = shoppingDialogs[index];
                bool isAnne = item["speaker"] == "Anne";
                bool isActive = _currentlyReading == item["text"];
                
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                  child: Row(
                    mainAxisAlignment: isAnne ? MainAxisAlignment.start : MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      if (isAnne) _buildAvatar(item["avatar"], item["color"]),
                      const SizedBox(width: 8),
                      Flexible(
                        child: GestureDetector(
                          onTap: () => _speak(item["text"]),
                          child: Container(
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: isActive ? Colors.yellow.shade100 : Colors.white,
                              borderRadius: BorderRadius.only(
                                topLeft: const Radius.circular(20),
                                topRight: const Radius.circular(20),
                                bottomLeft: isAnne ? Radius.zero : const Radius.circular(20),
                                bottomRight: isAnne ? const Radius.circular(20) : Radius.zero,
                              ),
                              boxShadow: [
                                BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 5, offset: const Offset(0, 3))
                              ],
                              border: Border.all(
                                color: isActive ? item["color"] : Colors.grey.shade300,
                                width: 2,
                              ),
                            ),
                            child: Wrap(
                              spacing: 4,
                              children: isActive 
                                ? _buildHighlightedWords(item["color"])
                                : [Text(item["text"], style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w600, color: Colors.black87))],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      if (!isAnne) _buildAvatar(item["avatar"], item["color"]),
                    ],
                  ),
                );
              },
            ),
            const SizedBox(height: 20),
            _buildGrammarSection(),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildHighlightedWords(Color activeColor) {
    return _wordsInSentence.asMap().entries.map((entry) {
      bool isHighlighted = entry.key == _currentWordIndex;
      return Text(
        entry.value,
        style: TextStyle(
          fontSize: 17,
          fontWeight: FontWeight.bold,
          color: isHighlighted ? Colors.white : Colors.black87,
          backgroundColor: isHighlighted ? activeColor : Colors.transparent,
        ),
      );
    }).toList();
  }

  Widget _buildAvatar(String icon, Color color) {
    return CircleAvatar(
      radius: 22,
      backgroundColor: color.withOpacity(0.2),
      child: Text(icon, style: const TextStyle(fontSize: 24)),
    );
  }

  Widget _buildGrammarSection() {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: Colors.blueAccent.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("📝 Lessons from Unit 4:", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blueAccent)),
          const Divider(),
          _lessonRow("🛍️ Politeness:", "Always use 'please' and 'thanks'."),
          _lessonRow("🍎 Choice:", "Red or green? (Asking for preference)."),
          _lessonRow("🔢 Numbers:", "10 apples, 5 bananas, 6 brown eggs."),
          _lessonRow("🍞 Uncountable:", "Some bread, some rice."),
        ],
      ),
    );
  }

  Widget _lessonRow(String title, String sub) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: RichText(
        text: TextSpan(
          style: const TextStyle(color: Colors.black87, fontSize: 15),
          children: [
            TextSpan(text: "$title ", style: const TextStyle(fontWeight: FontWeight.bold)),
            TextSpan(text: sub),
          ],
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