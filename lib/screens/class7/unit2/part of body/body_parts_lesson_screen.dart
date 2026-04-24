import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class BodyPartsLessonScreen extends StatefulWidget {
  const BodyPartsLessonScreen({super.key});

  @override
  State<BodyPartsLessonScreen> createState() => _BodyPartsLessonScreenState();
}

class _BodyPartsLessonScreenState extends State<BodyPartsLessonScreen> {
  final FlutterTts _tts = FlutterTts();

  // ✅ القائمة المحدثة بصيغة الجمع وإيموجي مزدوج للتعبير عن الجمع بصرياً
  final List<Map<String, String>> bodyParts = [
    {"en": "My arms", "ar": "ذراعاي", "emoji": "💪💪"},
    {"en": "My legs", "ar": "ساقاي", "emoji": "🦵🦵"},
    {"en": "My fingers", "ar": "أصابع يدي", "emoji": "🖐️🖐️"},
    {"en": "My toes", "ar": "أصابع قدمي", "emoji": "🦶🦶"},
    {"en": "My eyes", "ar": "عيناي", "emoji": "👀"},
    {"en": "My ears", "ar": "أذناي", "emoji": "👂👂"},
    {"en": "My mouth", "ar": "فمي", "emoji": "👄"},
    {"en": "My nose", "ar": "أنفي", "emoji": "👃"},
    {"en": "My feet", "ar": "قدماي", "emoji": "👣"},
    {"en": "My hands", "ar": "يداي", "emoji": "🙌"},
    {"en": "My head", "ar": "رأسي", "emoji": "👤"},
    {"en": "My knees", "ar": "ركبتاي", "emoji": "🦵🦵"},
  ];

  @override
  void initState() {
    super.initState();
    _initTts();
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
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text("Lesson 5: Put them together", 
          style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.volume_up),
            onPressed: () => _speak("Lesson five. Put them together."),
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text(
              "Put them together 🧩",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.blueGrey),
            ),
            const SizedBox(height: 20),
            
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3, 
                childAspectRatio: 0.85,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
              itemCount: bodyParts.length,
              itemBuilder: (context, index) {
                final part = bodyParts[index];
                return InkWell(
                  onTap: () => _speak(part['en']!),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.1),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        )
                      ],
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(part['emoji']!, style: const TextStyle(fontSize: 30)),
                        const SizedBox(height: 8),
                        Text(
                          part['en']!,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold, 
                            fontSize: 12, 
                            color: Colors.blueAccent
                          ),
                        ),
                        Text(
                          part['ar']!,
                          style: const TextStyle(color: Colors.grey, fontSize: 10),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
            
            const SizedBox(height: 40),
            _buildConversationArea(),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildConversationArea() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.blue.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: Colors.blue.withValues(alpha: 0.1)),
      ),
      child: Column(
        children: [
          _chatBubble("Put them together.", true, "👧"),
          const SizedBox(height: 15),
          _chatBubble("That's me.", false, "👦"),
        ],
      ),
    );
  }

  Widget _chatBubble(String text, bool isLeft, String avatar) {
    return InkWell(
      onTap: () => _speak(text),
      child: Row(
        mainAxisAlignment: isLeft ? MainAxisAlignment.start : MainAxisAlignment.end,
        children: [
          if (isLeft) CircleAvatar(backgroundColor: Colors.pink[100], child: Text(avatar)),
          Flexible(
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 10),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(15),
                  topRight: const Radius.circular(15),
                  bottomLeft: Radius.circular(isLeft ? 0 : 15),
                  bottomRight: Radius.circular(isLeft ? 15 : 0),
                ),
                boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4)],
              ),
              child: Text(text, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ),
          ),
          if (!isLeft) CircleAvatar(backgroundColor: Colors.blue[100], child: Text(avatar)),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _tts.stop();
    super.dispose();
  }
}