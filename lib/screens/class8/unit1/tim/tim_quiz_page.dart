import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TimQuizPage extends StatefulWidget {
  final Color themeColor;
  const TimQuizPage({super.key, required this.themeColor});

  @override
  State<TimQuizPage> createState() => _TimQuizPageState();
}

class _TimQuizPageState extends State<TimQuizPage> {
  int _currentQuestionIndex = 0;
  int _score = 0;
  int _wrongAnswers = 0;
  bool _isAnswered = false;
  int? _selectedOptionIndex;
  List<String> _scoreHistory = [];

  final AudioPlayer _audioPlayer = AudioPlayer();
  final FlutterTts _tts = FlutterTts();

  final List<String> _encouragements = [
    "Excellent!", "Well done!", "Perfect!", "You are a star!", "Amazing!", "Fantastic!"
  ];

  final List<Map<String, dynamic>> _questions = [
    {"question": " ....... a big sofa in the living room.", "options": ["There is", "There are", "Is there", "There aren't"], "correctIndex": 0},
    {"question": "There are ....... books on the shelf.", "options": ["any", "a", "some", "is"], "correctIndex": 2},
    {"question": "....... any chairs in the kitchen?", "options": ["Is there", "Are there", "There are", "There is"], "correctIndex": 1},
    {"question": "There isn't ....... milk in the fridge.", "options": ["some", "any", "many", "a"], "correctIndex": 1},
    {"question": "Is there a mirror? Yes, ........", "options": ["there are", "it is", "there is", "is there"], "correctIndex": 2},
    {"question": "We cook food in the ........", "options": ["Bedroom", "Kitchen", "Bathroom", "Garage"], "correctIndex": 1},
    {"question": "I put my clothes in the ........", "options": ["Wardrobe", "Fridge", "Mirror", "Sink"], "correctIndex": 0},
    {"question": "The English word for (مستشفى) is ........", "options": ["School", "Hospital", "Park", "Cinema"], "correctIndex": 1},
    {"question": "We wash our hands in the .......", "options": ["Sofa", "Armchair", "Sink", "Bed"], "correctIndex": 2},
    {"question": "The car is in the .......", "options": ["Living room", "Garden", "Garage", "Attic"], "correctIndex": 2},
    {"question": "Tim ...... his bed every morning.", "options": ["makes", "does", "plays", "cleans"], "correctIndex": 0},
    {"question": "I ...... my homework after school.", "options": ["make", "do", "watch", "go"], "correctIndex": 1},
    {"question": "Where do you sleep?", "options": ["In the hall", "In the bedroom", "In the garden", "In the street"], "correctIndex": 1},
    {"question": "We watch TV in the ...... room.", "options": ["Living", "Bath", "Bed", "Dining"], "correctIndex": 0},
    {"question": "Is your house big? No, it's .......", "options": ["large", "small", "huge", "wide"], "correctIndex": 1},
    {"question": "There ...... two posters on the wall.", "options": ["is", "am", "are", "be"], "correctIndex": 2},
    {"question": "What's in your bedroom? There is a ........", "options": ["Stove", "Shower", "Bed", "Car"], "correctIndex": 2},
    {"question": "Do you have a garden? Yes, ........", "options": ["I do", "I have", "I am", "there is"], "correctIndex": 0},
    {"question": "The shower is in the ........", "options": ["Kitchen", "Bedroom", "Bathroom", "Balcony"], "correctIndex": 2},
    {"question": "I read books in the ........", "options": ["Library", "Fridge", "Wardrobe", "Cooker"], "correctIndex": 0},
  ];

  @override
  void initState() {
    super.initState();
    _initTts();
    _loadScoreHistory();
  }

