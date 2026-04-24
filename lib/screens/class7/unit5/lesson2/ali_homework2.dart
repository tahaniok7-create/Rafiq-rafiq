import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart'; // إضافة المكتبة

class AliHomework2 extends StatefulWidget {
  const AliHomework2({super.key});

  @override
  State<AliHomework2> createState() => _AliHomework2State();
}

class _AliHomework2State extends State<AliHomework2> {
  final FlutterTts flutterTts = FlutterTts(); // تعريف محرك النطق

  // دالة النطق
  Future<void> _speak(String text) async {
    await flutterTts.setLanguage("en-US");
    await flutterTts.speak(text);
  }

  // وحدات التحكم للنصوص لعرض الحلول
  final TextEditingController _aliUpController = TextEditingController(text: "gets");
  final TextEditingController _aliTimeController = TextEditingController(text: "7:00");
  final TextEditingController _schoolController = TextEditingController(text: "comes");
  final TextEditingController _homeController = TextEditingController(text: "goes");

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Read and write"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("5.9", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            const SizedBox(height: 10),
            const Text("Look!", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
            const SizedBox(height: 15),
            
            // جداول القواعد (Grammar Tables)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildGrammarTable(["I", "We", "You", "They"], ["come . . .", "get up . . .", "go . . ."]),
                _buildGrammarTable(["Tom", "Anne", "He", "She"], ["comes . . .", "gets up . . .", "goes . . ."]),
              ],
            ),
            
            const SizedBox(height: 40),

            // قسم التمارين مع الحلول
            _buildExerciseLine("Ali", _aliUpController, " up at ", _aliTimeController, "."),
            _buildExerciseLine("He", _schoolController, " to school at ", TextEditingController(text: "8:00"), "."),
            _buildExerciseLine("He", _homeController, " home at ", TextEditingController(text: "1:30"), "."),
            
            const SizedBox(height: 30),
            _buildExerciseLine("Tom", TextEditingController(text: "gets"), " up at ", TextEditingController(text: "6:30"), "."),
            _buildExerciseLine("He", TextEditingController(text: "goes to"), " school ", TextEditingController(text: "by bus"), "."),
            _buildExerciseLine("He", TextEditingController(text: "comes"), " home ", TextEditingController(text: "at 2:00"), "."),

            const SizedBox(height: 40),
            const Text("And you?", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            const SizedBox(height: 10),
            const Text("I ________________________________________________", style: TextStyle(fontSize: 16)),
            const Text("__________________________________________________", style: TextStyle(fontSize: 16)),
            
            const SizedBox(height: 20),
            const Align(
              alignment: Alignment.bottomRight,
              child: Text("39", style: TextStyle(color: Colors.grey, fontSize: 16)),
            ),
          ],
        ),
      ),
    );
  }

  // بناء جداول القواعد مع تفعيل النطق
  Widget _buildGrammarTable(List<String> pronouns, List<String> verbs) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black, width: 1.5),
      ),
      child: IntrinsicHeight(
        child: Row(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: pronouns.map((p) => GestureDetector(
                  onTap: () => _speak(p),
                  child: Text(p, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold))
                )).toList(),
              ),
            ),
            const VerticalDivider(color: Colors.black, thickness: 1.5, width: 0),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: verbs.map((v) => GestureDetector(
                  onTap: () => _speak(v.replaceAll(". . .", "")),
                  child: Text(v, style: const TextStyle(fontSize: 16))
                )).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // بناء سطر التمرين مع تفعيل النطق عند الضغط على الكلمات الثابتة
  Widget _buildExerciseLine(String startText, TextEditingController controller1, String middleText, TextEditingController controller2, String endText) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => _speak("$startText ${controller1.text} $middleText ${controller2.text}"),
            child: Text(startText, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w500))
          ),
          Expanded(
            child: TextField(
              controller: controller1,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),
              decoration: const InputDecoration(isDense: true, contentPadding: EdgeInsets.symmetric(vertical: 2)),
            ),
          ),
          Text(middleText, style: const TextStyle(fontSize: 17)),
          Expanded(
            child: TextField(
              controller: controller2,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),
              decoration: const InputDecoration(isDense: true, contentPadding: EdgeInsets.symmetric(vertical: 2)),
            ),
          ),
          Text(endText, style: const TextStyle(fontSize: 17)),
        ],
      ),
    );
  }
}