import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:shared_preferences/shared_preferences.dart';

class WhereQuiz3 extends StatefulWidget {
  const WhereQuiz3({super.key});

  @override
  State<WhereQuiz3> createState() => _WhereQuiz3State();
}

class _WhereQuiz3State extends State<WhereQuiz3> {
  late FlutterTts _flutterTts;
  int _currentIndex = 0;
  int _score = 0;
  int _wrongAnswers = 0;
  bool _isAnswered = false;
  int? _selectedAnswerIndex;
  List<String> _historyScores = [];

  final List<Map<String, dynamic>> _questions = [
    {"q": "Where is Salwa? She is in the...", "options": ["Bedroom", "Garden", "Garage"], "correct": 0},
    {"q": "Ahmed is cleaning his...", "options": ["Car", "Shoes", "Teeth"], "correct": 1},
    {"q": "Aisha is drinking a...", "options": ["Tea", "Water", "Pepsi"], "correct": 2},
    {"q": "Where do we cook food?", "options": ["Bathroom", "Kitchen", "Hall"], "correct": 1},
    {"q": "Where is the car parked?", "options": ["Garden", "Garage", "Roof"], "correct": 1},
    {"q": "Sameera is watching...", "options": ["TV", "A book", "The window"], "correct": 0},
    {"q": "Ali is in the bedroom, he is...", "options": ["Sleeping", "Reading a book", "Eating"], "correct": 1},
    {"q": "We use the stairs to go to the...", "options": ["Second floor", "Garden", "Basement"], "correct": 0},
    {"q": "Where is the sofa located?", "options": ["Kitchen", "Bathroom", "Living room"], "correct": 2},
    {"q": "You wash your hands in the...", "options": ["Bedroom", "Bathroom", "Roof"], "correct": 1},
    {"q": "The 'Fridge' is in the...", "options": ["Kitchen", "Hall", "Garage"], "correct": 0},
    {"q": "What is 'Mirror' in Arabic?", "options": ["باب", "مرآة", "كرسي"], "correct": 1},
    {"q": "Where can we find flowers and trees?", "options": ["Living room", "Garden", "Stairs"], "correct": 1},
    {"q": "You sleep on the...", "options": ["Table", "Sofa", "Bed"], "correct": 2},
    {"q": "The 'Wardrobe' is for...", "options": ["Clothes", "Food", "Cars"], "correct": 0},
    {"q": "What is 'Roof' in Arabic?", "options": ["جدار", "سطح", "أرضية"], "correct": 1},
    {"q": "We sit on the...", "options": ["Wall", "Chair", "Window"], "correct": 1},
    {"q": "The 'Sink' is found in...", "options": ["Bedroom", "Kitchen", "Parking"], "correct": 1},
    {"q": "Where is the 'Gate'?", "options": ["Inside the room", "Outside the house", "On the roof"], "correct": 1},
    {"q": "You find the 'Pillow' on the...", "options": ["Floor", "Bed", "Fridge"], "correct": 1},
  ];

  @override
  void initState() {
    super.initState();
    _initTts();
    _loadScoreHistory();
  }

