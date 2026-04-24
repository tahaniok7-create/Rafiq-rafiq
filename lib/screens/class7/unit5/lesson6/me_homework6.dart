import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class MeHomework6 extends StatefulWidget {
  const MeHomework6({super.key});

  @override
  State<MeHomework6> createState() => _MeHomework6State();
}

class _MeHomework6State extends State<MeHomework6> {
  final FlutterTts _flutterTts = FlutterTts();
  
  // وحدات التحكم للنصوص
  final TextEditingController _ageController = TextEditingController();
  final TextEditingController _countryController = TextEditingController();
  final TextEditingController _brotherController = TextEditingController();
  final TextEditingController _sisterController = TextEditingController();
  
  // وحدات تحكم لتمارين الترتيب
  final TextEditingController _order1Controller = TextEditingController();
  final TextEditingController _order2Controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.5);
  }

  void _speak(String text) async {
    await _flutterTts.stop();
    await _flutterTts.speak(text);
  }

  // ✅ حل جميع التمارين في الصفحة
  void _showCorrectAnswers() {
    setState(() {
      // حل التمرين (A)
      _ageController.text = "eleven";
      _countryController.text = "Egypt";
      _brotherController.text = "one";
      _sisterController.text = "two";
      
      // حل التمرين (C)
      _order1Controller.text = "Anne reads books after school.";
      _order2Controller.text = "Tom and Bill play football after school.";
    });
    _speak("All exercises have been solved correctly.");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text("Homework: Lesson 6"),
        backgroundColor: Colors.green.shade700,
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.check_circle, size: 28, color: Colors.white),
            onPressed: _showCorrectAnswers,
            tooltip: "Solve All",
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionHeader("A) About Aisha (Page 46) 📝"),
            _buildAishaForm(),
            const SizedBox(height: 30),
            
            _buildSectionHeader("B) Matching Verbs 🔗"),
            _buildMatchingExercise(),
            const SizedBox(height: 30),
            
            _buildSectionHeader("C) Re-order and Write 🧩"),
            _buildReorderExercise(),
            const SizedBox(height: 40),
            
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _showCorrectAnswers,
                icon: const Icon(Icons.auto_awesome),
                label: const Text("Show Perfect Solutions"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Text(
        title,
        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.green.shade900),
      ),
    );
  }

  Widget _buildAishaForm() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
        border: Border.all(color: Colors.green.shade100),
      ),
      child: Column(
        children: [
          _buildInlineField("Aisha is", _ageController, ". She is from", _countryController),
          const SizedBox(height: 15),
          _buildInlineField("She has got", _brotherController, "brother and", _sisterController),
          const Align(
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: EdgeInsets.only(top: 10),
              child: Text(" sisters.", style: TextStyle(fontSize: 17)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInlineField(String prefix, TextEditingController controller, String middle, [TextEditingController? controller2]) {
    return Wrap(
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        GestureDetector(onTap: () => _speak(prefix), child: Text("$prefix ", style: const TextStyle(fontSize: 17))),
        SizedBox(
          width: 90,
          child: TextField(
            controller: controller,
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.blueAccent, fontWeight: FontWeight.bold, fontSize: 18),
            decoration: const InputDecoration(hintText: "......", isDense: true),
          ),
        ),
        GestureDetector(onTap: () => _speak(middle), child: Text(" $middle ", style: const TextStyle(fontSize: 17))),
        if (controller2 != null)
          SizedBox(
            width: 90,
            child: TextField(
              controller: controller2,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.blueAccent, fontWeight: FontWeight.bold, fontSize: 18),
              decoration: const InputDecoration(hintText: "......", isDense: true),
            ),
          ),
      ],
    );
  }

  Widget _buildMatchingExercise() {
    // الأفعال والأسماء المرتبطة بها (الحل الصحيح)
    final pairs = [
      {"v": "play", "n": "football"},
      {"v": "watch", "n": "TV"},
      {"v": "read", "n": "books"},
      {"v": "listen to", "n": "the radio"},
    ];

    return Column(
      children: pairs.map((pair) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: () => _speak("Match ${pair['v']} with ${pair['n']}"),
                child: Text(pair['v']!),
              ),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 10),
              child: Icon(Icons.link, color: Colors.green),
            ),
            Expanded(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.blue.shade50, foregroundColor: Colors.blue.shade800),
                onPressed: () => _speak("Correct! We ${pair['v']} ${pair['n']}"),
                child: Text(pair['n']!),
              ),
            ),
          ],
        ),
      )).toList(),
    );
  }

  Widget _buildReorderExercise() {
    return Column(
      children: [
        _buildOrderBox("1. books. / reads / Anne / After school", "Anne reads books after school.", _order1Controller),
        const SizedBox(height: 15),
        _buildOrderBox("2. play / After school / Tom and Bill / football.", "Tom and Bill play football after school.", _order2Controller),
      ],
    );
  }

  Widget _buildOrderBox(String scrambled, String correct, TextEditingController controller) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(color: Colors.blueGrey.shade50, borderRadius: BorderRadius.circular(15)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: () => _speak(scrambled),
            child: Text(scrambled, style: const TextStyle(fontStyle: FontStyle.italic, color: Colors.blueGrey, fontSize: 15)),
          ),
          const Divider(height: 25),
          TextField(
            controller: controller,
            style: const TextStyle(fontSize: 16, color: Colors.blueAccent, fontWeight: FontWeight.bold),
            decoration: InputDecoration(
              hintText: "Type correctly here...",
              hintStyle: TextStyle(fontSize: 14, color: Colors.grey.shade400),
              border: InputBorder.none,
              isDense: true,
            ),
            onSubmitted: (val) {
              if(val.toLowerCase().trim() == correct.toLowerCase().trim() || val.toLowerCase().trim() == correct.toLowerCase().replaceAll('.', '').trim()) {
                _speak("Excellent! That is correct.");
              } else {
                _speak("Try again.");
              }
            },
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _ageController.dispose();
    _countryController.dispose();
    _brotherController.dispose();
    _sisterController.dispose();
    _order1Controller.dispose();
    _order2Controller.dispose();
    _flutterTts.stop();
    super.dispose();
  }
}