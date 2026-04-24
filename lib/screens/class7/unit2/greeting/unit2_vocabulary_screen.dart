import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class Unit2VocabularyScreen extends StatefulWidget {
  final Color themeColor;
  const Unit2VocabularyScreen({super.key, required this.themeColor});

  @override
  State<Unit2VocabularyScreen> createState() => _Unit2VocabularyScreenState();
}

class _Unit2VocabularyScreenState extends State<Unit2VocabularyScreen> {
  final FlutterTts flutterTts = FlutterTts();
  String currentlySpeaking = ""; // لتحديد الكلمة التي تُقرأ الآن

  // قائمة المفردات الشاملة للتحيات مع أيقونات وألوان عصرية
  final List<Map<String, dynamic>> vocabularyList = [
    {"word": "Hello", "arabic": "مرحباً", "icon": Icons.waving_hand, "color": Colors.orange},
    {"word": "Good morning", "arabic": "صباح الخير", "icon": Icons.wb_sunny_rounded, "color": Colors.amber},
    {"word": "Good afternoon", "arabic": "طاب مساؤك (ظهراً)", "icon": Icons.light_mode, "color": Colors.orangeAccent},
    {"word": "Good evening", "arabic": "مساء الخير", "icon": Icons.moped_rounded, "color": Colors.indigo},
    {"word": "Good night", "arabic": "تصبح على خير", "icon": Icons.nightlight_round, "color": Colors.deepPurple},
    {"word": "Goodbye", "arabic": "مع السلامة", "icon": Icons.exit_to_app_rounded, "color": Colors.redAccent},
    {"word": "Teacher", "arabic": "معلم / معلمة", "icon": Icons.school, "color": Colors.blue},
    {"word": "Friend", "arabic": "صديق", "icon": Icons.people_alt, "color": Colors.green},
  ];

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    flutterTts.setLanguage("en-US");
    flutterTts.setPitch(1.0);
    flutterTts.setSpeechRate(0.5); // سرعة متوسطة ليتعلم الطفل بوضوح

    flutterTts.setProgressHandler((String text, int start, int end, String word) {
      setState(() {
        currentlySpeaking = word.replaceAll(RegExp(r'[^\w]'), '').toLowerCase();
      });
    });

    flutterTts.setCompletionHandler(() {
      setState(() {
        currentlySpeaking = "";
      });
    });
  }

  Future<void> _speak(String text) async {
    await flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA), // خلفية هادئة وعصرية
      appBar: AppBar(
        title: const Text("Unit 2 Vocabulary", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: widget.themeColor,
        elevation: 0,
        centerTitle: true,
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: widget.themeColor,
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.auto_awesome, color: Colors.white),
                SizedBox(width: 10),
                Text(
                  "Tap to hear and learn!",
                  style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w500),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: vocabularyList.length,
              itemBuilder: (context, index) {
                final item = vocabularyList[index];
                return _buildVocabCard(item);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVocabCard(Map<String, dynamic> item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () => _speak(item['word']),
          child: Padding(
            padding: const EdgeInsets.all(15),
            child: Row(
              children: [
                // أيقونة ملونة داخل دائرة ناعمة
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: item['color'].withOpacity(0.1),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Icon(item['icon'], color: item['color'], size: 30),
                ),
                const SizedBox(width: 20),
                // الكلمة ومعناها
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildHighlightableText(item['word']),
                      Text(
                        item['arabic'],
                        style: TextStyle(color: Colors.grey.shade600, fontSize: 14),
                      ),
                    ],
                  ),
                ),
                // زر الصوت
                Icon(Icons.volume_up_rounded, color: widget.themeColor.withValues(alpha: 0.1)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // دالة تقسيم النص وتلوين الكلمات عند القراءة
  Widget _buildHighlightableText(String fullText) {
    List<String> words = fullText.split(" ");
    return Wrap(
      children: words.map((word) {
        String cleanWord = word.replaceAll(RegExp(r'[^\w]'), '').toLowerCase();
        bool isSelected = currentlySpeaking == cleanWord;
        return Padding(
          padding: const EdgeInsets.only(right: 4),
          child: Text(
            word,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: isSelected ? Colors.red : Colors.black87,
            ),
          ),
        );
      }).toList(),
    );
  }
}