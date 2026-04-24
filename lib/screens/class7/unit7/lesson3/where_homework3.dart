import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class WhereHomework3 extends StatefulWidget {
  const WhereHomework3({super.key});

  @override
  State<WhereHomework3> createState() => _WhereHomework3State();
}

class _WhereHomework3State extends State<WhereHomework3> {
  final FlutterTts _flutterTts = FlutterTts();

  // حلول التمرين الأول (التوصيل والكتابة)
  final Map<int, String> _quiz1Answers = {
    1: "is doing her homework.", // Salwa
    2: "is cleaning his shoes.", // Ahmed
    3: "is drinking a Pepsi.",   // Aisha
    4: "is watching TV.",       // Sameera
    5: "is reading a book.",     // Ali
  };

  // حلول التمرين الثاني (أين هم؟)
  final List<Map<String, String>> _locationAnswers = [
    {"name": "Salwa", "place": "bedroom"},
    {"name": "Ahmed", "place": "hall"},
    {"name": "Aisha", "place": "kitchen"},
    {"name": "Sameera", "place": "living room"},
    {"name": "Ali", "place": "bedroom"},
  ];

  @override
  void dispose() {
    _flutterTts.stop();
    super.dispose();
  }

  Future<void> _speak(String text) async {
    await _flutterTts.setLanguage("en-US");
    await _flutterTts.setSpeechRate(0.4);
    await _flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: const Text("Homework: Unit 7"),
        backgroundColor: const Color(0xFF20BF6B),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionHeader("A. What are they doing?", Icons.connect_without_contact),
            const SizedBox(height: 10),
            _buildMatchingQuiz(),
            
            const SizedBox(height: 30),
            
            _buildSectionHeader("B. Where are they?", Icons.location_on),
            const SizedBox(height: 10),
            _buildLocationQuiz(),
            
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, IconData icon) {
    return Row(
      children: [
        Icon(icon, color: const Color(0xFF20BF6B)),
        const SizedBox(width: 10),
        Text(title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
      ],
    );
  }

  // تصميم تمرين التوصيل (الأسماء مع الأفعال)
  Widget _buildMatchingQuiz() {
    List<String> names = ["Salwa", "Ahmed", "Aisha", "Sameera", "Ali"];
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          children: List.generate(names.length, (index) {
            String name = names[index];
            String action = _quiz1Answers[index + 1]!;
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: InkWell(
                onTap: () => _speak("$name $action"),
                child: Row(
                  children: [
                    CircleAvatar(
                      backgroundColor: const Color(0xFF20BF6B).withOpacity(0.1),
                      child: Text("${index + 1}", style: const TextStyle(color: Color(0xFF20BF6B))),
                    ),
                    const SizedBox(width: 15),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(name, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                          Text(action, style: const TextStyle(fontSize: 15, color: Colors.blueGrey, fontStyle: FontStyle.italic)),
                        ],
                      ),
                    ),
                    const Icon(Icons.check_circle, color: Colors.green, size: 20),
                  ],
                ),
              ),
            );
          }),
        ),
      ),
    );
  }

  // تصميم تمرين إكمال الفراغات (الأماكن)
  Widget _buildLocationQuiz() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          children: _locationAnswers.map((item) {
            String fullSentence = "${item['name']} is in the ${item['place']}.";
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: InkWell(
                onTap: () => _speak(fullSentence),
                child: Row(
                  children: [
                    Text("${item['name']} is in the ", style: const TextStyle(fontSize: 16)),
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.only(bottom: 2),
                        decoration: const BoxDecoration(
                          border: Border(bottom: BorderSide(color: Colors.black26, width: 1.5)),
                        ),
                        child: Text(
                          item['place']!,
                          style: const TextStyle(
                            fontSize: 16, 
                            color: Colors.blue, 
                            fontWeight: FontWeight.bold,
                            fontFamily: 'Cursive',
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}