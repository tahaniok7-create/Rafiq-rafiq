import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class ColoursHomeworkScreen extends StatefulWidget {
  const ColoursHomeworkScreen({super.key});

  @override
  State<ColoursHomeworkScreen> createState() => _ColoursHomeworkScreenState();
}

class _ColoursHomeworkScreenState extends State<ColoursHomeworkScreen> {
  final FlutterTts _tts = FlutterTts();
  
  final Map<String, String> _matchData = {
    "🔴 Red": "Apple 🍎",
    "🔵 Blue": "Sky ☁️",
    "🟢 Green": "Grass 🌱",
    "🟡 Yellow": "Sun ☀️",
  };

  String? _selectedWord;
  // ✅ تم حذف _selectedImage لأنه لم يكن مستخدماً
  final Map<String, String> _completedMatches = {};
  
  // ✅ تم تحويل المتحكم إلى final كما طلب المحلل
  final TextEditingController _fillController = TextEditingController();
  
  String? _selectedQuiz;
  Color _canvasColor = Colors.white;

  @override
  void initState() {
    super.initState();
    _setupTts();
  }

  // ✅ تنظيف المتحكم عند إغلاق الصفحة
  @override
  void dispose() {
    _fillController.dispose();
    super.dispose();
  }

  void _setupTts() async {
    await _tts.setLanguage("en-US");
    await _tts.setSpeechRate(0.4);
  }

  void _speak(String text) async {
    await _tts.stop();
    await _tts.speak(text);
  }

  void _checkMatch(String word, String image) {
    if (_matchData[word] == image) {
      setState(() {
        _completedMatches[word] = image;
        _selectedWord = null;
      });
      _speak("Correct! $word matches $image");
    } else {
      _speak("Try again!");
      setState(() {
        _selectedWord = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE1F5FE),
      appBar: AppBar(
        title: const Text("Color Homework 🎨"),
        backgroundColor: Colors.orangeAccent,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildSectionTitle("1. Fill the missing letter! ✍️"),
            _buildFillBlank(),
            const Divider(height: 40),
            
            _buildSectionTitle("2. Match the Color! 🔗"),
            _buildMatchingTask(),
            const Divider(height: 40),
            
            _buildSectionTitle("3. Choose the right answer! 🤔"),
            _buildQuizTask(),
            const Divider(height: 40),
            
            _buildSectionTitle("4. Pick & Paint! 🖌️"),
            _buildPaintTask(),
            
            const SizedBox(height: 50),
            _buildFinishButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.blueAccent));
  }

  Widget _buildFillBlank() {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text("What color is this? 🍎", style: TextStyle(fontSize: 18)),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text("R ", style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold)),
                SizedBox(
                  width: 50,
                  child: TextField(
                    controller: _fillController,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 25, color: Colors.red),
                    maxLength: 1,
                    decoration: const InputDecoration(counterText: ""),
                    onChanged: (val) {
                      if (val.toLowerCase() == "e") _speak("Excellent! E for Red");
                    },
                  ),
                ),
                const Text(" D", style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMatchingTask() {
    // جعل القائمة العشوائية ثابتة داخل دورة البناء الواحدة
    final List<String> shuffledImages = _matchData.values.toList()..shuffle();
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        Column(
          children: _matchData.keys.map((word) {
            bool isMatched = _completedMatches.containsKey(word);
            return GestureDetector(
              onTap: isMatched ? null : () {
                setState(() => _selectedWord = word);
                _speak(word);
              },
              child: Container(
                margin: const EdgeInsets.all(5),
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: _selectedWord == word ? Colors.yellow : (isMatched ? Colors.grey : Colors.white),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.blue),
                ),
                child: Text(word, style: const TextStyle(fontSize: 18)),
              ),
            );
          }).toList(),
        ),
        Column(
          children: shuffledImages.map((img) {
            bool isMatched = _completedMatches.containsValue(img);
            return GestureDetector(
              onTap: isMatched ? null : () {
                if (_selectedWord != null) {
                  _checkMatch(_selectedWord!, img);
                } else {
                  _speak(img);
                }
              },
              child: Container(
                margin: const EdgeInsets.all(5),
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: isMatched ? Colors.grey : Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.blue),
                ),
                child: Text(img, style: const TextStyle(fontSize: 18)),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildQuizTask() {
    return Wrap(
      spacing: 10,
      children: ["Yellow 🍌", "Blue 🌊", "Green 🌳"].map((choice) {
        return ChoiceChip(
          label: Text(choice),
          selected: _selectedQuiz == choice,
          onSelected: (selected) {
            setState(() => _selectedQuiz = choice);
            if (choice.contains("Yellow")) {
              _speak("Yes! The banana is yellow");
            } else {
              _speak("No, try again");
            }
          },
        );
      }).toList(),
    );
  }

  Widget _buildPaintTask() {
    return Column(
      children: [
        const Text("Tap a color to paint the magic box! ✨"),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _paintBrush(Colors.red, "Red"),
            _paintBrush(Colors.blue, "Blue"),
            _paintBrush(Colors.green, "Green"),
            _paintBrush(Colors.purple, "Purple"),
          ],
        ),
        const SizedBox(height: 20),
        AnimatedContainer(
          duration: const Duration(milliseconds: 500),
          width: 150,
          height: 100,
          decoration: BoxDecoration(
            color: _canvasColor,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.black26, width: 4),
          ),
          child: const Center(child: Text("Magic Box 🎁")),
        ),
      ],
    );
  }

  Widget _paintBrush(Color col, String name) {
    return GestureDetector(
      onTap: () {
        setState(() => _canvasColor = col);
        _speak(name);
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: CircleAvatar(backgroundColor: col, radius: 20),
      ),
    );
  }

  Widget _buildFinishButton() {
    return ElevatedButton.icon(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.green,
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
        // ✅ تم استخدام const هنا لتحسين الأداء
        shape: const StadiumBorder(),
      ),
      onPressed: () {
        _speak("Great job! You finished your homework!");
        Navigator.pop(context);
      },
      icon: const Icon(Icons.check_circle, color: Colors.white),
      label: const Text("Submit Homework", style: TextStyle(fontSize: 20, color: Colors.white)),
    );
  }
}