  Future<void> _loadScoreHistory() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _scoreHistory = prefs.getStringList('tim_quiz_history') ?? [];
    });
  }

  Future<void> _saveScoreToPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    String date = "${DateTime.now().day}/${DateTime.now().month} ${DateTime.now().hour}:${DateTime.now().minute}";
    String record = "Score: $_score/${_questions.length} ($date)";
    _scoreHistory.insert(0, record);
    if (_scoreHistory.length > 10) _scoreHistory.removeLast();
    await prefs.setStringList('tim_quiz_history', _scoreHistory);
    setState(() {});
  }

  void _initTts() async {
    await _tts.setLanguage("en-US");
    await _tts.setPitch(1.0);
    await _tts.setSpeechRate(0.4);
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    _tts.stop();
    super.dispose();
  }

  void _speak(String text) async {
    await _tts.stop();
    await _tts.speak(text);
  }

  void _playSound(String fileName) async {
    try {
      await _audioPlayer.setAsset('assets/sounds/$fileName');
      _audioPlayer.play();
    } catch (e) {
      debugPrint("Audio Error: $e");
    }
  }

  void _checkAnswer(int index) {
    if (_isAnswered) return;
    setState(() {
      _isAnswered = true;
      _selectedOptionIndex = index;
      if (index == _questions[_currentQuestionIndex]["correctIndex"]) {
        _score++;
        _playSound('correct.mp3');
        _speak((_encouragements..shuffle()).first);
      } else {
        _wrongAnswers++;
        _playSound('wrong.mp3');
        _speak("Not quite!");
      }
    });
  }

  void _nextQuestion() {
    if (_currentQuestionIndex < _questions.length - 1) {
      setState(() {
        _currentQuestionIndex++;
        _isAnswered = false;
        _selectedOptionIndex = null;
      });
    } else {
      _saveScoreToPrefs();
      _showResultDialog();
    }
  }

  @override
  Widget build(BuildContext context) {
    final question = _questions[_currentQuestionIndex];
    double progress = (_currentQuestionIndex + 1) / _questions.length;

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: Stack(
        children: [
          Positioned(
            top: -100,
            right: -100,
            child: CircleAvatar(radius: 150, backgroundColor: widget.themeColor.withOpacity(0.05)),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  _buildTopBar(progress),
                  const SizedBox(height: 20),
                  _buildStatsBoard(),
                  const SizedBox(height: 25),
                  _buildQuestionCard(question),
                  const SizedBox(height: 25),
                  Expanded(child: _buildOptionsList(question)),
                  _buildBottomAction(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTopBar(double progress) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            IconButton(
              icon: const Icon(Icons.close_rounded, color: Colors.black54),
              onPressed: () => Navigator.pop(context),
            ),
            Text(
              "QUIZ CHALLENGE",
              style: TextStyle(color: widget.themeColor, fontWeight: FontWeight.w900, letterSpacing: 1.2),
            ),
            _buildHistoryButton(),
          ],
        ),
        const SizedBox(height: 10),
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 8,
            backgroundColor: widget.themeColor.withOpacity(0.1),
            valueColor: AlwaysStoppedAnimation<Color>(widget.themeColor),
          ),
        ),
      ],
    );
  }

  Widget _buildHistoryButton() {
    return PopupMenuButton<String>(
      icon: Icon(Icons.history_rounded, color: widget.themeColor),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      itemBuilder: (BuildContext context) {
        if (_scoreHistory.isEmpty) {
          return [
            const PopupMenuItem<String>(
              enabled: false,
              child: Text("No history yet"),
            ),
          ];
        }
        return _scoreHistory.map((String record) {
          return PopupMenuItem<String>(
            value: record,
            child: Text(record, style: const TextStyle(fontSize: 13)),
          );
        }).toList();
      },
    );
  }

  Widget _buildStatsBoard() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 15, offset: const Offset(0, 5))],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _statItem(Icons.check_circle_rounded, "$_score", Colors.green),
          Container(width: 1, height: 30, color: Colors.grey.shade200),
          _statItem(Icons.cancel_rounded, "$_wrongAnswers", Colors.red),
          Container(width: 1, height: 30, color: Colors.grey.shade200),
          _statItem(Icons.help_outline_rounded, "${_questions.length}", Colors.blue),
        ],
      ),
    );
  }

  Widget _statItem(IconData icon, String value, Color color) {
    return Row(
      children: [
        Icon(icon, color: color, size: 20),
        const SizedBox(width: 8),
        Text(value, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
      ],
    );
  }

  Widget _buildQuestionCard(Map<String, dynamic> question) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [widget.themeColor, widget.themeColor.withOpacity(0.8)]),
        borderRadius: BorderRadius.circular(30),
        boxShadow: [BoxShadow(color: widget.themeColor.withOpacity(0.3), blurRadius: 15, offset: const Offset(0, 8))],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("QUESTION", style: TextStyle(color: Colors.white70, fontWeight: FontWeight.bold, fontSize: 12)),
              GestureDetector(
                onTap: () => _speak(question["question"]),
                child: const CircleAvatar(radius: 18, backgroundColor: Colors.white24, child: Icon(Icons.volume_up_rounded, color: Colors.white, size: 18)),
              ),
            ],
          ),
          const SizedBox(height: 15),
          Text(
            question["question"],
            style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold, color: Colors.white, height: 1.4),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildOptionsList(Map<String, dynamic> question) {
    return ListView.builder(
      itemCount: 4,
      physics: const BouncingScrollPhysics(),
      itemBuilder: (context, index) {
        bool isCorrect = index == question["correctIndex"];
        bool isSelected = index == _selectedOptionIndex;
        
        Color cardColor = Colors.white;
        Color borderColor = Colors.transparent;
        if (_isAnswered) {
          if (isCorrect) {
            cardColor = Colors.green.shade50;
            borderColor = Colors.green;
          } else if (isSelected) {
            cardColor = Colors.red.shade50;
            borderColor = Colors.red;
          }
        }

        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: const EdgeInsets.only(bottom: 15),
          child: InkWell(
            onTap: () => _checkAnswer(index),
            borderRadius: BorderRadius.circular(20),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: borderColor.withOpacity(_isAnswered ? 1 : 0), width: 2),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10)],
              ),
              child: Row(
                children: [
                  Container(
                    width: 35, height: 35,
                    decoration: BoxDecoration(
                      color: _isAnswered && isCorrect ? Colors.green : (isSelected ? Colors.red : Colors.grey.shade100),
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        String.fromCharCode(65 + index),
                        style: TextStyle(fontWeight: FontWeight.bold, color: _isAnswered && (isCorrect || isSelected) ? Colors.white : Colors.black54),
                      ),
                    ),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: Text(
                      question["options"][index],
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: _isAnswered && isCorrect ? Colors.green.shade900 : Colors.black87),
                    ),
                  ),
                  if (_isAnswered && isCorrect) const Icon(Icons.check_circle_rounded, color: Colors.green),
                  if (_isAnswered && isSelected && !isCorrect) const Icon(Icons.cancel_rounded, color: Colors.red),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildBottomAction() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: SizedBox(
        width: double.infinity,
        height: 60,
        child: ElevatedButton(
          onPressed: _isAnswered ? _nextQuestion : null,
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF1E293B),
            disabledBackgroundColor: Colors.grey.shade300,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            elevation: 0,
          ),
          child: Text(
            _currentQuestionIndex == _questions.length - 1 ? "FINISH QUIZ" : "NEXT QUESTION",
            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16, letterSpacing: 1),
          ),
        ),
      ),
    );
  }

  void _showResultDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        child: Padding(
          padding: const EdgeInsets.all(30),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text("🎉", style: TextStyle(fontSize: 50)),
              const SizedBox(height: 10),
              const Text("QUIZ DONE!", style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900)),
              const SizedBox(height: 20),
              _resultRow("Total Questions", "${_questions.length}"),
              _resultRow("Correct Answers", "$_score", color: Colors.green),
              _resultRow("Wrong Answers", "$_wrongAnswers", color: Colors.red),
              const Divider(height: 40),
              Text(
                "${((_score / _questions.length) * 100).toInt()}% Success Rate",
                style: TextStyle(color: widget.themeColor, fontWeight: FontWeight.bold, fontSize: 18),
              ),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () { Navigator.pop(context); Navigator.pop(context); },
                  style: ElevatedButton.styleFrom(backgroundColor: widget.themeColor, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))),
                  child: const Text("CLOSE", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _resultRow(String label, String value, {Color color = Colors.black87}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.black54, fontWeight: FontWeight.w500)),
          Text(value, style: TextStyle(color: color, fontWeight: FontWeight.w900, fontSize: 16)),
        ],
      ),
    );
  }
}