import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class Homework3Where extends StatefulWidget {
  const Homework3Where({super.key});

  @override
  State<Homework3Where> createState() => _Homework3WhereState();
}

class _Homework3WhereState extends State<Homework3Where> {
  final FlutterTts _flutterTts = FlutterTts();
  final Map<String, String> _userAnswers = {};
  
  // لبيانات سؤال التوصيل (Matching)
  String? _selectedKey;
  final Map<String, String> _matchingPairs = {
    "He's": "England",
    "She's": "Sudan",
    "I'm": "Yemen",
  };
  final Map<String, String> _userMatches = {};

  // نص القصة الكامل
  final String _story = 
      "Listen carefully! Tom is eleven years old and he is from England. "
      "His friend is Bill. Bill is also eleven. "
      "Anne is Tom's sister. She is ten years old. "
      "They are all in the classroom now.";

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() async {
    await _flutterTts.setLanguage("en-US");
    await _flutterTts.setSpeechRate(0.4);
  }

  void _speak(String text) async {
    await _flutterTts.stop();
    await _flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F5F9),
      appBar: AppBar(
        title: const Text("Unit 3: Full Homework", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- 1. صندوق القصة (The Story) ---
            _buildStoryBox(),

            const SizedBox(height: 25),

            // --- 2. السؤال الأول: الاختيارات (A) ---
            _sectionTitle("A. Choose the correct answer:"),
            _buildQuizItem("q1", "1. Tom is", ["11", "12"], "11"),
            _buildQuizItem("q2", "2. Bill is Tom's", ["brother", "friend"], "friend"),
            _buildQuizItem("q3", "3. Bill is", ["11", "12"], "11"),
            _buildQuizItem("q4", "4. Anne is Tom's", ["mother", "sister"], "sister"),
            _buildQuizItem("q5", "5. Anne is", ["10", "9"], "10"),

            const SizedBox(height: 25),

            // --- 3. السؤال الثاني: التوصيل (B - Matching) ---
            _sectionTitle("B. Match the words:"),
            _buildMatchingSection(),

            const SizedBox(height: 25),

            // --- 4. السؤال الثالث: الأسئلة والأجوبة المنفية (C - Ask and Answer) ---
            _sectionTitle("C. Ask and Answer (Negative forms)"),
            _buildNegativePracticeBox(),

            const SizedBox(height: 25),

            // --- 5. السؤال الرابع: الاختصارات (D - Short Forms) ---
            _sectionTitle("D. Write the short forms:"),
            _buildShortFormsExercise(),

            const SizedBox(height: 40),

            // زر إعادة الضبط الشامل
            Center(
              child: TextButton.icon(
                onPressed: () => setState(() {
                  _userAnswers.clear();
                  _userMatches.clear();
                  _selectedKey = null;
                }),
                icon: const Icon(Icons.refresh),
                label: const Text("Reset All Exercises"),
                style: TextButton.styleFrom(foregroundColor: Colors.redAccent),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- دوال بناء المحتوى ---

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12, left: 5),
      child: Text(title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: Colors.blueGrey)),
    );
  }

  Widget _buildStoryBox() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
      ),
      child: Column(
        children: [
          const Icon(Icons.headphones, size: 40, color: Colors.orangeAccent),
          const Text("The Story", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          ElevatedButton.icon(
            onPressed: () => _speak(_story),
            icon: const Icon(Icons.play_arrow),
            label: const Text("Listen"),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.orangeAccent,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 30),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuizItem(String id, String question, List<String> options, String correctAnswer) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: BorderSide(color: Colors.grey.shade200)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(question, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            Row(
              children: options.map((option) {
                bool isSelected = _userAnswers[id] == option;
                bool isCorrect = option == correctAnswer;
                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: InkWell(
                      onTap: () {
                        setState(() => _userAnswers[id] = option);
                        _speak(isCorrect ? "Correct" : "Try again");
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        decoration: BoxDecoration(
                          color: isSelected ? (isCorrect ? Colors.green.shade50 : Colors.red.shade50) : Colors.white,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: isSelected ? (isCorrect ? Colors.green : Colors.red) : Colors.grey.shade300),
                        ),
                        child: Center(child: Text(option, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold))),
                      ),
                    ),
                  ),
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
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Column(
            children: _matchingPairs.keys.map((key) {
              bool isMatched = _userMatches.containsKey(key);
              return GestureDetector(
                onTap: () => setState(() => _selectedKey = key),
                child: Container(
                  margin: const EdgeInsets.symmetric(vertical: 5),
                  padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                  decoration: BoxDecoration(
                    color: _selectedKey == key ? Colors.blue.shade100 : Colors.blue.shade50,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: isMatched ? Colors.green : (_selectedKey == key ? Colors.blue : Colors.transparent)),
                  ),
                  child: Text(key, style: const TextStyle(fontWeight: FontWeight.bold)),
                ),
              );
            }).toList(),
          ),
          const Icon(Icons.link, color: Colors.grey),
          Column(
            children: _matchingPairs.values.toList().map((val) {
              bool isMatched = _userMatches.containsValue(val);
              return GestureDetector(
                onTap: () {
                  if (_selectedKey != null && _matchingPairs[_selectedKey] == val) {
                    setState(() {
                      _userMatches[_selectedKey!] = val;
                      _selectedKey = null;
                    });
                    _speak("Great! $val");
                  } else if (_selectedKey != null) {
                    _speak("Wrong");
                  }
                },
                child: Container(
                  margin: const EdgeInsets.symmetric(vertical: 5),
                  padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                  decoration: BoxDecoration(
                    color: isMatched ? Colors.green.shade50 : Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: isMatched ? Colors.green : Colors.grey.shade300),
                  ),
                  child: Text(val, style: const TextStyle(fontWeight: FontWeight.bold)),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildNegativePracticeBox() {
    final List<Map<String, String>> qAs = [
      {"q": "Are you Tom?", "a": "No, I'm not."},
      {"q": "Is Anne your sister?", "a": "No, she isn't."},
      {"q": "Is Tom 10?", "a": "No, he isn't."},
      {"q": "Are Tom and Bill brothers?", "a": "No, they aren't."},
    ];

    return Container(
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
      child: Column(
        children: qAs.map((item) => Column(
          children: [
            ListTile(
              title: Text(item['q']!, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
              subtitle: Text(item['a']!, style: const TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold)),
              trailing: IconButton(
                icon: const Icon(Icons.volume_up, size: 20, color: Colors.blueAccent),
                onPressed: () => _speak("${item['q']} ${item['a']}"),
              ),
            ),
            if (item != qAs.last) const Divider(height: 1),
          ],
        )).toList(),
      ),
    );
  }

  Widget _buildShortFormsExercise() {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
      child: Column(
        children: [
          _shortFormRow("isn't  =", "is not"),
          const Divider(),
          _shortFormRow("aren't =", "are not"),
        ],
      ),
    );
  }

  Widget _shortFormRow(String short, String full) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(short, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blue)),
        ElevatedButton(
          onPressed: () => _speak("$short is short for $full"),
          style: ElevatedButton.styleFrom(backgroundColor: Colors.blue.shade50, elevation: 0),
          child: Text(full, style: const TextStyle(color: Colors.black87)),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _flutterTts.stop();
    super.dispose();
  }
}