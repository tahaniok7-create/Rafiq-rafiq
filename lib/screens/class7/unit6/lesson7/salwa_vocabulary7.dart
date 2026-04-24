import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class SalwaVocabulary7 extends StatefulWidget {
  const SalwaVocabulary7({super.key});

  @override
  State<SalwaVocabulary7> createState() => _SalwaVocabulary7State();
}

class _SalwaVocabulary7State extends State<SalwaVocabulary7> {
  final FlutterTts _flutterTts = FlutterTts();

  // الكلمات المستهدفة في الدرس مع رموزها ومعانيها
  final List<Map<String, String>> _vocabList = [
    {"word": "House", "emoji": "🏠", "meaning": "A place where we live."},
    {"word": "Homework", "emoji": "📚", "meaning": "School work at home."},
    {"word": "Man", "emoji": "👨", "meaning": "An adult male."},
    {"word": "Money", "emoji": "💸", "meaning": "What we use to buy things."},
    {"word": "Father", "emoji": "🧔", "meaning": "A male parent."},
    {"word": "Look", "emoji": "👀", "meaning": "To use your eyes."},
  ];

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setPitch(1.2); // صوت طفولي قليلاً
    _flutterTts.setSpeechRate(0.4);
  }

  Future<void> _speak(String text) async {
    await _flutterTts.stop();
    await _flutterTts.speak(text);
  }

  @override
  void dispose() {
    _flutterTts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: true,
      onPopInvoked: (didPop) => _flutterTts.stop(),
      child: Scaffold(
        backgroundColor: const Color(0xFF1A1A2E), // خلفية ليلية مثيرة
        appBar: AppBar(
          title: const Text("Vocabulary Magazine 📕"),
          backgroundColor: Colors.transparent,
          elevation: 0,
        ),
        body: Column(
          children: [
            // مقدمة المجلة
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(colors: [Colors.pink, Colors.purple]),
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: Colors.white, width: 2),
                ),
                child: const Row(
                  children: [
                    Text("🌟", style: TextStyle(fontSize: 30)),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        "Tap the cards to hear the secrets of the words!",
                        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // قائمة الكلمات بأسلوب بطاقات المجلة
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: _vocabList.length,
                itemBuilder: (context, index) {
                  return _buildVocabCard(_vocabList[index]);
                },
              ),
            ),
            
            // قصة قصيرة في الأسفل (Mini Story)
            _buildBottomStory(),
          ],
        ),
      ),
    );
  }

  Widget _buildVocabCard(Map<String, String> item) {
    return GestureDetector(
      onTap: () => _speak("${item['word']}. It means: ${item['meaning']}"),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        height: 100,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.yellow.shade700, width: 3),
          boxShadow: const [BoxShadow(color: Colors.black45, offset: Offset(4, 4))],
        ),
        child: Row(
          children: [
            Container(
              width: 80,
              decoration: BoxDecoration(
                color: Colors.yellow.shade100,
                borderRadius: const BorderRadius.only(topLeft: Radius.circular(16), bottomLeft: Radius.circular(16)),
              ),
              child: Center(child: Text(item['emoji']!, style: const TextStyle(fontSize: 40))),
            ),
            const SizedBox(width: 15),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item['word']!,
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: Colors.indigo),
                ),
                Text(
                  item['meaning']!,
                  style: TextStyle(fontSize: 14, color: Colors.grey.shade600, fontWeight: FontWeight.w600),
                ),
              ],
            ),
            const Spacer(),
            const Icon(Icons.volume_up_rounded, color: Colors.purple),
            const SizedBox(width: 15),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomStory() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(topLeft: Radius.circular(30), topRight: Radius.circular(30)),
      ),
      child: Column(
        children: [
          const Text("📖 Mini Challenge", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.red)),
          const SizedBox(height: 10),
          GestureDetector(
            onTap: () => _speak("Salwa and Fatma are in the house. They look at the man."),
            child: const Text(
              "Salwa and Fatma are in the 🏠. They 👀 at the 👨.",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}