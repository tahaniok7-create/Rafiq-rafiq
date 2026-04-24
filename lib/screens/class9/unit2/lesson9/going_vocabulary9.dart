import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class GoingVocabulary9 extends StatefulWidget {
  const GoingVocabulary9({super.key});

  @override
  State<GoingVocabulary9> createState() => _GoingVocabulary9State();
}

class _GoingVocabulary9State extends State<GoingVocabulary9> {
  final FlutterTts _flutterTts = FlutterTts();
  String? _currentlySpeaking; // لتتبع الكلمة التي يتم نطقها حالياً لتلوينها

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.4);
    _flutterTts.setPitch(1.0);

    // تحديث الواجهة عند بدء ونهاية النطق للتحكم في الألوان
    _flutterTts.setStartHandler(() {
      setState(() {});
    });

    _flutterTts.setCompletionHandler(() {
      setState(() {
        _currentlySpeaking = null;
      });
    });
  }

  // نطق كلمة واحدة أو تعريف
  Future<void> _speak(String word, {String? fullText}) async {
    setState(() {
      _currentlySpeaking = word;
    });
    await _flutterTts.stop();
    await _flutterTts.speak(fullText ?? word);
  }

  // دالة لنطق محتوى الصفحة كاملاً (اختياري يمكنك استدعاؤها بزر)
  Future<void> _speakFullContent() async {
    // مثال لنطق قائمة كلمات الدرس بالتتابع
    List<String> words = ["Pastimes", "Interested in", "Ibex", "Zoologist", "Patient", "Physics", "Chemistry"];
    for (var w in words) {
      await _speak(w);
      await Future.delayed(const Duration(seconds: 2)); // فاصل زمني بين الكلمات
    }
  }

  @override
  void dispose() {
    _flutterTts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F4F8),
      appBar: AppBar(
        title: const Text('Vocabulary: Hassan & Laila', 
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 18)),
        backgroundColor: Colors.indigo[800],
        centerTitle: true,
        elevation: 5,
        actions: [
          IconButton(
            icon: const Icon(Icons.play_circle_fill, color: Colors.white, size: 30),
            onPressed: _speakFullContent, // زر لنطق الكلمات الأساسية بالتتابع
          )
        ],
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(25))
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionHeader("Reading Vocabulary", Icons.menu_book_rounded, Colors.indigo),
            _buildDetailedCard("Pastimes", "Hobbies", "الهوايات / أوقات الفراغ"),
            _buildDetailedCard("Interested in", "Wanting to know more about", "مهتم بـ"),
            _buildDetailedCard("Ibex", "A wild mountain goat", "الوعل (الماعز الجبلي)"),
            _buildDetailedCard("Zoologist", "A scientist who studies animals", "عالم حيوان"),
            _buildDetailedCard("Patient", "A person receiving medical care", "مريض"),
            _buildDetailedCard("Physics", "Study of matter and energy", "الفيزياء"),
            _buildDetailedCard("Chemistry", "Study of substances and reactions", "الكيمياء"),

            const SizedBox(height: 25),
            
            _buildSectionHeader("Synonyms (المعنى المقارب)", Icons.spellcheck, Colors.teal),
            _buildRelationCard("Pastimes", "Hobbies", "كلمات متقاربة"),
            _buildRelationCard("Patient", "Sick person", "كلمات متقاربة"),

            const SizedBox(height: 25),

            _buildSectionHeader("Opposites (العكس)", Icons.swap_horiz_rounded, Colors.orange[800]!),
            _buildRelationCard("Natural", "Artificial", "طبيعي × صناعي", isOpposite: true),

            const SizedBox(height: 25),

            _buildSectionHeader("Definitions (التعريفات)", Icons.find_in_page_rounded, Colors.red[700]!),
            _buildDefinitionTile("Tools", "The things you need to do a job", "الأدوات"),
            _buildDefinitionTile("Soil", "The ground you grow things in", "التربة"),
            _buildDefinitionTile("Fertilizers", "Food for plants", "الأسمدة"),
            _buildDefinitionTile("Compost", "Natural fertilizer", "السماد العضوي"),
            _buildDefinitionTile("Seeds", "The things plants grow from", "البذور"),
            _buildDefinitionTile("Pesticides", "Things that kill pests", "المبيدات"),

            const SizedBox(height: 30),
            _buildInstructionFooter(),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, IconData icon, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12, left: 5),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(width: 12),
          Text(title, style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold, color: color)),
        ],
      ),
    );
  }

  Widget _buildDetailedCard(String word, String meaning, String translation) {
    bool isSpeaking = _currentlySpeaking == word;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: isSpeaking ? Colors.yellow[100] : Colors.white, // تلوين الخلفية عند النطق
        borderRadius: BorderRadius.circular(18),
        border: isSpeaking ? Border.all(color: Colors.orange, width: 2) : null,
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        onTap: () => _speak(word, fullText: "$word. Meaning: $meaning"),
        title: Text(word, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: isSpeaking ? Colors.orange[900] : Colors.indigo[900])),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(meaning, style: TextStyle(color: Colors.grey[600], fontStyle: FontStyle.italic)),
            const SizedBox(height: 4),
            Text(translation, style: const TextStyle(color: Colors.teal, fontWeight: FontWeight.w600)),
          ],
        ),
        trailing: CircleAvatar(
          backgroundColor: isSpeaking ? Colors.orange : Colors.indigo[50],
          child: Icon(Icons.volume_up, color: isSpeaking ? Colors.white : Colors.indigo),
        ),
      ),
    );
  }

  Widget _buildRelationCard(String w1, String w2, String type, {bool isOpposite = false}) {
    return Container(
      padding: const EdgeInsets.all(15),
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: isOpposite 
            ? [Colors.orange[100]!, Colors.orange[50]!] 
            : [Colors.teal[100]!, Colors.teal[50]!],
        ),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: isOpposite ? Colors.orange[200]! : Colors.teal[200]!),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildClickableText(w1),
          Icon(isOpposite ? Icons.close_rounded : Icons.sync_rounded, 
               color: isOpposite ? Colors.orange[900] : Colors.teal[900]),
          _buildClickableText(w2),
          Text("($type)", style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildClickableText(String text) {
    bool isSpeaking = _currentlySpeaking == text;
    return InkWell(
      onTap: () => _speak(text),
      child: Text(text, style: TextStyle(
        fontWeight: FontWeight.bold, 
        fontSize: 15,
        color: isSpeaking ? Colors.red : Colors.black, // تلوين الكلمة عند النطق
        backgroundColor: isSpeaking ? Colors.yellow : Colors.transparent,
      )),
    );
  }

  Widget _buildDefinitionTile(String word, String def, String trans) {
    bool isSpeaking = _currentlySpeaking == word;
    return Card(
      color: isSpeaking ? Colors.red[50] : Colors.white,
      margin: const EdgeInsets.only(bottom: 8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: isSpeaking ? const BorderSide(color: Colors.red, width: 2) : BorderSide.none,
      ),
      child: ListTile(
        onTap: () => _speak(word, fullText: "$word: $def"),
        leading: Icon(Icons.label_important, color: isSpeaking ? Colors.orange : Colors.red),
        title: Text(word, style: TextStyle(fontWeight: FontWeight.bold, color: isSpeaking ? Colors.orange[900] : Colors.red)),
        subtitle: Text("$def - $trans"),
        trailing: Icon(isSpeaking ? Icons.pause_circle_filled : Icons.play_circle_fill, color: isSpeaking ? Colors.red : Colors.grey),
      ),
    );
  }

  Widget _buildInstructionFooter() {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.indigo[900],
        borderRadius: BorderRadius.circular(15),
      ),
      child: const Row(
        children: [
          Icon(Icons.lightbulb_outline, color: Colors.yellow),
          SizedBox(width: 15),
          Expanded(
            child: Text(
              "اضغط على أي بطاقة لتلوينها وسماع نطقها هي وتعريفها.",
              style: TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }
}