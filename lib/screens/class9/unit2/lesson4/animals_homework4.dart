import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class AnimalsHomework4 extends StatefulWidget {
  const AnimalsHomework4({super.key});

  @override
  State<AnimalsHomework4> createState() => _AnimalsHomework4State();
}

class _AnimalsHomework4State extends State<AnimalsHomework4> {
  final FlutterTts flutterTts = FlutterTts();
  final Color primaryColor = const Color(0xFF2E7D32);

  // تخزين حالات الإجابات لأسئلة الاختيارات
  Map<int, String?> selectedAnswers = {};
  
  // بيانات أسئلة التوصيل
  List<String> matchingLeft = ["Snake", "Owl", "Wolf", "Elephant", "Lion"];
  List<String> matchingRight = ["🐘", "🐍", "🦁", "🦉", "🐺"];
  Map<String, String> matches = {};
  String? selectedLeft;

  final List<Map<String, dynamic>> quizQuestions = [
    {"q": "A reptile with a long body and no legs.", "a": "Snake", "options": ["Snake", "Cat", "Duck"]},
    {"q": "A famous bird with large eyes that hunts at night.", "a": "Owl", "options": ["Falcon", "Owl", "Bat"]},
    {"q": "The only mammal that can truly fly.", "a": "Bat", "options": ["Bat", "Ostrich", "Goose"]},
    {"q": "A graceful animal with branching antlers.", "a": "Deer", "options": ["Tiger", "Deer", "Camel"]},
    {"q": "A clever hunter that lives in groups called packs.", "a": "Wolf", "options": ["Wolf", "Gorilla", "Cat"]},
    {"q": "A powerful ape with big muscles and black hair.", "a": "Gorilla", "options": ["Monkey", "Gorilla", "Lion"]},
    {"q": "A lovely pet with soft fur and sharp claws.", "a": "Cat", "options": ["Cat", "Tiger", "Snake"]},
    {"q": "The largest bird in the world, but it cannot fly.", "a": "Ostrich", "options": ["Duck", "Goose", "Ostrich"]},
    {"q": "A water bird with a flat orange beak and webbed feet.", "a": "Duck", "options": ["Duck", "Falcon", "Owl"]},
    {"q": "A strong wild cat with beautiful orange fur and black stripes.", "a": "Tiger", "options": ["Lion", "Tiger", "Wolf"]},
  ];

  @override
  void initState() {
    super.initState();
    flutterTts.setLanguage("en-US");
    flutterTts.setSpeechRate(0.4);
    matchingRight.shuffle(); // عشوائية قائمة التوصيل
  }

  void _speak(String text) async {
    await flutterTts.stop();
    await flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F8E9),
      appBar: AppBar(
        title: const Text("Animals Homework", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: primaryColor,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionTitle("1. Choose the correct animal:", Icons.quiz),
            ...quizQuestions.asMap().entries.map((entry) => _buildQuizCard(entry.key, entry.value)),
            
            const SizedBox(height: 30),
            _buildSectionTitle("2. Match Name to Emoji:", Icons.extension),
            _buildMatchingSection(),
            const SizedBox(height: 50),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 15),
      child: Row(
        children: [
          Icon(icon, color: Colors.orange, size: 28),
          const SizedBox(width: 10),
          Text(title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.blueGrey)),
        ],
      ),
    );
  }

  Widget _buildQuizCard(int index, Map<String, dynamic> data) {
    return Card(
      margin: const EdgeInsets.only(bottom: 15),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Question ${index + 1}:", style: TextStyle(color: primaryColor, fontWeight: FontWeight.bold)),
            const SizedBox(height: 5),
            GestureDetector(
              onTap: () => _speak(data['q']),
              child: Text(data['q'], style: const TextStyle(fontSize: 17, height: 1.4)),
            ),
            const SizedBox(height: 15),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: data['options'].map<Widget>((option) {
                bool isSelected = selectedAnswers[index] == option;
                bool isCorrect = option == data['a'];
                
                Color btnColor = Colors.grey.shade200;
                if (isSelected) {
                  btnColor = isCorrect ? Colors.green : Colors.red;
                }

                return ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: btnColor,
                    foregroundColor: isSelected ? Colors.white : Colors.black87,
                    elevation: 0,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  onPressed: () {
                    setState(() {
                      selectedAnswers[index] = option;
                    });
                    _speak(option);
                  },
                  child: Text(option),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMatchingSection() {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // الأسماء (يسار)
          Column(
            children: matchingLeft.map((name) {
              bool isMatched = matches.containsKey(name);
              return GestureDetector(
                onTap: () {
                  if (!isMatched) {
                    setState(() => selectedLeft = name);
                    _speak(name);
                  }
                },
                child: Container(
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  decoration: BoxDecoration(
                    color: isMatched ? Colors.green.withOpacity(0.2) : (selectedLeft == name ? Colors.orange.withOpacity(0.3) : Colors.grey.shade100),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: selectedLeft == name ? Colors.orange : Colors.transparent),
                  ),
                  child: Text(name, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                ),
              );
            }).toList(),
          ),
          // الإيموجي (يمين)
          Column(
            children: matchingRight.map((emoji) {
              bool isMatched = matches.containsValue(emoji);
              return GestureDetector(
                onTap: () {
                  if (selectedLeft != null && !isMatched) {
                    // التحقق من صحة التوصيل
                    if (_checkMatch(selectedLeft!, emoji)) {
                      setState(() {
                        matches[selectedLeft!] = emoji;
                        selectedLeft = null;
                      });
                      _speak("Correct");
                    } else {
                      _speak("Try again");
                    }
                  }
                },
                child: Container(
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: isMatched ? Colors.green.withOpacity(0.2) : Colors.grey.shade100,
                    shape: BoxShape.circle,
                  ),
                  child: Text(emoji, style: const TextStyle(fontSize: 30)),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  bool _checkMatch(String name, String emoji) {
    Map<String, String> correctMap = {
      "Snake": "🐍", "Owl": "🦉", "Wolf": "🐺", "Elephant": "🐘", "Lion": "🦁"
    };
    return correctMap[name] == emoji;
  }
}