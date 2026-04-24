import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:shared_preferences/shared_preferences.dart'; // ✅ إضافة مكتبة التخزين

class Quiz1Letters extends StatefulWidget {
  const Quiz1Letters({super.key});

  @override
  State<Quiz1Letters> createState() => _Quiz1LettersState();
}

class _Quiz1LettersState extends State<Quiz1Letters> {
  final FlutterTts _tts = FlutterTts();
  int _currentQuestionIndex = 0;
  int _correctCount = 0;
  int _wrongCount = 0;
  bool _answered = false;
  String? _selectedOption;
  final TextEditingController _spellingController = TextEditingController();
  final List<String> _reorderUserList = [];
  bool _isFinished = false;
  List<String> _history = []; // ✅ قائمة سجل الدرجات

  @override
  void initState() {
    super.initState();
    _initTts();
    _loadHistory(); // ✅ تحميل السجل عند فتح الصفحة
  }

  // ✅ وظائف التخزين المحلي
  Future<void> _loadHistory() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      // نستخدم مفتاح خاص بـ Quiz1Letters ليكون مستقلاً عن الاختبارات الأخرى
      _history = prefs.getStringList('quiz1_letters_history') ?? [];
    });
  }

  Future<void> _saveCurrentScore() async {
    final prefs = await SharedPreferences.getInstance();
    String timestamp = "${DateTime.now().day}/${DateTime.now().month} ${DateTime.now().hour}:${DateTime.now().minute}";
    _history.insert(0, "Score: $_correctCount/${_quizData.length} | $timestamp");
    if (_history.length > 10) _history = _history.sublist(0, 10); // حفظ آخر 10 نتائج فقط
    await prefs.setStringList('quiz1_letters_history', _history);
    setState(() {});
  }

  Future<void> _clearHistory() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('quiz1_letters_history');
    setState(() => _history = []);
  }

  void _initTts() async {
    await _tts.setLanguage("en-US");
    await _tts.setSpeechRate(0.4);
  }

  void _speak(String text) async {
    await _tts.stop();
    await _tts.speak(text);
  }

  final List<Map<String, dynamic>> _quizData = [
    {"type": "choice", "q": "The boy ...... got a blue boat.", "options": ["has", "have", "is"], "correct": "has"},
    {"type": "choice", "q": "The girls ...... got a cake.", "options": ["has", "have", "are"], "correct": "have"},
    {"type": "choice", "q": "I ...... got a green pencil.", "options": ["am", "has", "have"], "correct": "have"},
    {"type": "choice", "q": "A table ...... got four legs.", "options": ["has", "is", "have"], "correct": "has"},
    {"type": "choice", "q": "Which word has the 'oa' sound?", "options": ["Cake", "Boat", "Ball"], "correct": "Boat"},
    {"type": "choice", "q": "Which word has the 'ee' sound?", "options": ["Green", "Red", "Black"], "correct": "Green"},
    {"type": "choice", "q": "Which word has the 'all' sound?", "options": ["Man", "Van", "Ball"], "correct": "Ball"},
    {"type": "listen", "word": "Blackboard", "options": ["Book", "Blackboard", "Bag"], "correct": "Blackboard"},
    {"type": "listen", "word": "Brother", "options": ["Father", "Mother", "Brother"], "correct": "Brother"},
    {"type": "listen", "word": "Yellow", "options": ["Blue", "Yellow", "Brown"], "correct": "Yellow"},
    {"type": "listen", "word": "Plane", "options": ["Plane", "Van", "Boat"], "correct": "Plane"},
    {"type": "listen", "word": "Window", "options": ["Wall", "Window", "Door"], "correct": "Window"},
    {"type": "spelling", "q": "Write 'قارب' in English:", "correct": "boat", "hint": "B o a t"},
    {"type": "spelling", "q": "Write 'كعكة' in English:", "correct": "cake", "hint": "C a k e"},
    {"type": "spelling", "q": "Write 'شاحنة' in English:", "correct": "van", "hint": "V a n"},
    {"type": "spelling", "q": "Write 'أخضر' in English:", "correct": "green", "hint": "G r e e n"},
    {"type": "reorder", "correct": "He has got a pen.", "correctList": ["He", "has", "got", "a", "pen."], "shuffled": ["a", "has", "pen.", "He", "got"]},
    {"type": "reorder", "correct": "It is a red van.", "correctList": ["It", "is", "a", "red", "van."], "shuffled": ["van.", "is", "red", "a", "It"]},
    {"type": "reorder", "correct": "The ball is blue.", "correctList": ["The", "ball", "is", "blue."], "shuffled": ["blue.", "is", "ball", "The"]},
    {"type": "reorder", "correct": "I have got a cake.", "correctList": ["I", "have", "got", "a", "cake."], "shuffled": ["got", "cake.", "I", "a", "have"]},
  ];

  void _checkAnswer(String answer) {
    if (_answered) return;
    setState(() {
      _answered = true;
      _selectedOption = answer.toLowerCase().trim();
      String correct = _quizData[_currentQuestionIndex]['correct'].toString().toLowerCase().trim();
      
      if (_selectedOption == correct) {
        _correctCount++;
        _speak("Correct answer");
      } else {
        _wrongCount++;
        _speak("Wrong answer");
      }
    });
  }

  void _checkReorder() {
    String userSentence = _reorderUserList.join(" ").replaceAll(".", "").replaceAll("?", "").trim().toLowerCase();
    String correctSentence = _quizData[_currentQuestionIndex]['correct'].toString().replaceAll(".", "").replaceAll("?", "").trim().toLowerCase();
    
    setState(() {
      _answered = true;
      if (userSentence == correctSentence) {
        _correctCount++;
        _speak("Perfect");
      } else {
        _wrongCount++;
        _speak("Look at the correction");
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isFinished) return _buildResultScreen();

    return Scaffold(
      backgroundColor: const Color(0xFFF0F4F8),
      appBar: AppBar(
        title: const Text("Unit 3 Quiz", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        actions: [
          // ✅ زر القائمة المنسدلة لعرض السجل
          PopupMenuButton<String>(
            icon: const Icon(Icons.history_toggle_off),
            onSelected: (val) {
              if (val == 'clear') _clearHistory();
            },
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            itemBuilder: (context) {
              if (_history.isEmpty) {
                return [const PopupMenuItem(enabled: false, child: Text("No scores yet 📭"))];
              }
              return [
                const PopupMenuItem(enabled: false, child: Text("My History 🏆", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.deepPurple))),
                const PopupMenuDivider(),
                ..._history.map((h) => PopupMenuItem(enabled: false, child: Text(h, style: const TextStyle(fontSize: 13)))),
                const PopupMenuDivider(),
                const PopupMenuItem(value: 'clear', child: Text("Clear History 🗑️", style: TextStyle(color: Colors.red, fontSize: 12))),
              ];
            },
          ),
        ],
      ),
      body: Column(
        children: [
          _buildTopStats(),
          _buildProgressBar(),
          Expanded(child: _buildMainContent()),
          if (_answered) _buildNextButton(),
        ],
      ),
    );
  }

  Widget _buildTopStats() {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 5)],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _statTile("✅", _correctCount, Colors.green),
          _statTile("❓", "${_currentQuestionIndex + 1}/${_quizData.length}", Colors.blue),
          _statTile("❌", _wrongCount, Colors.red),
        ],
      ),
    );
  }

  Widget _statTile(String icon, dynamic value, Color color) {
    return Row(
      children: [
        Text(icon, style: const TextStyle(fontSize: 18)),
        const SizedBox(width: 5),
        Text("$value", style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 18)),
      ],
    );
  }

  Widget _buildProgressBar() {
    return LinearProgressIndicator(
      value: (_currentQuestionIndex + 1) / _quizData.length,
      backgroundColor: Colors.grey.shade200,
      color: Colors.orange,
      minHeight: 5,
    );
  }

  Widget _buildMainContent() {
    var q = _quizData[_currentQuestionIndex];
    return SingleChildScrollView(
      padding: const EdgeInsets.all(25),
      child: Column(
        children: [
          _buildQuestionHeader(q),
          const SizedBox(height: 30),
          _buildInteractionSection(q),
        ],
      ),
    );
  }

  Widget _buildQuestionHeader(Map<String, dynamic> q) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.deepPurple.shade100),
      ),
      child: Column(
        children: [
          const Text("اضغط للاستماع", style: TextStyle(color: Colors.grey, fontSize: 12)),
          IconButton(
            icon: const Icon(Icons.volume_up, size: 50, color: Colors.deepPurple),
            onPressed: () => _speak(q['type'] == 'listen' ? q['word'] : (q['q'] ?? "Reorder the sentence")),
          ),
          if (q['type'] != 'listen')
            Text(
              q['q'] ?? "Put in order:",
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
        ],
      ),
    );
  }

  Widget _buildInteractionSection(Map<String, dynamic> q) {
    if (q['type'] == 'choice' || q['type'] == 'listen') {
      return Column(
        children: q['options'].map<Widget>((opt) {
          bool isCorrect = opt.toLowerCase() == q['correct'].toString().toLowerCase();
          bool isSelected = _selectedOption == opt.toLowerCase();
          
          Color btnColor = Colors.white;
          if (_answered) {
            if (isCorrect) {
              btnColor = Colors.green.shade100;
            } else if (isSelected) {
              btnColor = Colors.red.shade100;
            }
          }

          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: SizedBox(
              width: double.infinity,
              height: 60,
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  backgroundColor: btnColor,
                  side: BorderSide(color: isSelected ? Colors.deepPurple : Colors.grey.shade300, width: 2),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                ),
                onPressed: () {
                  _speak(opt);
                  _checkAnswer(opt);
                },
                child: Text(opt, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Colors.black87)),
              ),
            ),
          );
        }).toList(),
      );
    } else if (q['type'] == 'spelling') {
      return Column(
        children: [
          TextField(
            controller: _spellingController,
            enabled: !_answered,
            decoration: InputDecoration(
              hintText: "Write here...",
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
            ),
          ),
          const SizedBox(height: 15),
          if (!_answered)
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.deepPurple, foregroundColor: Colors.white),
              onPressed: () => _checkAnswer(_spellingController.text),
              child: const Text("Verify Answer"),
            )
          else
            _correctionBox(q['correct']),
        ],
      );
    } else {
      List<String> available = q['shuffled'].where((w) => !_reorderUserList.contains(w)).toList();
      return Column(
        children: [
          Wrap(
            spacing: 8,
            children: available.map((word) => ActionChip(
              label: Text(word),
              onPressed: _answered ? null : () {
                _speak(word);
                setState(() => _reorderUserList.add(word));
              },
            )).toList(),
          ),
          const SizedBox(height: 20),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: Colors.deepPurple.shade50, borderRadius: BorderRadius.circular(15)),
            child: Wrap(
              spacing: 8,
              children: _reorderUserList.map((word) => InputChip(
                label: Text(word),
                onDeleted: _answered ? null : () => setState(() => _reorderUserList.remove(word)),
              )).toList(),
            ),
          ),
          if (!_answered && _reorderUserList.length == q['correctList'].length)
            Padding(
              padding: const EdgeInsets.all(15),
              child: ElevatedButton(onPressed: _checkReorder, child: const Text("Check Order")),
            ),
          if (_answered) _correctionBox(q['correct']),
        ],
      );
    }
  }

  Widget _correctionBox(String correct) {
    return GestureDetector(
      onTap: () => _speak("The answer is $correct"),
      child: Container(
        margin: const EdgeInsets.only(top: 15),
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.green.shade50,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.green),
        ),
        child: Row(
          children: [
            const Icon(Icons.volume_up, color: Colors.green),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                "Correct: $correct",
                style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNextButton() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          minimumSize: const Size(double.infinity, 55),
          backgroundColor: Colors.orange,
        ),
        onPressed: () {
          if (_currentQuestionIndex < _quizData.length - 1) {
            setState(() {
              _currentQuestionIndex++;
              _answered = false;
              _selectedOption = null;
              _reorderUserList.clear();
              _spellingController.clear();
            });
          } else {
            _saveCurrentScore(); // ✅ حفظ النتيجة عند الانتهاء
            setState(() => _isFinished = true);
          }
        },
        child: const Text("Next Question ➔", style: TextStyle(color: Colors.white, fontSize: 18)),
      ),
    );
  }

  Widget _buildResultScreen() {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.emoji_events, size: 100, color: Colors.orange),
            const Text("Quiz Completed!", style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            Text("✅ Correct: $_correctCount", style: const TextStyle(fontSize: 22, color: Colors.green)),
            Text("❌ Wrong: $_wrongCount", style: const TextStyle(fontSize: 22, color: Colors.red)),
            const SizedBox(height: 40),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.deepPurple, foregroundColor: Colors.white),
              onPressed: () => Navigator.pop(context), 
              child: const Text("Back to Home"),
            ),
          ],
        ),
      ),
    );
  }
}