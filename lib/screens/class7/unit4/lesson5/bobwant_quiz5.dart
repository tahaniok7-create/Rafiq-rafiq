import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:shared_preferences/shared_preferences.dart'; // ✅ إضافة مكتبة التخزين

class BobWantQuiz5 extends StatefulWidget {
  const BobWantQuiz5({super.key});

  @override
  State<BobWantQuiz5> createState() => _BobWantQuiz5State();
}

class _BobWantQuiz5State extends State<BobWantQuiz5> {
  final FlutterTts _flutterTts = FlutterTts();
  List<String> _scoreHistory = []; // ✅ قائمة لتخزين السجل محلياً

  // بيانات سؤال الترتيب
  final List<Map<String, dynamic>> _wordScramble = [
    {"image": "📷", "correct": "camera", "letters": ["c", "a", "m", "e", "r", "a"]},
    {"image": "🪑", "correct": "chair", "letters": ["c", "h", "a", "i", "r"]},
    {"image": "🟫", "correct": "brown", "letters": ["b", "r", "o", "w", "n"]},
  ];

  // بيانات شجرة الكلمات
  final List<Map<String, dynamic>> _crosswordData = [
    {"emoji": "🐱", "word": "cat"},
    {"emoji": "🐪", "word": "camel"},
    {"emoji": "🐦", "word": "bird"},
    {"emoji": "🏃", "word": "boy"},
    {"emoji": "⛵", "word": "boat"},
  ];

  final Map<int, List<String>> _userAnswersB = {};
  final Map<int, List<String>> _shuffledLettersB = {};
  
  final Map<int, List<String?>> _userAnswersC = {};
  final Map<int, List<String>> _shuffledLettersC = {};

  int _totalScore = 0;
  bool _isQuizFinished = false; // ✅ لمتابعة حالة انتهاء الاختبار لحفظ الدرجة مرة واحدة

  @override
  void initState() {
    super.initState();
    _initTts();
    _resetQuiz();
    _loadScoreHistory(); // ✅ تحميل السجل عند البدء
  }

