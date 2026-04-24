import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class CanVocabulary6 extends StatefulWidget {
  const CanVocabulary6({super.key});

  @override
  State<CanVocabulary6> createState() => _CanVocabulary6State();
}

class _CanVocabulary6State extends State<CanVocabulary6> {
  final FlutterTts _flutterTts = FlutterTts();
  final Map<int, bool> _revealedAnswers = {};

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.4);
    _flutterTts.setPitch(1.0);
  }

  Future<void> _speak(String text) async {
    await _flutterTts.speak(text);
  }

  // قائمة الأسئلة (20 سؤال)
  final List<Map<String, String>> quizData = [
    {"q": "A cup ___ tea", "a": "of", "e": "☕", "full": "A cup of tea"},
    {"q": "Apples ___ oranges", "a": "and", "e": "🍎🍊", "full": "Apples and oranges"},
    {"q": "Tea ___ coffee?", "a": "or", "e": "☕❓🍵", "full": "Tea or coffee?"},
    {"q": "A glass ___ water", "a": "of", "e": "🥛", "full": "A glass of water"},
    {"q": "Bread ___ cheese", "a": "and", "e": "🍞🧀", "full": "Bread and cheese"},
    {"q": "Milk ___ juice?", "a": "or", "e": "🥛❓🧃", "full": "Milk or juice?"},
    {"q": "A bottle ___ Pepsi", "a": "of", "e": "🍾", "full": "A bottle of Pepsi"},
    {"q": "Meat ___ rice", "a": "and", "e": "🥩🍚", "full": "Meat and rice"},
    {"q": "Cake ___ sweets?", "a": "or", "e": "🍰❓🍬", "full": "Cake or sweets?"},
    {"q": "A piece ___ bread", "a": "of", "e": "🍞", "full": "A piece of bread"},
    {"q": "Eggs ___ beans", "a": "and", "e": "🥚🥘", "full": "Eggs and beans"},
    {"q": "Red ___ blue?", "a": "or", "e": "🔴❓🔵", "full": "Red or blue?"},
    {"q": "A bag ___ dates", "a": "of", "e": "🛍️🌴", "full": "A bag of dates"},
    {"q": "Chicken ___ chips", "a": "and", "e": "🍗🍟", "full": "Chicken and chips"},
    {"q": "Big ___ small?", "a": "or", "e": "🐘❓🐭", "full": "Big or small?"},
    {"q": "A box ___ eggs", "a": "of", "e": "📦🥚", "full": "A box of eggs"},
    {"q": "Dad ___ Mum", "a": "and", "e": "👨‍👩‍👦", "full": "Dad and Mum"},
    {"q": "Hot ___ cold?", "a": "or", "e": "🔥❓❄️", "full": "Hot or cold?"},
    {"q": "A bowl ___ soup", "a": "of", "e": "🥣", "full": "A bowl of soup"},
    {"q": "Pen ___ pencil", "a": "and", "e": "🖊️✏️", "full": "Pen and pencil"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: const Text("Grammar: of - and - or"),
        backgroundColor: Colors.indigo,
        elevation: 0,
      ),
      body: Column(
        children: [
          _buildHelperHeader(),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(15),
              itemCount: quizData.length,
              itemBuilder: (context, index) {
                return _buildQuizCard(index);
              },
            ),
          ),
        ],
      ),
    );
  }

  // الجزء العلوي لشرح القاعدة
  Widget _buildHelperHeader() {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: const BoxDecoration(
        color: Colors.indigo,
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _ruleIcon("of", "Container", Colors.orange),
          _ruleIcon("and", "Together", Colors.green),
          _ruleIcon("or", "Choice", Colors.red),
        ],
      ),
    );
  }

  Widget _ruleIcon(String title, String desc, Color col) {
    return Column(
      children: [
        CircleAvatar(backgroundColor: col, child: Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
        const SizedBox(height: 5),
        Text(desc, style: const TextStyle(color: Colors.white70, fontSize: 12)),
      ],
    );
  }

  // بطاقة السؤال التفاعلية
  Widget _buildQuizCard(int index) {
    bool isRevealed = _revealedAnswers[index] ?? false;
    var item = quizData[index];

    return GestureDetector(
      onTap: () {
        setState(() => _revealedAnswers[index] = true);
        _speak(item['full']!);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: isRevealed ? Colors.white : Colors.white.withOpacity(0.9),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: isRevealed ? Colors.indigo : Colors.transparent, width: 2),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
        ),
        child: Row(
          children: [
            Text(item['e']!, style: const TextStyle(fontSize: 30)),
            const SizedBox(width: 15),
            Expanded(
              child: RichText(
                text: TextSpan(
                  style: const TextStyle(fontSize: 18, color: Colors.black87),
                  children: [
                    TextSpan(text: item['q']!.split("___")[0]),
                    TextSpan(
                      text: isRevealed ? " ${item['a']} " : " ___ ",
                      style: TextStyle(
                        color: isRevealed ? Colors.redAccent : Colors.indigo,
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                    TextSpan(text: item['q']!.split("___")[1]),
                  ],
                ),
              ),
            ),
            Icon(
              isRevealed ? Icons.volume_up : Icons.touch_app,
              color: isRevealed ? Colors.green : Colors.grey.shade400,
            ),
          ],
        ),
      ),
    );
  }
}