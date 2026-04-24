import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:shared_preferences/shared_preferences.dart'; // تأكد من إضافة المكتبة في pubspec.yaml

class PossessionQuizScreen extends StatefulWidget {
  const PossessionQuizScreen({super.key});

  @override
  State<PossessionQuizScreen> createState() => _PossessionQuizScreenState();
}

class _PossessionQuizScreenState extends State<PossessionQuizScreen> {
  final FlutterTts _tts = FlutterTts();
  
  int score = 0;
  int correctAnswersCount = 0;
  int wrongAnswersCount = 0;
  List<String> _history = []; // قائمة لتخزين السجل محلياً

  // مخازن الحالة
  Set<int> answeredYesNo = {};
  Map<int, String?> selectedMCQ = {}; 
  String? selectedLeft;
  Map<String, String> userMatches = {};

  final List<Color> matchingColors = [
    Colors.blue[200]!, Colors.green[200]!, Colors.orange[200]!, Colors.purple[200]!, Colors.teal[200]!,
  ];

  // الأسئلة
  final List<Map<String, dynamic>> yesNoQuestions = [
    {"id": 0, "q": "I has got a ball.", "a": false},
    {"id": 1, "q": "She has got a doll.", "a": true},
    {"id": 2, "q": "They have got a car.", "a": true},
    {"id": 3, "q": "He have got a radio.", "a": false},
    {"id": 4, "q": "It has got a tail.", "a": true},
  ];

  final List<Map<String, dynamic>> mcqQuestions = [
    {"q": "We _______ got books.", "o": ["has", "have"], "a": "have"},
    {"q": "The boy _______ got a bike.", "o": ["has", "have"], "a": "has"},
    {"q": "Have you got a pen? Yes, I _______.", "o": ["have", "has"], "a": "have"},
    {"q": "_______ she got a cake?", "o": ["Have", "Has"], "a": "Has"},
    {"q": "They _______ got a boat.", "o": ["haven't", "hasn't"], "a": "haven't"},
  ];

  final List<String> leftSideItems = ["He", "I", "Have they", "She hasn't", "Yes, it"];
  List<String> rightSideOptions = ["has got", "have got", "got a car?", "got a radio", "has"];
  final Map<String, String> correctMap = {
    "He": "has got", "I": "have got", "Have they": "got a car?", "She hasn't": "got a radio", "Yes, it": "has",
  };

  @override
  void initState() {
    super.initState();
    _initTts();
    rightSideOptions.shuffle();
    _loadHistory(); // تحميل السجل عند فتح الصفحة
  }

