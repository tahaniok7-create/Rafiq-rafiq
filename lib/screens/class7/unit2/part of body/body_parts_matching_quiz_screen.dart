import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:shared_preferences/shared_preferences.dart'; // ✅ مكتبة التخزين

class BodyPartsMatchingQuizScreen extends StatefulWidget {
  const BodyPartsMatchingQuizScreen({super.key});

  @override
  State<BodyPartsMatchingQuizScreen> createState() => _BodyPartsMatchingQuizScreenState();
}

class _BodyPartsMatchingQuizScreenState extends State<BodyPartsMatchingQuizScreen> {
  final FlutterTts _tts = FlutterTts();
  
  int score = 0;
  int correctAnswers = 0;
  int wrongAnswers = 0;

  String? selectedWord;
  Map<String, String> completedMatches = {}; 
  List<String> history = []; // ✅ قائمة السجل

  final List<Map<String, String>> quizData = [
    {"word": "My eyes", "emoji": "👁️👁️"},
    {"word": "My ears", "emoji": "👂👂"},
    {"word": "My hands", "emoji": "✋✋"},
    {"word": "My legs", "emoji": "🦵🦵"},
    {"word": "My arms", "emoji": "💪💪"},
    {"word": "My feet", "emoji": "👣"}, 
  ];

  late List<String> shuffledWords;
  late List<Map<String, String>> shuffledEmojis;

  @override
  void initState() {
    super.initState();
    _initTts();
    _resetLists(); 
    _loadHistory(); // ✅ تحميل السجل عند البدء
  }

