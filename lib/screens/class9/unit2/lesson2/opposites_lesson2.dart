import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class OppositesLesson2 extends StatefulWidget {
  const OppositesLesson2({super.key});

  @override
  State<OppositesLesson2> createState() => _OppositesLesson2State();
}

class _OppositesLesson2State extends State<OppositesLesson2> {
  final FlutterTts flutterTts = FlutterTts();

  final List<Map<String, String>> lessonData = [
    {"emoji": "🧠❌", "text": "Tom has got a bad memory. He forgets everything.", "translation": "توم لديه ذاكرة سيئة. هو ينسى كل شيء.", "speech": "Tom has got a bad memory. He forgets everything."},
    {"emoji": "📚🧹", "text": "John is untidy, so he is bad at finding things.", "translation": "جون غير مرتب، لذا هو سيئ في إيجاد الأشياء.", "speech": "John is untidy, so he is bad at finding things."},
    {"emoji": "✍️✅", "text": "Simon is hard-working. He is also very helpful.", "translation": "سايمون مجتهد. هو أيضاً متعاون جداً.", "speech": "Simon is hard-working. He is also very helpful."},
    {"emoji": "😴⚽", "text": "John is lazy. He is not very good at games.", "translation": "جون كسول. هو ليس جيداً جداً في الألعاب.", "speech": "John is lazy. He is not very good at games."},
    {"emoji": "🤝😊", "text": "Jim is polite and friendly.", "translation": "جيم مهذب وودود.", "speech": "Jim is polite and friendly."},
    {"emoji": "🧠💡", "text": "Simon has got a good memory. He remembers everything.", "translation": "سايمون لديه ذاكرة جيدة. هو يتذكر كل شيء.", "speech": "Simon has got a good memory. He remembers everything."},
    {"emoji": "👕✨", "text": "Jim is tidy. He puts things in the right places.", "translation": "جيم مرتب. هو يضع الأشياء في أماكنها الصحيحة.", "speech": "Jim is tidy. He puts things in the right places."},
    {"emoji": "😤👎", "text": "Tom is rude. He does not think of other people.", "translation": "توم فظ. هو لا يفكر في الآخرين.", "speech": "Tom is rude. He does not think of other people."},
  ];

  @override
  void initState() {
    super.initState();
    flutterTts.setLanguage("en-US");
  }

  Future<void> _speak(String text) async => await flutterTts.speak(text);

  TextSpan _buildHighlightedText(String text) {
    final verbs = ['has', 'got', 'forgets', 'is', 'finding', 'working', 'remembers', 'puts', 'think', 'does'];
    List<TextSpan> spans = [];
    text.split(' ').forEach((word) {
      bool isVerb = verbs.contains(word.replaceAll(RegExp(r'[.,]'), '').toLowerCase());
      spans.add(TextSpan(
        text: '$word ',
        style: TextStyle(color: isVerb ? Colors.red : Colors.black87, fontWeight: isVerb ? FontWeight.bold : FontWeight.normal, fontSize: 16),
      ));
    });
    return TextSpan(children: spans);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: const Text("Opposites Flashcards", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: Colors.indigo,
        centerTitle: true,
        elevation: 0,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.85,
          mainAxisSpacing: 15,
          crossAxisSpacing: 15,
        ),
        itemCount: lessonData.length,
        itemBuilder: (context, index) {
          final item = lessonData[index];
          return GestureDetector(
            onTap: () => _speak(item['speech']!),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(item['emoji']!, style: const TextStyle(fontSize: 35)),
                  const SizedBox(height: 10),
                  RichText(textAlign: TextAlign.center, text: _buildHighlightedText(item['text']!)),
                  const SizedBox(height: 5),
                  Text(item['translation']!, textAlign: TextAlign.center, style: TextStyle(color: Colors.grey.shade400, fontSize: 12)),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}