  // --- دالات حفظ واسترجاع الدرجات محلياً ---
  Future<void> _loadHistory() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      // مفتاح فريد لهذا الاختبار ليكون مستقلاً
      _history = prefs.getStringList('possession_quiz_history') ?? [];
    });
  }

  Future<void> _saveScoreToHistory() async {
    final prefs = await SharedPreferences.getInstance();
    String timestamp = "${DateTime.now().day}/${DateTime.now().month} ${DateTime.now().hour}:${DateTime.now().minute}";
    String record = "Score: $score | $timestamp";
    
    _history.insert(0, record); 
    if (_history.length > 10) _history = _history.sublist(0, 10);
    
    await prefs.setStringList('possession_quiz_history', _history);
    setState(() {});
  }

  Future<void> _clearHistory() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('possession_quiz_history');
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text("Unit 2: Possession Quiz 🎮"),
        backgroundColor: Colors.redAccent,
        centerTitle: true,
        actions: [
          // زر القائمة المنسدلة للسجل (History)
          PopupMenuButton<String>(
            icon: const Icon(Icons.history_rounded, color: Colors.white),
            onSelected: (val) {
              if (val == 'clear') _clearHistory();
            },
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            itemBuilder: (context) {
              if (_history.isEmpty) {
                return [const PopupMenuItem(enabled: false, child: Text("No records yet"))];
              }
              return [
                const PopupMenuItem(
                  enabled: false,
                  child: Text("Previous Scores 🏆", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.redAccent)),
                ),
                const PopupMenuDivider(),
                ..._history.map((s) => PopupMenuItem(enabled: false, child: Text(s, style: const TextStyle(fontSize: 13)))),
                const PopupMenuDivider(),
                const PopupMenuItem(value: 'clear', child: Text("Clear History", style: TextStyle(color: Colors.grey, fontSize: 12))),
              ];
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            _buildLiveScoreBoard(),
            _sectionTitle("1. Listen & Choose (Yes or No?)"),
            ...yesNoQuestions.map((q) => _buildYesNoCard(q)),
            _sectionTitle("2. Multiple Choice"),
            for (int i = 0; i < mcqQuestions.length; i++) _buildMCQCard(mcqQuestions[i], i),
            _sectionTitle("3. Interactive Matching (Listen & Match)"),
            _buildMatchingGrid(),
            const SizedBox(height: 30),
            _buildFinishButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildLiveScoreBoard() {
    return Container(
      padding: const EdgeInsets.all(15),
      margin: const EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15), boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 5)]),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _scoreItem("Correct ✅", "$correctAnswersCount", Colors.green),
          _scoreItem("Wrong ❌", "$wrongAnswersCount", Colors.red),
          _scoreItem("Score 🏆", "$score", Colors.blue),
        ],
      ),
    );
  }

  Widget _scoreItem(String label, String value, Color color) {
    return Column(children: [
      Text(label, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 12)),
      Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
    ]);
  }

  Widget _buildYesNoCard(Map<String, dynamic> q) {
    bool isAnswered = answeredYesNo.contains(q['id']);
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        dense: true,
        leading: IconButton(icon: const Icon(Icons.volume_up, color: Colors.redAccent, size: 20), onPressed: () => _speak(q['q'])),
        title: Text(q['q'], style: const TextStyle(fontSize: 14)),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _smallChoiceCircle(Icons.check, Colors.green, isAnswered, () => _handleYesNo(q['id'], true, q['a'])),
            const SizedBox(width: 8),
            _smallChoiceCircle(Icons.close, Colors.red, isAnswered, () => _handleYesNo(q['id'], false, q['a'])),
          ],
        ),
      ),
    );
  }

  Widget _smallChoiceCircle(IconData icon, Color color, bool isAnswered, VoidCallback onTap) {
    return InkWell(
      onTap: isAnswered ? null : onTap,
      child: Container(
        padding: const EdgeInsets.all(5),
        decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: isAnswered ? Colors.grey : color, width: 1.5)),
        child: Icon(icon, color: isAnswered ? Colors.grey : color, size: 14),
      ),
    );
  }

  void _handleYesNo(int id, bool userChoice, bool correct) {
    setState(() {
      answeredYesNo.add(id);
      if (userChoice == correct) { score += 10; correctAnswersCount++; _speak("Correct"); }
      else { wrongAnswersCount++; _speak("Wrong"); }
    });
  }

  Widget _buildMCQCard(Map<String, dynamic> q, int index) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            Row(children: [
              IconButton(icon: const Icon(Icons.volume_up, size: 18), onPressed: () => _speak(q['q'].replaceAll("_______", "blank"))),
              Expanded(child: Text(q['q'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14))),
            ]),
            Row(children: (q['o'] as List<String>).map((opt) {
              bool isThisOptSelected = selectedMCQ[index] == opt;
              Color btnColor = Colors.blue[50]!; 
              Color txtColor = Colors.blue;

              if (selectedMCQ.containsKey(index)) {
                if (opt == q['a']) {
                  btnColor = Colors.green; 
                  txtColor = Colors.white;
                } else if (isThisOptSelected && opt != q['a']) {
                  btnColor = Colors.red; 
                  txtColor = Colors.white;
                }
              }

              return Expanded(child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: btnColor, 
                    foregroundColor: txtColor, 
                    elevation: 0,
                    disabledBackgroundColor: btnColor, 
                    disabledForegroundColor: txtColor,
                  ),
                  onPressed: selectedMCQ.containsKey(index) ? null : () {
                    setState(() {
                      selectedMCQ[index] = opt;
                      _speak(opt);
                      if (opt == q['a']) { score += 10; correctAnswersCount++; } 
                      else { wrongAnswersCount++; }
                    });
                  },
                  child: Text(opt, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                ),
              ));
            }).toList())
          ],
        ),
      ),
    );
  }

  Widget _buildMatchingGrid() {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15)),
      child: Row(children: [
        Expanded(child: Column(children: leftSideItems.map((item) {
          bool isMatched = userMatches.containsKey(item);
          return GestureDetector(
            onTap: isMatched ? null : () { setState(() => selectedLeft = item); _speak(item); },
            child: Container(
              width: double.infinity, margin: const EdgeInsets.all(3), padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: isMatched ? matchingColors[leftSideItems.indexOf(item)] : (selectedLeft == item ? Colors.yellow[100] : Colors.grey[100]), borderRadius: BorderRadius.circular(8)),
              child: Center(child: Text(item, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold))),
            ),
          );
        }).toList())),
        const SizedBox(width: 8),
        Expanded(child: Column(children: rightSideOptions.map((option) {
          String? matchedKey; userMatches.forEach((key, value) { if (value == option) matchedKey = key; });
          return GestureDetector(
            onTap: () {
              _speak(option);
              if (selectedLeft != null && !userMatches.containsKey(selectedLeft)) {
                if (correctMap[selectedLeft] == option) {
                  setState(() { userMatches[selectedLeft!] = option; score += 15; correctAnswersCount++; selectedLeft = null; });
                  _speak("Perfect Match");
                } else { setState(() { wrongAnswersCount++; }); _speak("No"); }
              }
            },
            child: Container(
              width: double.infinity, margin: const EdgeInsets.all(3), padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: matchedKey != null ? matchingColors[leftSideItems.indexOf(matchedKey!)] : Colors.grey[100], borderRadius: BorderRadius.circular(8)),
              child: Center(child: Text(option, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold))),
            ),
          );
        }).toList())),
      ]),
    );
  }

  Widget _sectionTitle(String title) => Padding(padding: const EdgeInsets.symmetric(vertical: 10), child: Align(alignment: Alignment.centerLeft, child: Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.blueGrey))));

  Widget _buildFinishButton() {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent, minimumSize: const Size(double.infinity, 50), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))),
      onPressed: () {
        _saveScoreToHistory(); // حفظ النتيجة عند الضغط على التسليم
        _showFinalDialog();
      },
      child: const Text("SUBMIT RESULTS", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
    );
  }

  void _showFinalDialog() {
    bool isPerfect = (wrongAnswersCount == 0 && correctAnswersCount >= 15);
    _speak(isPerfect ? "Amazing! You are a superstar" : "Well done!");

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Center(child: Text(isPerfect ? "🏆 SUPERSTAR! 🏆" : "Quiz Results", style: TextStyle(color: isPerfect ? Colors.orange : Colors.black, fontWeight: FontWeight.bold))),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (isPerfect) const Icon(Icons.workspace_premium, color: Colors.orange, size: 80),
            const SizedBox(height: 10),
            _resultRow("Correct ✅", "$correctAnswersCount", Colors.green),
            _resultRow("Wrong ❌", "$wrongAnswersCount", Colors.red),
            const Divider(),
            _resultRow("Score 🏆", "$score", Colors.blue),
            const SizedBox(height: 15),
            Text(isPerfect ? "Perfect! You got everything right! 🌟" : "Keep practicing to get the trophy! 💪", textAlign: TextAlign.center),
          ],
        ),
        actions: [Center(child: TextButton(onPressed: () => Navigator.pop(context), child: const Text("Awesome!")))],
      ),
    );
  }

  Widget _resultRow(String label, String value, Color color) {
    return Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(label), Text(value, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 18))]);
  }
}