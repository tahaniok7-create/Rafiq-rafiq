import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:shared_preferences/shared_preferences.dart'; // ✅ إضافة مكتبة التخزين

class ShopQuiz7 extends StatefulWidget {
  const ShopQuiz7({super.key});

  @override
  State<ShopQuiz7> createState() => _ShopQuiz7State();
}

class _ShopQuiz7State extends State<ShopQuiz7> {
  final FlutterTts flutterTts = FlutterTts();
  List<String> _scoreHistory = []; // ✅ قائمة لتخزين السجل محلياً

  Future<void> _speak(String text) async {
    await flutterTts.setLanguage("en-US");
    await flutterTts.setPitch(1.0);
    await flutterTts.speak(text);
  }

  int correctAnswers = 0;
  int wrongAnswers = 0;
  final int totalQuestions = 30;

  Map<int, String> convFeedback = {};
  Map<int, String> scrambleFeedback = {};

  final Map<String, String> rhymePairs = {
    "shop": "hop", "jar": "car", "egg": "leg", "do": "you",
    "please": "cheese", "are": "car", "blue": "do", "bread": "red",
    "rice": "nice", "ten": "pen",
  };
  Map<String, bool> solvedRhymes = {};

  final List<Map<String, String>> conversationSteps = [
    {"q": "Can I have 10 ......, please?", "a": "apples"},
    {"q": "Red or ......?", "a": "green"},
    {"q": "I don't ...... red apples.", "a": "like"},
    {"q": "Anything ......?", "a": "else"},
    {"q": "Can I have 6 brown ......, please?", "a": "eggs"},
    {"q": "I want some ...... and some bread.", "a": "rice"},
    {"q": "Do you ...... eggs?", "a": "like"},
    {"q": "A ...... of coffee.", "a": "jar"},
    {"q": "4 bottles of .......", "a": "pepsi"},
    {"q": "5 ......, please.", "a": "bananas"},
  ];

  final List<Map<String, String>> scrambleWords = [
    {"scrambled": "e-p-p-l-a-s", "correct": "apples"},
    {"scrambled": "e-g-g-s", "correct": "eggs"},
    {"scrambled": "b-a-n-a-n-a-s", "correct": "bananas"},
    {"scrambled": "c-o-f-f-e-e", "correct": "coffee"},
    {"scrambled": "b-r-e-a-d", "correct": "bread"},
    {"scrambled": "p-e-p-s-i", "correct": "pepsi"},
    {"scrambled": "m-i-l-k", "correct": "milk"},
    {"scrambled": "r-i-c-e", "correct": "rice"},
    {"scrambled": "c-h-e-e-s-e", "correct": "cheese"},
    {"scrambled": "b-o-t-t-l-e", "correct": "bottle"},
  ];

  @override
  void initState() {
    super.initState();
    _loadScoreHistory(); // ✅ تحميل السجل عند البدء
  }

