import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class FirstHomework2 extends StatefulWidget {
  const FirstHomework2({super.key});

  @override
  State<FirstHomework2> createState() => _FirstHomework2State();
}

class _FirstHomework2State extends State<FirstHomework2> {
  final FlutterTts _flutterTts = FlutterTts();
  bool _showAnswers = false;

  // مفاتيح لتحديد مواقع النقاط
  final Map<String, GlobalKey> _leftKeys = {};
  final Map<String, GlobalKey> _rightKeys = {};

  // تخزين الخطوط التي رسمها المستخدم أو الحل التلقائي
  List<Map<String, dynamic>> _lines = [];
  String? _selectedWord;

  final Map<String, String> _matchingData = {
    "first": "1st",
    "second": "2nd",
    "third": "3rd",
    "fourth": "4th",
    "fifth": "5th",
  };

  @override
  void initState() {
    super.initState();
    // إنشاء مفاتيح لكل عنصر
    for (var word in _matchingData.keys) {
      _leftKeys[word] = GlobalKey();
      _rightKeys[_matchingData[word]!] = GlobalKey();
    }
  }

  void _onWordTap(String word) {
    _speak(word);
    setState(() {
      _selectedWord = word;
    });
  }

  void _onNumberTap(String number) {
    _speak(number);
    if (_selectedWord != null) {
      // التأكد من أن التوصيل صحيح حسب البيانات
      if (_matchingData[_selectedWord] == number) {
        setState(() {
          // إضافة الخط إذا لم يكن موجوداً
          if (!_lines.any((l) => l['word'] == _selectedWord)) {
            _lines.add({'word': _selectedWord!, 'number': number});
          }
          _selectedWord = null;
        });
      }
    }
  }

  void _toggleAnswers() {
    setState(() {
      _showAnswers = !_showAnswers;
      if (_showAnswers) {
        // رسم كل الخطوط تلقائياً عند عرض الحل
        _lines = _matchingData.entries
            .map((e) => {'word': e.key, 'number': e.value})
            .toList();
      } else {
        _lines.clear();
        _selectedWord = null;
      }
    });
  }

  Future<void> _speak(String text) async {
    await _flutterTts.setLanguage("en-US");
    await _flutterTts.setSpeechRate(0.4);
    await _flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Homework: Unit 7"),
        backgroundColor: const Color(0xFF20BF6B),
        actions: [
          IconButton(
            onPressed: _toggleAnswers,
            icon: Icon(_showAnswers ? Icons.visibility_off : Icons.visibility),
          )
        ],
      ),
      body: Stack(
        children: [
          // طبقة رسم الخطوط
          if (_lines.isNotEmpty)
            Positioned.fill(
              child: CustomPaint(
                painter: LinePainter(_lines, _leftKeys, _rightKeys),
              ),
            ),
          
          SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("7.1 Read and draw lines. Write.", 
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 30),
                
                _buildMatchingSection(),

                const Divider(height: 60, thickness: 2),

                const Text("7.2 Read and draw lines. Write the names.", 
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 20),

                _buildBuildingExercise(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMatchingSection() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // عمود الكلمات (اليسار)
        Column(
          children: _matchingData.keys.map((word) {
            bool isSelected = _selectedWord == word;
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 15),
              child: GestureDetector(
                onTap: () => _onWordTap(word),
                child: Row(
                  children: [
                    Text(word, style: TextStyle(fontSize: 18, 
                      color: isSelected ? Colors.green : Colors.black,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal)),
                    const SizedBox(width: 8),
                    Icon(Icons.circle, key: _leftKeys[word], size: 12, color: Colors.grey),
                  ],
                ),
              ),
            );
          }).toList(),
        ),

        // عمود الأرقام (اليمين)
        Column(
        
          children: _matchingData.values.map((number) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 15),
              child: GestureDetector(
                onTap: () => _onNumberTap(number),
                child: Row(
                  children: [
                    Icon(Icons.circle, key: _rightKeys[number], size: 12, color: Colors.grey),
                    const SizedBox(width: 8),
                    Text(number, style: const TextStyle(fontSize: 18)),
                    const SizedBox(width: 15),
                    // فراغ الكتابة
                    Container(
                      width: 70,
                      alignment: Alignment.center,
                      decoration: const BoxDecoration(border: Border(bottom: BorderSide())),
                      child: Text(_showAnswers ? _matchingData.entries.firstWhere((e) => e.value == number).key : "",
                        style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
                    )
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  // --- تمرين العمارة (نفس الكود السابق مع تحسين بسيط) ---
  Widget _buildBuildingExercise() {
    return Row(
      children: [
        Expanded(
          flex: 3,
          child: Column(
            children: [
              _personCard("Amna", "second", "👩‍💼"),
              _personCard("Ali", "fourth", "👨‍🎓"),
              _personCard("Fatma", "first", "🧕"),
              _personCard("Najeeb", "third", "👦"),
            ],
          ),
        ),
        Expanded(flex: 2, child: _buildBuildingStack()),
      ],
    );
  }

  Widget _personCard(String name, String floor, String icon) {
    return ListTile(
      leading: Text(icon, style: const TextStyle(fontSize: 25)),
      title: InkWell(
        onTap: () => _speak("I'm $name. I live on the $floor floor."),
        child: Text("I'm $name. I live on the $floor floor.", style: const TextStyle(fontSize: 13)),
      ),
    );
  }

  Widget _buildBuildingStack() {
    return Column(
      children: [
        _buildingFloor("4th", _showAnswers ? "Ali" : ""),
        _buildingFloor("3rd", _showAnswers ? "Najeeb" : ""),
        _buildingFloor("2nd", _showAnswers ? "Amna" : ""),
        _buildingFloor("1st", _showAnswers ? "Fatma" : ""),
        Container(height: 40, width: 80, color: Colors.grey.shade400, child: const Icon(Icons.park, color: Colors.green)),
      ],
    );
  }

  Widget _buildingFloor(String label, String name) {
    return Container(
      height: 40, width: 80,
      margin: const EdgeInsets.only(bottom: 2),
      decoration: BoxDecoration(border: Border.all(color: Colors.black54)),
      child: Center(child: Text(name, style: const TextStyle(color: Colors.blue, fontWeight: FontWeight.bold, fontSize: 12))),
    );
  }
}

// كلاس مخصص لرسم الخطوط بين النقاط
class LinePainter extends CustomPainter {
  final List<Map<String, dynamic>> lines;
  final Map<String, GlobalKey> leftKeys;
  final Map<String, GlobalKey> rightKeys;

  LinePainter(this.lines, this.leftKeys, this.rightKeys);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.blue.withOpacity(0.6)
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;

    for (var line in lines) {
      final RenderBox? leftBox = leftKeys[line['word']]?.currentContext?.findRenderObject() as RenderBox?;
      final RenderBox? rightBox = rightKeys[line['number']]?.currentContext?.findRenderObject() as RenderBox?;

      if (leftBox != null && rightBox != null) {
        final leftPos = leftBox.localToGlobal(Offset.zero);
        final rightPos = rightBox.localToGlobal(Offset.zero);

        // تعديل الإحداثيات لتكون في منتصف الدائرة الصغيرة
        canvas.drawLine(
          Offset(leftPos.dx + 6, leftPos.dy - 65), // تعديل الـ offset حسب الـ AppBar و padding
          Offset(rightPos.dx + 6, rightPos.dy - 65),
          paint,
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}