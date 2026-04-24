import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class ParkHomework5 extends StatefulWidget {
  const ParkHomework5({super.key});

  @override
  State<ParkHomework5> createState() => _ParkHomework5State();
}

class _ParkHomework5State extends State<ParkHomework5> {
  final FlutterTts _flutterTts = FlutterTts();
  int? _highlightedIndex;
  
  // وحدات التحكم للنصوص (لقسم الكتابة B)
  final List<TextEditingController> _controllers = List.generate(4, (index) => TextEditingController());

  // بيانات التدريب A
  final List<Map<String, String>> _practiceA = [
    {"en": "Let's go to the beach.", "ar": "لنذهب إلى الشاطئ"},
    {"en": "No. We went to the beach last Friday.", "ar": "لا، ذهبنا إلى الشاطئ الجمعة الماضية"},
    {"en": "Let's walk to the park.", "ar": "لنتمشى إلى الحديقة"},
    {"en": "OK.", "ar": "حسناً"},
  ];

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.4);
    _flutterTts.setCompletionHandler(() => setState(() => _highlightedIndex = null));
  }

  Future<void> _speak(String text, int index) async {
    await _flutterTts.stop();
    setState(() => _highlightedIndex = index);
    await _flutterTts.speak(text);
  }

  // وظيفة الحل التلقائي
  void _showAnswers() {
    setState(() {
      _controllers[0].text = "Let's phone our friend.";
      _controllers[1].text = "No. We phoned our friend yesterday.";
      _controllers[2].text = "Let's watch TV.";
      _controllers[3].text = "OK.";
    });
  }

  @override
  void dispose() {
    _flutterTts.stop();
    for (var c in _controllers) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Homework - Lesson 5", style: TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xFF0F172A),
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          TextButton.icon(
            onPressed: _showAnswers,
            icon: const Icon(Icons.auto_fix_high, color: Colors.amber),
            label: const Text("Solve", style: TextStyle(color: Colors.amber)),
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // قسم A: Read and Talk
            const Row(
              children: [
                Text("8.7  ", style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
                Text("A  Read and talk.", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 20),
            
            // تصميم المحادثة مع أيقونة الولدين
            Center(child: Icon(Icons.record_voice_over, size: 80, color: Colors.grey.shade400)),
            const SizedBox(height: 20),

            ...List.generate(_practiceA.length, (index) {
              bool isHighlighted = _highlightedIndex == index;
              return GestureDetector(
                onTap: () => _speak(_practiceA[index]['en']!, index),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
                  decoration: BoxDecoration(
                    color: isHighlighted ? Colors.indigo.withOpacity(0.1) : Colors.transparent,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        _practiceA[index]['en']!,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                          color: isHighlighted ? Colors.indigo : Colors.black,
                        ),
                      ),
                      Text(
                        _practiceA[index]['ar']!,
                        style: TextStyle(fontSize: 14, color: Colors.grey.shade400),
                      ),
                    ],
                  ),
                ),
              );
            }),

            const Divider(height: 40),

            // قسم الكلمات المقترحة
            const Text("Now use these:", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const Padding(
              padding: EdgeInsets.only(left: 20, top: 10),
              child: Text(
                "• phone our friend\n• go to a restaurant\n• watch TV\n• play football\n• do our homework",
                style: TextStyle(color: Colors.blueGrey, height: 1.6),
              ),
            ),

            const SizedBox(height: 30),

            // قسم B: Write
            const Row(
              children: [
                Text("B  Write.", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 15),

            // حقول الكتابة المحاكية للأسطر في الصورة
            ...List.generate(4, (index) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 15),
                child: Row(
                  children: [
                    Icon(index % 2 == 0 ? Icons.circle_outlined : Icons.circle, size: 12),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextField(
                        controller: _controllers[index],
                        decoration: const InputDecoration(
                          hintText: "Write here...",
                          contentPadding: EdgeInsets.symmetric(horizontal: 10),
                          enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.grey)),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }),
            
            const SizedBox(height: 30),
            Center(
              child: Text(
                "Click sentences in (A) to hear pronunciation",
                style: TextStyle(color: Colors.grey.shade400, fontStyle: FontStyle.italic, fontSize: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }
}