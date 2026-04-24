import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class GrammarHomework8 extends StatefulWidget {
  const GrammarHomework8({super.key});

  @override
  State<GrammarHomework8> createState() => _GrammarHomework8State();
}

class _GrammarHomework8State extends State<GrammarHomework8> {
  final FlutterTts _flutterTts = FlutterTts();
  
  // متغيرات التلوين
  String? _currentWords;
  int? _start, _end;

  // حالة إظهار الحل لكل جملة
  final List<bool> _showSolution = List.generate(15, (_) => false);

  final List<Map<String, String>> _homeworkData = [
    // المجموعة الأولى: Past Tense (5 جمل)
    {"q": "1. I ..... (watch) TV last night.", "a": "watched"},
    {"q": "2. Where ..... you yesterday?", "a": "were"},
    {"q": "3. She ..... (not/go) to school.", "a": "did not go"},
    {"q": "4. ..... he play football?", "a": "Did"},
    {"q": "5. It ..... (be) very cold yesterday.", "a": "was"},
    
    // المجموعة الثانية: Places & Prepositions (5 جمل)
    {"q": "6. The book is ..... the table.", "a": "on"},
    {"q": "7. I live ..... a big house.", "a": "in"},
    {"q": "8. The bank is next ..... the post office.", "a": "to"},
    {"q": "9. There ..... some books on the shelf.", "a": "are"},
    {"q": "10. The cat is hiding ..... the chair.", "a": "under"},

    // المجموعة الثالث: Past Continuous (5 جمل)
    {"q": "11. I ..... (reading) at 7 PM.", "a": "was reading"},
    {"q": "12. They ..... (play) when it rained.", "a": "were playing"},
    {"q": "13. What ..... you doing at noon?", "a": "were"},
    {"q": "14. She ..... (not/cooking) all day.", "a": "was not cooking"},
    {"q": "15. ..... it snowing this morning?", "a": "Was"},
  ];

  @override
  void initState() {
    super.initState();
    _setupTts();
  }

  void _setupTts() {
    _flutterTts.setProgressHandler((String text, int start, int end, String word) {
      setState(() {
        _currentWords = text;
        _start = start;
        _end = end;
      });
    });
    _flutterTts.setCompletionHandler(() {
      setState(() {
        _currentWords = null;
        _start = null;
        _end = null;
      });
    });
  }

  Future<void> _speak(String text) async {
    await _flutterTts.stop();
    await _flutterTts.setLanguage("en-US");
    await _flutterTts.speak(text);
  }

  Widget _highlightedText(String text) {
    if (_currentWords != text || _start == null || _end == null) {
      return Text(text, style: const TextStyle(fontSize: 16, color: Colors.black87));
    }
    return RichText(
      text: TextSpan(
        style: const TextStyle(fontSize: 16, color: Colors.black87),
        children: [
          TextSpan(text: text.substring(0, _start)),
          TextSpan(
            text: text.substring(_start!, _end),
            style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold, backgroundColor: Colors.yellowAccent),
          ),
          TextSpan(text: text.substring(_end!)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Grammar Homework", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.red.shade700,
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _homeworkData.length,
        itemBuilder: (context, index) {
          // إضافة عناوين فرعية كل 5 جمل
          if (index == 0) return _sectionTitle("Past Tense", index);
          if (index == 5) return _sectionTitle("Places & Prepositions", index);
          if (index == 10) return _sectionTitle("Past Continuous", index);

          return _buildHomeworkCard(index);
        },
      ),
    );
  }

  Widget _sectionTitle(String title, int index) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 15),
          child: Text(title, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.red.shade700)),
        ),
        _buildHomeworkCard(index),
      ],
    );
  }

  Widget _buildHomeworkCard(int index) {
    final item = _homeworkData[index];
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            InkWell(
              onTap: () => _speak(item['q']!),
              child: Row(
                children: [
                  const Icon(Icons.volume_up, color: Colors.red, size: 20),
                  const SizedBox(width: 10),
                  Expanded(child: _highlightedText(item['q']!)),
                ],
              ),
            ),
            const Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextButton(
                  onPressed: () {
                    setState(() {
                      _showSolution[index] = !_showSolution[index];
                    });
                    if (_showSolution[index]) _speak("The answer is ${item['a']}");
                  },
                  child: Text(_showSolution[index] ? "Hide Answer" : "Show Answer", 
                    style: const TextStyle(color: Colors.blue)),
                ),
                if (_showSolution[index])
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(color: Colors.green.shade100, borderRadius: BorderRadius.circular(8)),
                    child: Text(item['a']!, style: TextStyle(color: Colors.green.shade900, fontWeight: FontWeight.bold)),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _flutterTts.stop();
    super.dispose();
  }
}