  void _initTts() {
    _flutterTts = FlutterTts();
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.4);
  }

  // ✅ تحميل السجل المحفوظ عند فتح الصفحة
  Future<void> _loadScoreHistory() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _historyScores = prefs.getStringList('unit7_quiz_history') ?? [];
    });
  }

  // ✅ دالة حفظ النتيجة الحالية بشكل منفصل
  Future<void> _saveScore(int finalScore) async {
    final prefs = await SharedPreferences.getInstance();
    String date = "${DateTime.now().day}/${DateTime.now().month} ${DateTime.now().hour}:${DateTime.now().minute}";
    String record = "Score: $finalScore/${_questions.length} | Date: $date";
    
    _historyScores.insert(0, record); // إضافة الأحدث في البداية
    await prefs.setStringList('unit7_quiz_history', _historyScores);
  }

  void _checkAnswer(int index) {
    if (_isAnswered) return;
    setState(() {
      _isAnswered = true;
      _selectedAnswerIndex = index;
      if (index == _questions[_currentIndex]['correct']) {
        _score++;
      } else {
        _wrongAnswers++;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    var q = _questions[_currentIndex];
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: const Text("Unit 7 Test"),
        backgroundColor: const Color(0xFFE91E63),
        elevation: 0,
        actions: [
          // ✅ زر عرض سجل الدرجات المحفوظة
          IconButton(
            icon: const Icon(Icons.history_rounded), 
            onPressed: _showHistorySheet,
            tooltip: "My Scores",
          ),
        ],
      ),
      body: Column(
        children: [
          LinearProgressIndicator(
            value: (_currentIndex + 1) / _questions.length,
            backgroundColor: Colors.pink.shade50,
            color: const Color(0xFFE91E63),
            minHeight: 6,
          ),
          
          _buildInfoPanel(),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  // ✅ النطق عند النقر على السؤال
                  GestureDetector(
                    onTap: () => _flutterTts.speak(q['q']),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(25),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(25),
                        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 15)],
                      ),
                      child: Stack(
                        alignment: Alignment.topRight,
                        children: [
                          const Icon(Icons.volume_up, color: Colors.grey, size: 18),
                          Center(
                            child: Text(
                              q['q'], 
                              textAlign: TextAlign.center, 
                              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
                  ...List.generate(q['options'].length, (index) => _buildOption(index, q)),
                ],
              ),
            ),
          ),
          _buildBottomAction(),
        ],
      ),
    );
  }

  Widget _buildInfoPanel() {
    return Container(
      margin: const EdgeInsets.all(15),
      padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 5)],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Progress", style: TextStyle(color: Colors.grey, fontSize: 12)),
              Text("${_currentIndex + 1} / ${_questions.length}", 
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFFE91E63))),
            ],
          ),
          _statItem("Correct", "$_score", Colors.green),
          _statItem("Wrong", "$_wrongAnswers", Colors.red),
        ],
      ),
    );
  }

  Widget _statItem(String label, String value, Color color) {
    return Column(
      children: [
        Text(label, style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.w600)),
        Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildBottomAction() {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
      child: _isAnswered 
        ? ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFE91E63),
              minimumSize: const Size(double.infinity, 60),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              elevation: 5,
            ),
            onPressed: () {
              if (_currentIndex < _questions.length - 1) {
                setState(() { _currentIndex++; _isAnswered = false; _selectedAnswerIndex = null; });
              } else {
                _saveScore(_score); // ✅ حفظ النتيجة عند الانتهاء
                _showResultDialog();
              }
            },
            child: Text(_currentIndex == _questions.length - 1 ? "Finish Test" : "Next Question", 
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
          )
        : const SizedBox(height: 80, child: Center(child: Text("Select an answer to continue", style: TextStyle(color: Colors.grey)))),
    );
  }

  Widget _buildOption(int index, Map q) {
    bool isCorrect = index == q['correct'];
    bool isSelected = _selectedAnswerIndex == index;
    
    Color borderColor = Colors.grey.shade300;
    Color bgColor = Colors.white;
    
    if (_isAnswered) {
      if (isCorrect) { borderColor = Colors.green; bgColor = Colors.green.shade50; }
      else if (isSelected) { borderColor = Colors.red; bgColor = Colors.red.shade50; }
    }

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.only(bottom: 15),
      child: InkWell(
        onTap: () {
          _checkAnswer(index);
          _flutterTts.speak(q['options'][index]); // ✅ نطق الخيار عند النقر
        },
        borderRadius: BorderRadius.circular(15),
        child: Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: borderColor, width: 2.5),
          ),
          child: Row(
            children: [
              CircleAvatar(
                radius: 14,
                backgroundColor: isSelected ? borderColor : Colors.grey.shade200,
                child: Text("${index + 1}", style: TextStyle(color: isSelected ? Colors.white : Colors.black, fontSize: 12)),
              ),
              const SizedBox(width: 15),
              Expanded(child: Text(q['options'][index], style: const TextStyle(fontSize: 18))),
              if (_isAnswered && isCorrect) const Icon(Icons.check_circle, color: Colors.green),
              if (_isAnswered && isSelected && !isCorrect) const Icon(Icons.cancel, color: Colors.red),
            ],
          ),
        ),
      ),
    );
  }

  void _showResultDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
        title: const Text("Amazing Job!", textAlign: TextAlign.center),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.stars_rounded, size: 80, color: Colors.amber),
            const SizedBox(height: 15),
            const Text("Your final score is:"),
            Text("$_score / ${_questions.length}", style: const TextStyle(fontSize: 35, fontWeight: FontWeight.bold, color: Color(0xFFE91E63))),
            const SizedBox(height: 10),
            const Text("Saved to your history!", style: TextStyle(color: Colors.green, fontSize: 12)),
          ],
        ),
        actions: [
          ElevatedButton(
            onPressed: () { 
              Navigator.pop(context); 
              setState(() { _currentIndex = 0; _score = 0; _wrongAnswers = 0; _isAnswered = false; }); 
            },
            child: const Text("Try Again"),
          ),
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Back to Menu")),
        ],
      ),
    );
  }

  // ✅ واجهة عرض سجل الدرجات
  void _showHistorySheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(30))),
        padding: const EdgeInsets.all(25),
        child: Column(
          children: [
            Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.grey.shade300, borderRadius: BorderRadius.circular(10))),
            const SizedBox(height: 20),
            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.military_tech, color: Colors.amber),
                SizedBox(width: 10),
                Text("My Learning Journey", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 20),
            Expanded(
              child: _historyScores.isEmpty 
                ? const Center(child: Text("Start a quiz to see your scores here!"))
                : ListView.builder(
                    itemCount: _historyScores.length,
                    itemBuilder: (context, index) => Card(
                      margin: const EdgeInsets.only(bottom: 10),
                      color: Colors.grey.shade50,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: Colors.pink.shade50,
                          child: const Icon(Icons.emoji_events_outlined, color: Colors.pink, size: 20),
                        ),
                        title: Text(_historyScores[index], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                        subtitle: const Text("Unit 7: Where is it?"),
                      ),
                    ),
                  ),
            ),
          ],
        ),
      ),
    );
  }
  
  @override
  void dispose() {
    // ✅ يتوقف النطق فوراً عند إغلاق الصفحة أو التنقل
    _flutterTts.stop();
    super.dispose();
  }
}