  // ✅ وظيفة تحميل السجل الخاص بهذا الاختبار فقط
  Future<void> _loadScoreHistory() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _scoreHistory = prefs.getStringList('shop_quiz7_history') ?? [];
    });
  }

  // ✅ وظيفة حفظ الدرجة النهائية
  Future<void> _saveCurrentScore() async {
    final prefs = await SharedPreferences.getInstance();
    final now = DateTime.now();
    String formattedDate = "${now.day}/${now.month} ${now.hour}:${now.minute}";
    String record = "Score: $correctAnswers/$totalQuestions ($formattedDate)";
    
    _scoreHistory.insert(0, record); 
    await prefs.setStringList('shop_quiz7_history', _scoreHistory);
    setState(() {}); // تحديث القائمة فوراً
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F7F9),
      appBar: AppBar(
        title: const Text("Shop Quiz - Learning Mode", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: Colors.teal,
        centerTitle: true,
        elevation: 0,
        actions: [
          // ✅ الزر المطلوب: قائمة منسدلة لعرض السجل
          PopupMenuButton<String>(
            icon: const Icon(Icons.history, color: Colors.white),
            tooltip: "My History",
            onSelected: (value) {},
            itemBuilder: (BuildContext context) {
              if (_scoreHistory.isEmpty) {
                return [const PopupMenuItem(child: Text("No history yet 📝"))];
              }
              return _scoreHistory.map((String record) {
                return PopupMenuItem<String>(
                  value: record,
                  child: Text(record, style: const TextStyle(fontSize: 13)),
                );
              }).toList();
            },
          ),
          // زر حفظ الدرجة يدوياً أو عند الانتهاء
          IconButton(
            icon: const Icon(Icons.save_alt, color: Colors.white),
            onPressed: () {
              _saveCurrentScore();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Score saved to history!"), duration: Duration(seconds: 1)),
              );
            },
          )
        ],
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: [
            _buildScoreBoard(),
            _buildRhymeSection(),
            const Divider(height: 50, thickness: 2, indent: 30, endIndent: 30),
            _buildConversationSection(),
            const Divider(height: 50, thickness: 2, indent: 30, endIndent: 30),
            _buildScrambleSection(),
            const SizedBox(height: 60),
          ],
        ),
      ),
    );
  }

  Widget _buildScoreBoard() {
    return Container(
      margin: const EdgeInsets.all(20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 10)],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _scoreItem("Correct ✅", correctAnswers.toString(), Colors.green),
          _scoreItem("Wrong ❌", wrongAnswers.toString(), Colors.red),
        ],
      ),
    );
  }

  Widget _scoreItem(String label, String value, Color color) {
    return Column(
      children: [
        Text(label, style: const TextStyle(fontSize: 14, color: Colors.grey)),
        Text(value, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: color)),
      ],
    );
  }

  Widget _buildRhymeSection() {
    return Column(
      children: [
        _sectionHeader("1. Rhyming Match 🎵", "Drag and connect words"),
        const SizedBox(height: 15),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          alignment: WrapAlignment.center,
          children: rhymePairs.keys.map((word) {
            return solvedRhymes[word] == true
                ? _wordCapsule(word, Colors.grey.shade300)
                : Draggable<String>(
                    data: word,
                    feedback: Material(color: Colors.transparent, child: _wordCapsule(word, Colors.teal)),
                    child: GestureDetector(
                      onTap: () => _speak(word),
                      child: _wordCapsule(word, Colors.teal),
                    ),
                  );
          }).toList(),
        ),
        const SizedBox(height: 25),
        _buildDropTargets(),
      ],
    );
  }

  Widget _buildDropTargets() {
    final targets = rhymePairs.values.toSet().toList();
    return Wrap(
      spacing: 15,
      runSpacing: 15,
      alignment: WrapAlignment.center,
      children: targets.map((target) {
        return DragTarget<String>(
          onAcceptWithDetails: (details) {
            if (rhymePairs[details.data] == target) {
              setState(() {
                solvedRhymes[details.data] = true;
                correctAnswers++;
              });
              _speak("Correct! $target");
            } else {
              setState(() => wrongAnswers++);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("Wrong! ${details.data} rhymes with ${rhymePairs[details.data]}"), duration: const Duration(seconds: 1)),
              );
            }
          },
          builder: (context, candidateData, rejectedData) => GestureDetector(
            onTap: () => _speak(target),
            child: Container(
              width: 100, height: 50,
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.teal.shade100)),
              child: Center(child: Text(target, style: const TextStyle(fontWeight: FontWeight.bold))),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildConversationSection() {
    return Column(
      children: [
        _sectionHeader("2. Finish the Dialogue 💬", "Type and see the correction"),
        ...List.generate(conversationSteps.length, (index) {
          final step = conversationSteps[index];
          bool isChecked = convFeedback.containsKey(index);
          bool isCorrect = convFeedback[index] == "Correct!";

          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () => _speak(step['q']!.replaceAll("____", step['a']!)),
                        child: Text(step['q']!, style: const TextStyle(fontSize: 16)),
                      ),
                    ),
                    SizedBox(
                      width: 100,
                      child: TextField(
                        enabled: !isChecked,
                        onSubmitted: (val) {
                          setState(() {
                            if (val.trim().toLowerCase() == step['a']) {
                              correctAnswers++;
                              convFeedback[index] = "Correct!";
                              _speak("Correct, it is ${step['a']}");
                            } else {
                              wrongAnswers++;
                              convFeedback[index] = "Wrong! Answer: ${step['a']}";
                              _speak("No, the answer is ${step['a']}");
                            }
                          });
                        },
                        decoration: InputDecoration(
                          hintText: "...",
                          isDense: true,
                          focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: isChecked ? (isCorrect ? Colors.green : Colors.red) : Colors.teal)),
                        ),
                      ),
                    ),
                  ],
                ),
                if (isChecked)
                  Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(convFeedback[index]!, style: TextStyle(color: isCorrect ? Colors.green : Colors.red, fontSize: 12, fontWeight: FontWeight.bold)),
                  ),
              ],
            ),
          );
        }),
      ],
    );
  }

  Widget _buildScrambleSection() {
    return Column(
      children: [
        _sectionHeader("3. Solve Scramble 🧩", "Fix the word order"),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.all(20),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, childAspectRatio: 1.3, crossAxisSpacing: 15, mainAxisSpacing: 15),
          itemCount: scrambleWords.length,
          itemBuilder: (context, index) {
            final item = scrambleWords[index];
            bool isChecked = scrambleFeedback.containsKey(index);
            bool isCorrect = scrambleFeedback[index] == "✓";

            return Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: isChecked ? (isCorrect ? Colors.green : Colors.red) : Colors.transparent),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(item['scrambled']!, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.orange)),
                  TextField(
                    enabled: !isChecked,
                    textAlign: TextAlign.center,
                    onSubmitted: (val) {
                      setState(() {
                        if (val.trim().toLowerCase() == item['correct']) {
                          correctAnswers++;
                          scrambleFeedback[index] = "✓";
                          _speak(item['correct']!);
                        } else {
                          wrongAnswers++;
                          scrambleFeedback[index] = "Answer: ${item['correct']}";
                          _speak("The word is ${item['correct']}");
                        }
                      });
                    },
                    decoration: const InputDecoration(hintText: "?", isDense: true),
                  ),
                  if (isChecked && !isCorrect)
                    FittedBox(child: Text(scrambleFeedback[index]!, style: const TextStyle(color: Colors.red, fontSize: 10, fontWeight: FontWeight.bold))),
                ],
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _sectionHeader(String title, String subtitle) {
    return Column(
      children: [
        const SizedBox(height: 10),
        Text(title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.teal)),
        Text(subtitle, style: const TextStyle(fontSize: 14, color: Colors.grey)),
      ],
    );
  }

  Widget _wordCapsule(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(20)),
      child: Text(text, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
    );
  }
}