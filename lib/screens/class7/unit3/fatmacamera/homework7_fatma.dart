import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class Homework7Fatma extends StatefulWidget {
  const Homework7Fatma({super.key});

  @override
  State<Homework7Fatma> createState() => _Homework7FatmaState();
}

class _Homework7FatmaState extends State<Homework7Fatma> {
  final FlutterTts _tts = FlutterTts();
  
  // الفقرة الأولى: تصحيح منطق الطاولة (الإجابة الصحيحة صارت has got)
  final Map<int, String> _correctGrammar = {
    1: "has got",
    2: "has got", // ✅ تم التصحيح هنا: الطاولة لها أرجل
    3: "have got",
  };
  final Map<int, String?> _userGrammarSelection = {1: null, 2: null, 3: null};

  // الفقرة الثانية: الجمل الأربع كاملة
  final List<String> _s1Correct = ["Fatma", "can not find", "her camera."];
  final List<String> _s2Correct = ["Her father and mother", "have not got", "it."];
  final List<String> _s3Correct = ["Her brother", "has not got", "it."];
  final List<String> _s4Correct = ["Her small sister", "has not got", "it."];

  final List<String> _s1User = [];
  final List<String> _s2User = [];
  final List<String> _s3User = [];
  final List<String> _s4User = [];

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
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("3.13 Fatma's Camera", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildSectionHeader("A. Look and choose the correct word:"),
            _buildGrammarExercise(),
            const Divider(height: 40, thickness: 2, indent: 20, endIndent: 20),
            _buildSectionHeader("B. Re-order and write:"),
            _buildReorderExercise(),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(15),
      // ignore: deprecated_member_use
      color: Colors.teal.withOpacity(0.05),
      child: Text(title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: Colors.teal)),
    );
  }

  Widget _buildGrammarExercise() {
    return Padding(
      padding: const EdgeInsets.all(15),
      child: Column(
        children: [
          _buildGrammarRow(1, "He", "has got", "has not got", "a camera."),
          _buildGrammarRow(2, "It", "has got", "has not got", "legs."),
          _buildGrammarRow(3, "They", "have got", "have not got", "a boat."),
        ],
      ),
    );
  }

  Widget _buildGrammarRow(int id, String sub, String opt1, String opt2, String end) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text("$id. ", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
              Text(sub, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.indigo)),
              const SizedBox(width: 10),
              Text(end, style: const TextStyle(fontSize: 18)),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              _buildChoiceButton(id, opt1, sub, end),
              const SizedBox(width: 15),
              _buildChoiceButton(id, opt2, sub, end),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildChoiceButton(int id, String label, String sub, String end) {
    bool isSelected = _userGrammarSelection[id] == label;
    bool isCorrect = _correctGrammar[id] == label;
    Color btnColor = Colors.white;
    Color textColor = Colors.teal;

    if (isSelected) {
      btnColor = isCorrect ? Colors.green : Colors.red;
      textColor = Colors.white;
    }

    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: btnColor,
        foregroundColor: textColor,
        side: BorderSide(color: isSelected ? btnColor : Colors.teal),
        elevation: 0,
      ),
      onPressed: () {
        setState(() => _userGrammarSelection[id] = label);
        if (isCorrect) {
          _speak("$sub $label $end");
        } else {
          _speak(label);
          _speak("Incorrect, try again");
        }
      },
      child: Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
    );
  }

  Widget _buildReorderExercise() {
    return Padding(
      padding: const EdgeInsets.all(15),
      child: Column(
        children: [
          _buildReorderBox(1, _s1Correct, _s1User),
          const SizedBox(height: 25),
          _buildReorderBox(2, _s2Correct, _s2User),
          const SizedBox(height: 25),
          _buildReorderBox(3, _s3Correct, _s3User),
          const SizedBox(height: 25),
          _buildReorderBox(4, _s4Correct, _s4User),
        ],
      ),
    );
  }

  Widget _buildReorderBox(int id, List<String> correctOrder, List<String> userList) {
    List<String> available = correctOrder.where((w) => !userList.contains(w)).toList();
    if (userList.isEmpty) available.shuffle();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("Sentence $id:", style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.grey)),
            if (userList.isNotEmpty) 
              IconButton(
                icon: const Icon(Icons.refresh, size: 20, color: Colors.teal),
                onPressed: () => setState(() => userList.clear()),
              )
          ],
        ),
        Wrap(
          spacing: 8,
          children: available.map((word) => ActionChip(
            label: Text(word),
            onPressed: () {
              int nextIndex = userList.length;
              if (word == correctOrder[nextIndex]) {
                setState(() => userList.add(word));
                _speak(word);
                if (userList.length == correctOrder.length) {
                  Future.delayed(const Duration(milliseconds: 500), () {
                    _speak(userList.join(" "));
                  });
                }
              } else {
                _speak("Not this word");
              }
            },
          )).toList(),
        ),
        const SizedBox(height: 10),
        Container(
          width: double.infinity,
          constraints: const BoxConstraints(minHeight: 50),
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            // ignore: deprecated_member_use
            color: userList.length == correctOrder.length ? Colors.green.withOpacity(0.05) : Colors.grey.shade50,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: userList.length == correctOrder.length ? Colors.green : Colors.grey.shade300),
          ),
          child: Text(
            userList.join(" "),
            style: TextStyle(
              fontSize: 17, 
              fontWeight: FontWeight.bold, 
              color: userList.length == correctOrder.length ? Colors.green.shade700 : Colors.teal
            ),
          ),
        ),
      ],
    );
  }
}