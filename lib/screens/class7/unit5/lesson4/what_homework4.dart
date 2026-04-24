import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class WhatHomework4 extends StatefulWidget {
  const WhatHomework4({super.key});

  @override
  State<WhatHomework4> createState() => _WhatHomework4State();
}

class _WhatHomework4State extends State<WhatHomework4> {
  final FlutterTts _flutterTts = FlutterTts();

  // وحدات التحكم للنصوص
  final TextEditingController _aliUpAction = TextEditingController();
  final TextEditingController _aliUpTime = TextEditingController();
  final TextEditingController _aliSchoolAction = TextEditingController();
  final TextEditingController _aliSchoolTime = TextEditingController();
  final TextEditingController _aliHomeAction = TextEditingController();
  final TextEditingController _aliHomeTime = TextEditingController();

  final TextEditingController _tomUpAction = TextEditingController();
  final TextEditingController _tomUpTime = TextEditingController();
  final TextEditingController _tomSchoolAction = TextEditingController();
  final TextEditingController _tomSchoolTime = TextEditingController();
  final TextEditingController _tomHomeAction = TextEditingController();
  final TextEditingController _tomHomeTime = TextEditingController();

  @override
  void initState() {
    super.initState();
    // استدعاء الحلول تلقائياً عند فتح الصفحة
    _showAnswers();
  }

  // دالة النطق
  Future<void> _speak(String text) async {
    await _flutterTts.setLanguage("en-US");
    await _flutterTts.setPitch(1.0);
    await _flutterTts.speak(text);
  }

  // حل التمارين بناءً على القصة
  void _showAnswers() {
    setState(() {
      // Ali's Schedule
      _aliUpAction.text = "gets";      
      _aliUpTime.text = "six";
      _aliSchoolAction.text = "comes"; 
      _aliSchoolTime.text = "seven";
      _aliHomeAction.text = "goes";    
      _aliHomeTime.text = "one";

      // Tom's Schedule
      _tomUpAction.text = "gets up";   
      _tomUpTime.text = "eight";
      _tomSchoolAction.text = "comes to"; 
      _tomSchoolTime.text = "nine";
      _tomHomeAction.text = "goes";    
      _tomHomeTime.text = "four";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Homework: Read and write"),
        backgroundColor: Colors.teal,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildGrammarRef(), 
            const SizedBox(height: 30),

            _buildSectionTitle("Ali's Schedule"),
            _buildExerciseRow("Ali", _aliUpAction, "up at", _aliUpTime, "."),
            _buildExerciseRow("He", _aliSchoolAction, "to school at", _aliSchoolTime, "."),
            _buildExerciseRow("He", _aliHomeAction, "home at", _aliHomeTime, "."),

            const Divider(height: 40, thickness: 1.2),

            _buildSectionTitle("Tom's Schedule"),
            _buildExerciseRow("Tom", _tomUpAction, "at", _tomUpTime, "."),
            _buildExerciseRow("He", _tomSchoolAction, "school", _tomSchoolTime, "."),
            _buildExerciseRow("He", _tomHomeAction, "home", _tomHomeTime, "."),
            
            const SizedBox(height: 20), // مسافة بسيطة في نهاية الصفحة
          ],
        ),
      ),
    );
  }

  Widget _buildGrammarRef() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        border: Border.all(color: Colors.blue.shade200),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.lightbulb, color: Colors.orange),
              SizedBox(width: 8),
              Text("Look!", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20, color: Colors.blue)),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _grammarBox("I, We, You, They", "come / get up / go"),
              const Icon(Icons.arrow_forward, color: Colors.blueGrey),
              _grammarBox("Tom, He, She", "comes / gets up / goes"),
            ],
          ),
        ],
      ),
    );
  }

  Widget _grammarBox(String pronouns, String verbs) {
    return Column(
      children: [
        Text(pronouns, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black87, fontSize: 13)),
        const SizedBox(height: 4),
        Text(verbs, style: const TextStyle(fontStyle: FontStyle.italic, color: Colors.indigo, fontSize: 12)),
      ],
    );
  }

  Widget _buildExerciseRow(String start, TextEditingController c1, String middle, TextEditingController c2, String end) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: Wrap(
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          Text("$start ", style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
          _inputField(c1, 90),
          Text(" $middle ", style: const TextStyle(fontSize: 16)),
          _inputField(c2, 80),
          Text(end, style: const TextStyle(fontSize: 16)),
          const SizedBox(width: 10),
          IconButton(
            icon: const Icon(Icons.play_circle_fill, size: 28, color: Colors.teal),
            onPressed: () {
              String sentence = "$start ${c1.text} $middle ${c2.text}";
              _speak(sentence);
            },
          )
        ],
      ),
    );
  }

  Widget _inputField(TextEditingController controller, double width) {
    return SizedBox(
      width: width,
      child: TextField(
        controller: controller,
        textAlign: TextAlign.center,
        style: const TextStyle(color: Colors.blue, fontWeight: FontWeight.bold, fontSize: 16),
        decoration: const InputDecoration(
          isDense: true,
          contentPadding: EdgeInsets.symmetric(vertical: 4),
          enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.black54, width: 1.5)),
          focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.teal, width: 2)),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 10, bottom: 10),
      child: Text(
        title,
        style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w900, color: Colors.teal, letterSpacing: 0.5),
      ),
    );
  }

  @override
  void dispose() {
    _aliUpAction.dispose(); _aliUpTime.dispose();
    _aliSchoolAction.dispose(); _aliSchoolTime.dispose();
    _aliHomeAction.dispose(); _aliHomeTime.dispose();
    _tomUpAction.dispose(); _tomUpTime.dispose();
    _tomSchoolAction.dispose(); _tomSchoolTime.dispose();
    _tomHomeAction.dispose(); _tomHomeTime.dispose();
    _flutterTts.stop();
    super.dispose();
  }
}