  // ✅ تحميل الدرجات من ذاكرة الهاتف لهذا الاختبار تحديداً
  Future<void> _loadScoreHistory() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _scoreHistory = prefs.getStringList('bobwant_quiz5_history') ?? [];
    });
  }

  // ✅ حفظ الدرجة النهائية
  Future<void> _saveScore() async {
    final prefs = await SharedPreferences.getInstance();
    final now = DateTime.now();
    String formattedDate = "${now.day}/${now.month} ${now.hour}:${now.minute}";
    String record = "Score: $_totalScore/80 ($formattedDate)";
    
    _scoreHistory.insert(0, record); 
    await prefs.setStringList('bobwant_quiz5_history', _scoreHistory);
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.4);
  }

  void _resetQuiz() {
    setState(() {
      _totalScore = 0;
      _isQuizFinished = false;
      for (int i = 0; i < _wordScramble.length; i++) {
        _shuffledLettersB[i] = List<String>.from(_wordScramble[i]['letters'])..shuffle();
        _userAnswersB[i] = [];
      }
      for (int i = 0; i < _crosswordData.length; i++) {
        String word = _crosswordData[i]['word'];
        _shuffledLettersC[i] = word.split('')..shuffle();
        _userAnswersC[i] = List.filled(word.length, null);
      }
    });
  }

  Future<void> _speak(String text) async => await _flutterTts.speak(text);

  void _checkWordB(int index) async {
    String correctWord = _wordScramble[index]['correct'];
    String userWord = _userAnswersB[index]!.join();

    if (userWord.length == correctWord.length) {
      if (userWord == correctWord) {
        _speak("Excellent! $correctWord");
        setState(() => _totalScore += 10);
        _checkIfAllFinished(); // التحقق من النهاية
      } else {
        _speak("Try again. It is $correctWord");
        await Future.delayed(const Duration(seconds: 2));
        setState(() {
          _shuffledLettersB[index] = List<String>.from(_wordScramble[index]['letters'])..shuffle();
          _userAnswersB[index] = [];
        });
      }
    }
  }

  // ✅ وظيفة للتحقق إذا كان الطالب أنهى كل شيء لحفظ الدرجة
  void _checkIfAllFinished() {
    bool sectionBFinished = true;
    for (int i = 0; i < _wordScramble.length; i++) {
      if (_userAnswersB[i]!.join() != _wordScramble[i]['correct']) sectionBFinished = false;
    }

    bool sectionCFinished = true;
    for (int i = 0; i < _crosswordData.length; i++) {
      if (_userAnswersC[i]!.contains(null)) sectionCFinished = false;
    }

    if (sectionBFinished && sectionCFinished && !_isQuizFinished) {
      _isQuizFinished = true;
      _saveScore();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F9FF),
      appBar: AppBar(
        title: const Text("Interactive English Quiz 🌟"),
        backgroundColor: Colors.pinkAccent,
        actions: [
          // ✅ الزر المطلوب: قائمة منسدلة لعرض السجل
          PopupMenuButton<String>(
            icon: const Icon(Icons.history, color: Colors.white),
            tooltip: "My History",
            onSelected: (value) {},
            itemBuilder: (BuildContext context) {
              if (_scoreHistory.isEmpty) {
                return [const PopupMenuItem(child: Text("No records yet 📝"))];
              }
              return _scoreHistory.map((String record) {
                return PopupMenuItem<String>(
                  value: record,
                  child: Text(record, style: const TextStyle(fontSize: 13)),
                );
              }).toList();
            },
          ),
          IconButton(onPressed: _resetQuiz, icon: const Icon(Icons.refresh)),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _sectionTitle("B. Order and Speak! 🗣️"),
            ...List.generate(_wordScramble.length, (i) => _buildSectionB(i)),
            const Divider(height: 40, thickness: 2, color: Colors.orangeAccent),
            _sectionTitle("C. Drag to the Word Tree! 🌳"),
            ...List.generate(_crosswordData.length, (i) => _buildSectionC(i)),
            const SizedBox(height: 30),
            _buildFinalScore(),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionB(int index) {
    var data = _wordScramble[index];
    bool isFull = _userAnswersB[index]!.length == data['correct'].length;
    bool isCorrect = _userAnswersB[index]!.join() == data['correct'];

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      color: isFull ? (isCorrect ? Colors.green.shade50 : Colors.red.shade50) : Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Row(
              children: [
                Text(data['image'], style: const TextStyle(fontSize: 40)),
                const SizedBox(width: 10),
                Expanded(
                  child: DragTarget<String>(
                    onAcceptWithDetails: (details) {
                      setState(() {
                        _userAnswersB[index]!.add(details.data);
                        _shuffledLettersB[index]!.remove(details.data);
                      });
                      _checkWordB(index);
                    },
                    builder: (context, _, __) => Wrap(
                      spacing: 5,
                      children: List.generate(data['correct'].length, (i) {
                        return _boxTile(_userAnswersB[index]!.length > i ? _userAnswersB[index]![i] : "", 
                        isFull ? (isCorrect ? Colors.green : Colors.red) : Colors.blue);
                      }),
                    ),
                  ),
                ),
              ],
            ),
            if (!isFull) ...[
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                children: _shuffledLettersB[index]!.map((l) => _draggableLetter(l)).toList(),
              ),
            ]
          ],
        ),
      ),
    );
  }

  Widget _buildSectionC(int index) {
    var data = _crosswordData[index];
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          SizedBox(width: 50, child: Text(data['emoji'], style: const TextStyle(fontSize: 35))),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: List.generate(data['word'].length, (i) {
                    return DragTarget<Map<String, dynamic>>(
                      onAcceptWithDetails: (details) {
                        if (details.data['char'] == data['word'][i]) {
                          setState(() {
                            _userAnswersC[index]![i] = details.data['char'];
                            _shuffledLettersC[index]!.removeAt(details.data['shuffledIdx']);
                          });
                          _speak(details.data['char']);
                          if (!_userAnswersC[index]!.contains(null)) {
                            _speak("Correct! It is ${data['word']}");
                            setState(() => _totalScore += 10);
                            _checkIfAllFinished(); // التحقق من النهاية
                          }
                        } else {
                          _speak("No, try again");
                        }
                      },
                      builder: (context, _, __) => Container(
                        width: 35, height: 35,
                        margin: const EdgeInsets.only(right: 4),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          border: Border.all(color: _userAnswersC[index]![i] != null ? Colors.green : Colors.grey),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Center(child: Text(_userAnswersC[index]![i] ?? "", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.green))),
                      ),
                    );
                  }),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 5,
                  children: List.generate(_shuffledLettersC[index]!.length, (idx) {
                    String letter = _shuffledLettersC[index]![idx];
                    return Draggable<Map<String, dynamic>>(
                      data: {'char': letter, 'shuffledIdx': idx},
                      feedback: _letterTile(letter, true, Colors.orange),
                      child: _letterTile(letter, false, Colors.orangeAccent),
                    );
                  }),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _boxTile(String text, Color color) {
    return Container(
      width: 35, height: 35,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: color, width: 2),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Center(child: Text(text, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 18))),
    );
  }

  Widget _draggableLetter(String letter) {
    return Draggable<String>(
      data: letter,
      feedback: _letterTile(letter, true, Colors.blue),
      child: _letterTile(letter, false, Colors.blueAccent),
    );
  }

  Widget _letterTile(String letter, bool isDragging, Color color) {
    return Material(
      color: Colors.transparent,
      child: Container(
        width: 38, height: 38,
        decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(10), boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4)]),
        child: Center(child: Text(letter, style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold))),
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(color: Colors.amber, borderRadius: BorderRadius.circular(20)),
      child: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
    );
  }

  Widget _buildFinalScore() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(30), border: Border.all(color: Colors.pinkAccent, width: 2)),
      child: Column(
        children: [
          const Text("Live Score 🏆", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          Text("$_totalScore / 80", style: const TextStyle(fontSize: 40, fontWeight: FontWeight.w900, color: Colors.orange)),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _flutterTts.stop();
    super.dispose();
  }
}