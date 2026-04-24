import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class LikeApplesHomework extends StatefulWidget {
  const LikeApplesHomework({super.key});

  @override
  State<LikeApplesHomework> createState() => _LikeApplesHomeworkState();
}

class _LikeApplesHomeworkState extends State<LikeApplesHomework> {
  final FlutterTts _flutterTts = FlutterTts();

  // مصفوفة لتخزين إجابات الطلاب (أي فاكهة اختار كل شخص)
  // 0: Banana, 1: Apple, 2: Orange, 3: Grapes
  Map<String, int?> selections = {
    "Tom": null,
    "Bill": null,
    "Anne": null,
    "Jack": null,
  };

  final Map<String, String> fruits = {
    "Banana": "🍌",
    "Apple": "🍎",
    "Orange": "🍊",
    "Grapes": "🍇",
  };

  final List<String> names = ["Tom", "Bill", "Anne", "Jack"];

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setPitch(1.0);
  }

  Future<void> _speak(String text) async {
    await _flutterTts.speak(text);
  }

  // قصة مسموعة قصيرة لتدريب الطالب
  void _playStory() {
    String story = "Listen carefully. Tom wants an orange. Bill wants an apple. Anne wants a banana. And Jack wants some grapes.";
    _speak(story);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Unit 4.5: Listen and Do"),
        backgroundColor: const Color(0xFF7BA8F5),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // الجزء الأول: القصة المسموعة
            _buildSectionHeader("A. Listen and do.", Icons.audiotrack),
            const SizedBox(height: 10),
            Center(
              child: ElevatedButton.icon(
                onPressed: _playStory,
                icon: const Icon(Icons.play_circle_fill),
                label: const Text("Listen to the Story"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF7BA8F5),
                  foregroundColor: Colors.white,
                ),
              ),
            ),
            const SizedBox(height: 20),

            // جدول التمارين (الأسماء والفواكه)
            _buildExerciseTable(),

            const SizedBox(height: 40),

            // الجزء الثاني: كتابة الجمل بناءً على الحل
            _buildSectionHeader("B. Read and write.", Icons.edit),
            const SizedBox(height: 15),
            _buildSentenceList(),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, IconData icon) {
    return Row(
      children: [
        Icon(icon, color: const Color(0xFF7BA8F5)),
        const SizedBox(width: 10),
        Text(
          title,
          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  Widget _buildExerciseTable() {
    return Column(
      children: [
        // صف الأيقونات (الفواكه)
        Row(
          children: [
            const Expanded(child: SizedBox()),
            ...fruits.values.map((emoji) => Expanded(
                  child: Center(child: Text(emoji, style: const TextStyle(fontSize: 30))),
                )),
          ],
        ),
        const Divider(thickness: 2),
        // صفوف الأسماء والاختيارات
        ...names.map((name) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Row(
                children: [
                  Expanded(
                    child: Text(name, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),
                  ),
                  ...List.generate(4, (index) => Expanded(
                        child: Radio<int>(
                          value: index,
                          groupValue: selections[name],
                          activeColor: const Color(0xFF7BA8F5),
                          onChanged: (val) {
                            setState(() {
                              selections[name] = val;
                            });
                          },
                        ),
                      )),
                ],
              ),
            )),
      ],
    );
  }

  Widget _buildSentenceList() {
    return Column(
      children: names.map((name) {
        int? selectedIndex = selections[name];
        String fruitName = selectedIndex != null ? fruits.keys.elementAt(selectedIndex) : ".......";
        String sentence = "$name wants an $fruitName.";
        
        // تصحيح "a" أو "an" برمجياً بشكل بسيط
        if (fruitName.toLowerCase().startsWith('b') || fruitName.toLowerCase().startsWith('g')) {
          sentence = "$name wants a $fruitName.";
        }

        return GestureDetector(
          onTap: () => _speak(sentence),
          child: Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(15),
            width: double.infinity,
            decoration: BoxDecoration(
              border: Border(bottom: BorderSide(color: Colors.grey.shade300)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    sentence,
                    style: TextStyle(
                      fontSize: 18,
                      color: selectedIndex != null ? Colors.black : Colors.grey,
                      fontStyle: selectedIndex != null ? FontStyle.normal : FontStyle.italic,
                    ),
                  ),
                ),
                if (selectedIndex != null)
                  const Icon(Icons.volume_up, color: Color(0xFF7BA8F5), size: 20),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}