import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class DoLesson7 extends StatefulWidget {
  const DoLesson7({super.key});

  @override
  State<DoLesson7> createState() => _DoLesson7State();
}

class _DoLesson7State extends State<DoLesson7> {
  final FlutterTts flutterTts = FlutterTts();
  String? currentSpokenText; 
  int? currentWordStart, currentWordEnd;

  final List<Map<String, String>> tasks = [
    {"en": "wash the dishes", "ar": "غسل الأطباق", "verb": "wash"},
    {"en": "mend a chair", "ar": "إصلاح الكرسي", "verb": "mend"},
    {"en": "tidy the room", "ar": "ترتيب الغرفة", "verb": "tidy"},
    {"en": "put some pictures up", "ar": "تعليق بعض الصور", "verb": "put"},
    {"en": "take some posters down", "ar": "إزالة بعض الملصقات", "verb": "take"},
    {"en": "water the plants", "ar": "سقي النباتات", "verb": "water"},
    {"en": "put my clothes away", "ar": "وضع ملابسي في مكانها", "verb": "put"},
  ];

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    flutterTts.setLanguage("en-US");
    flutterTts.setProgressHandler((String text, int start, int end, String word) {
      setState(() {
        currentSpokenText = text;
        currentWordStart = start;
        currentWordEnd = end;
      });
    });
    flutterTts.setCompletionHandler(() {
      setState(() {
        currentSpokenText = null;
        currentWordStart = null;
        currentWordEnd = null;
      });
    });
  }

  Future<void> _speak(String text) async {
    await flutterTts.stop();
    await flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Unit 2 - Lesson 7", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF008080),
        centerTitle: true, // تم جعل العنوان في المنتصف هنا
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("2.10 look, read and talk.", style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            const Text("Things to do", style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
            const SizedBox(height: 15),

            _buildTextSection(
              "This room in Tom's house is very untidy. His parents are coming home soon. What has Tom got to do?",
              "هذه الغرفة في منزل توم غير مرتبة للغاية. والداه قادمان للمنزل قريباً. ماذا يجب على توم أن يفعل؟"
            ),

            const SizedBox(height: 20),
            
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.asset(
                'assets/lessons/tom.jpg',
                width: double.infinity,
                // أضفنا ارتفاعاً ثابتاً للتأكد من حجز مكان للصورة
                height: 250, 
                fit: BoxFit.contain, // لتظهر الصورة كاملة دون قص
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 200,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.grey.shade300)
                    ),
                    child: const Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.image_not_supported, color: Colors.grey, size: 50),
                          SizedBox(height: 8),
                          Text("Image not found in assets", style: TextStyle(color: Colors.grey)),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 25),
            
            _buildConversationItem("Bill:", "Can you come out and play football?", "هل يمكنك الخروج ولعب كرة القدم؟"),
            _buildConversationItem("Tom:", "No. I can't.", "لا، لا أستطيع."),
            _buildConversationItem("Bill:", "Why not?", "لماذا لا؟"),
            _buildConversationItem("Tom:", "Because I've got to wash the dishes.", "لأن عليّ غسل الأطباق."),

            const Divider(height: 40, thickness: 1),

            const Text("Tasks to do:", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blueGrey)),
            const SizedBox(height: 10),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: tasks.map((task) => _buildTaskChip(task)).toList(),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildTextSection(String eng, String arb) {
    return GestureDetector(
      onTap: () => _speak(eng),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHighlightedText(eng),
          Text(arb, style: TextStyle(fontSize: 14, color: Colors.black.withOpacity(0.3))),
        ],
      ),
    );
  }

  Widget _buildConversationItem(String name, String text, String translation) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: GestureDetector(
        onTap: () => _speak(text),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("$name ", style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.blue, fontSize: 18)),
                Expanded(child: _buildHighlightedText(text)),
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(left: 45),
              child: Text(translation, style: TextStyle(fontSize: 14, color: Colors.black.withOpacity(0.3))),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHighlightedText(String text) {
    if (currentSpokenText != text || currentWordStart == null) {
      return Text(text, style: const TextStyle(fontSize: 18, height: 1.4, color: Colors.black));
    }
    return RichText(
      text: TextSpan(
        style: const TextStyle(fontSize: 18, height: 1.4, color: Colors.black),
        children: [
          TextSpan(text: text.substring(0, currentWordStart)),
          TextSpan(
            text: text.substring(currentWordStart!, currentWordEnd),
            style: const TextStyle(color: Colors.orange, fontWeight: FontWeight.bold, backgroundColor: Color(0xFFFFF9C4)),
          ),
          TextSpan(text: text.substring(currentWordEnd!)),
        ],
      ),
    );
  }

  Widget _buildTaskChip(Map<String, String> task) {
    String fullText = task['en']!;
    String verb = task['verb']!;
    String remaining = fullText.substring(verb.length);

    return InkWell(
      onTap: () => _speak(fullText),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade300),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 4)],
        ),
        child: Column(
          children: [
            RichText(
              text: TextSpan(
                children: [
                  const TextSpan(text: ". . . ", style: TextStyle(color: Colors.grey)),
                  TextSpan(text: verb, style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 16)),
                  TextSpan(text: remaining, style: const TextStyle(color: Colors.black, fontSize: 16)),
                ],
              ),
            ),
            const SizedBox(height: 4),
            Text(task['ar']!, style: TextStyle(fontSize: 12, color: Colors.black.withOpacity(0.3))),
          ],
        ),
      ),
    );
  }
}