  // ✅ وظائف السجل
  Future<void> _loadHistory() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      history = prefs.getStringList('body_parts_history') ?? [];
    });
  }

  Future<void> _saveScore() async {
    final prefs = await SharedPreferences.getInstance();
    String timestamp = "${DateTime.now().day}/${DateTime.now().month} ${DateTime.now().hour}:${DateTime.now().minute}";
    history.insert(0, "Score: $score | $timestamp");
    if (history.length > 10) history = history.sublist(0, 10);
    await prefs.setStringList('body_parts_history', history);
    setState(() {});
  }

  Future<void> _clearHistory() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('body_parts_history');
    setState(() => history = []);
  }

  void _resetLists() {
    shuffledWords = quizData.map((e) => e['word']!).toList()..shuffle();
    shuffledEmojis = List.from(quizData)..shuffle();
  }

  void _initTts() async {
    await _tts.setLanguage("en-US");
    await _tts.setSpeechRate(0.4);
  }

  void _speak(String text) async {
    await _tts.stop();
    await _tts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FB),
      appBar: AppBar(
        title: const Text("Plural Body Parts 🧩"),
        backgroundColor: Colors.purpleAccent,
        centerTitle: true,
        actions: [
          // ✅ زر القائمة المنسدلة للسجل في شريط التطبيق
          PopupMenuButton<String>(
            icon: const Icon(Icons.history_rounded, color: Colors.white),
            onSelected: (val) {
              if (val == 'clear') _clearHistory();
            },
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            itemBuilder: (context) {
              if (history.isEmpty) {
                return [const PopupMenuItem(enabled: false, child: Text("No records yet 📭"))];
              }
              return [
                const PopupMenuItem(enabled: false, child: Text("History 🏆", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.purple))),
                const PopupMenuDivider(),
                ...history.map((s) => PopupMenuItem(enabled: false, child: Text(s, style: const TextStyle(fontSize: 13)))),
                const PopupMenuDivider(),
                const PopupMenuItem(value: 'clear', child: Text("Clear History 🗑️", style: TextStyle(color: Colors.red, fontSize: 12))),
              ];
            },
          ),
        ],
      ),
      body: Column(
        children: [
          _buildScoreBoard(),
          const Padding(
            padding: EdgeInsets.all(8.0),
            child: Text("Tap a Plural Word, then tap the correct Emojis!", 
              style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blueGrey)),
          ),
          Expanded(
            child: Row(
              children: [
                Expanded(child: _buildWordsColumn()),
                const VerticalDivider(width: 1),
                Expanded(child: _buildEmojisColumn()),
              ],
            ),
          ),
          _buildBottomAction(),
        ],
      ),
    );
  }

  Widget _buildScoreBoard() {
    return Container(
      padding: const EdgeInsets.all(15),
      margin: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4)],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _scoreTile("Correct ✅", "$correctAnswers", Colors.green),
          _scoreTile("Wrong ❌", "$wrongAnswers", Colors.red),
          _scoreTile("Score 🏆", "$score", Colors.purple),
        ],
      ),
    );
  }

  Widget _scoreTile(String label, String value, Color color) {
    return Column(
      children: [
        Text(label, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 12)),
        Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildWordsColumn() {
    return ListView.builder(
      padding: const EdgeInsets.all(10),
      itemCount: shuffledWords.length,
      itemBuilder: (context, index) {
        String word = shuffledWords[index];
        bool isMatched = completedMatches.containsKey(word);
        bool isSelected = selectedWord == word;

        return GestureDetector(
          onTap: isMatched ? null : () {
            setState(() => selectedWord = word);
            _speak(word);
          },
          child: Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: isMatched ? Colors.green[100] : (isSelected ? Colors.yellow[200] : Colors.white),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isMatched ? Colors.green : (isSelected ? Colors.orange : Colors.grey[300]!),
                width: 2,
              ),
            ),
            child: Center(
              child: Text(word, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
            ),
          ),
        );
      },
    );
  }

  Widget _buildEmojisColumn() {
    return ListView.builder(
      padding: const EdgeInsets.all(10),
      itemCount: shuffledEmojis.length,
      itemBuilder: (context, index) {
        var data = shuffledEmojis[index];
        String word = data['word']!;
        String emoji = data['emoji']!;
        bool isMatched = completedMatches.containsValue(word);

        return GestureDetector(
          onTap: isMatched ? null : () => _handleEmojiTap(word),
          child: Container(
            height: 80,
            margin: const EdgeInsets.only(bottom: 10),
            decoration: BoxDecoration(
              color: isMatched ? Colors.green[100] : Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isMatched ? Colors.green : Colors.grey[300]!,
                width: 2,
              ),
            ),
            child: Center(
              child: Text(emoji, style: const TextStyle(fontSize: 30)), 
            ),
          ),
        );
      },
    );
  }

  void _handleEmojiTap(String emojiWord) {
    if (selectedWord == null) {
      _speak("Choose a plural word first");
      return;
    }

    setState(() {
      if (selectedWord == emojiWord) {
        completedMatches[selectedWord!] = emojiWord;
        score += 15;
        correctAnswers++;
        _speak("Great! These are your ${selectedWord!.replaceAll('My ', '')}");
        selectedWord = null;
      } else {
        wrongAnswers++;
        _speak("Try again");
      }
    });

    if (completedMatches.length == quizData.length) {
      _saveScore(); // ✅ حفظ النتيجة عند الاكتمال
      _showSuccessDialog();
    }
  }

  void _showSuccessDialog() {
    _speak("Congratulations! You know your plural body parts!");
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Center(child: Text("🏆 PLURAL MASTER! 🏆", style: TextStyle(color: Colors.orange))),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.star, color: Colors.orange, size: 80),
            const SizedBox(height: 10),
            Text("You matched all pairs!\nFinal Score: $score", textAlign: TextAlign.center),
          ],
        ),
        actions: [
          Center(
            child: TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Awesome!"),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildBottomAction() {
    return Padding(
      padding: const EdgeInsets.all(15),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.purpleAccent,
          minimumSize: const Size(double.infinity, 50),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        ),
        onPressed: () {
          setState(() {
            completedMatches.clear();
            selectedWord = null;
            score = 0;
            correctAnswers = 0;
            wrongAnswers = 0;
            _resetLists(); 
          });
        },
        child: const Text("RESTART QUIZ", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      ),
    );
  }
}