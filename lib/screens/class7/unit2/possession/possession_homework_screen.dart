import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class PossessionHomeworkScreen extends StatefulWidget {
  const PossessionHomeworkScreen({super.key});

  @override
  State<PossessionHomeworkScreen> createState() => _PossessionHomeworkScreenState();
}

class _PossessionHomeworkScreenState extends State<PossessionHomeworkScreen> {
  final FlutterTts _tts = FlutterTts();
  
  final Map<int, bool> _completedMatches = {};
  int? _selectedLeft;

  // ✅ البيانات والإجابات الصحيحة كما طلبت
  final List<Map<String, dynamic>> _leftSide = [
    {"id": 1, "text": "The girls have got", "correctId": 2}, // -> Radio
    {"id": 2, "text": "The man has got", "correctId": 4},   // -> Camera
    {"id": 3, "text": "The boys have got", "correctId": 1},  // -> Bicycle
    {"id": 4, "text": "The woman has got", "correctId": 3}, // -> Bag
  ];

  final List<Map<String, dynamic>> _rightSide = [
    {"id": 1, "text": "the bicycle.", "icon": "🚲"},
    {"id": 2, "text": "the radio.", "icon": "📻"},
    {"id": 3, "text": "the bag.", "icon": "👜"},
    {"id": 4, "text": "the camera.", "icon": "📷"},
  ];

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  // 🛑 التعديل المطلوب: إيقاف النطق عند تدمير الصفحة (الخروج منها)
  @override
  void dispose() {
    _tts.stop(); 
    super.dispose();
  }

  void _initTts() async {
    await _tts.setLanguage("en-US");
    await _tts.setSpeechRate(0.4);
    // نطق ترحيبي عند فتح الصفحة
    _speak("Homework. Look, read and draw lines.");
  }

  void _speak(String text) async {
    await _tts.stop();
    await _tts.speak(text);
  }

  void _handleMatch(int rightId) {
    if (_selectedLeft != null) {
      if (_leftSide.firstWhere((e) => e['id'] == _selectedLeft)['correctId'] == rightId) {
        setState(() {
          _completedMatches[_selectedLeft!] = true;
          String fullSentence = "${_leftSide.firstWhere((e) => e['id'] == _selectedLeft)['text']} ${_rightSide.firstWhere((e) => e['id'] == rightId)['text']}";
          _speak("Correct! $fullSentence");
          _selectedLeft = null;
        });
      } else {
        _speak("No, try again");
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: InkWell(
          onTap: () => _speak("Homework: Look and Match"),
          child: const Text("Homework: Look & Match", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        ),
        backgroundColor: Colors.grey[200],
        elevation: 0,
        centerTitle: true,
      ),
      body: Column(
        children: [
          _buildInstructionHeader(),
          
          Expanded(
            child: Row(
              children: [
                Expanded(child: _buildLeftSide()),
                const VerticalDivider(width: 1),
                Expanded(child: _buildRightSide()),
              ],
            ),
          ),
          
          if (_completedMatches.length == 4)
            _buildFinishButton(),
        ],
      ),
    );
  }

  Widget _buildInstructionHeader() {
    return GestureDetector(
      onTap: () => _speak("B. Look, read and draw lines. Who has got the radio?"),
      child: Container(
        padding: const EdgeInsets.all(16),
        width: double.infinity,
        color: Colors.blue[50],
        child: const Column(
          children: [
            Text("B. Look, read and draw lines.", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Text("Who has got the radio?", style: TextStyle(color: Colors.blueGrey, fontWeight: FontWeight.w500)),
          ],
        ),
      ),
    );
  }

  Widget _buildLeftSide() {
    return ListView.builder(
      padding: const EdgeInsets.all(10),
      itemCount: _leftSide.length,
      itemBuilder: (context, index) {
        int id = _leftSide[index]['id'];
        bool isDone = _completedMatches.containsKey(id);
        bool isSelected = _selectedLeft == id;

        return GestureDetector(
          onTap: isDone ? null : () {
            setState(() => _selectedLeft = id);
            _speak(_leftSide[index]['text']);
          },
          child: Container(
            margin: const EdgeInsets.symmetric(vertical: 8),
            padding: const EdgeInsets.all(12),
            height: 80,
            alignment: Alignment.centerLeft,
            decoration: BoxDecoration(
              color: isSelected ? Colors.blue[100] : (isDone ? Colors.green[50] : Colors.white),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: isSelected ? Colors.blue : (isDone ? Colors.green : Colors.grey[300]!), width: 2),
            ),
            child: Text("${index + 1}. ${_leftSide[index]['text']}", 
              style: TextStyle(
                fontSize: 14, 
                fontWeight: isDone ? FontWeight.bold : FontWeight.normal,
                color: isDone ? Colors.green[800] : Colors.black
              )),
          ),
        );
      },
    );
  }

  Widget _buildRightSide() {
    return ListView.builder(
      padding: const EdgeInsets.all(10),
      itemCount: _rightSide.length,
      itemBuilder: (context, index) {
        int id = _rightSide[index]['id'];
        bool isMatched = _completedMatches.values.isNotEmpty && 
                         _completedMatches.keys.any((leftId) => _leftSide.firstWhere((l) => l['id'] == leftId)['correctId'] == id);

        return GestureDetector(
          onTap: () {
            _speak(_rightSide[index]['text']);
            _handleMatch(id);
          },
          child: Container(
            margin: const EdgeInsets.symmetric(vertical: 8),
            padding: const EdgeInsets.all(12),
            height: 80,
            decoration: BoxDecoration(
              color: isMatched ? Colors.green[50] : Colors.white,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: isMatched ? Colors.green : Colors.grey[300]!, width: 2),
            ),
            child: Row(
              children: [
                Icon(isMatched ? Icons.check_circle : Icons.circle_outlined, 
                     size: 16, color: isMatched ? Colors.green : Colors.blue.withValues(alpha: 0.1)),
                const SizedBox(width: 8),
                Expanded(child: Text(_rightSide[index]['text'], 
                  style: TextStyle(fontSize: 13, color: isMatched ? Colors.green[900] : Colors.black))),
                Text(_rightSide[index]['icon'], style: const TextStyle(fontSize: 22)),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildFinishButton() {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: ElevatedButton.icon(
        onPressed: () {
          _speak("Excellent! You finished the homework.");
          Navigator.pop(context);
        },
        icon: const Icon(Icons.check_circle),
        label: const Text("Finish Homework", style: TextStyle(fontSize: 18)),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.green, 
          foregroundColor: Colors.white,
          minimumSize: const Size(double.infinity, 55),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))
        ),
      ),
    );
  }
}