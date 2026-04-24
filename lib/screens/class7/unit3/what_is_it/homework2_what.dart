import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class Homework2What extends StatefulWidget {
  const Homework2What({super.key});

  @override
  State<Homework2What> createState() => _Homework2WhatState();
}

class _Homework2WhatState extends State<Homework2What> {
  final FlutterTts _flutterTts = FlutterTts();
  final List<String> wordBank = ["His", "Her", "is", "from"];
  final Map<String, String> selectedWords = {};

  // النصوص الكاملة للجمل
  final Map<String, String> fullSentences = {
    "q1": "His name is Tom. He is 11. He is from England.",
    "q2": "Her name is Anne. She is 10. She is from Sudan.",
    "q3": "My name is Rafiq. I am from Yemen.",
  };

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() async {
    await _flutterTts.setLanguage("en-US");
    await _flutterTts.setSpeechRate(0.4);
  }

  // دالة مخصصة للقراءة لتجنب التداخل
  void _speak(String text) async {
    await _flutterTts.stop();
    await _flutterTts.speak(text);
  }

  // التحقق هل الجملة مكتملة الحل أم لا
  bool _isSentenceComplete(String qId) {
    if (qId == "q1") {
      return selectedWords.containsKey("q1_1") && 
             selectedWords.containsKey("q1_2") && 
             selectedWords.containsKey("q1_3");
    } else if (qId == "q2") {
      return selectedWords.containsKey("q2_1");
    } else if (qId == "q3") {
      return selectedWords.containsKey("q3_1");
    }
    return false;
  }

  void _onWordClick(String word) {
    setState(() {
      if (word == "His" && !selectedWords.containsKey("q1_1")) {
        selectedWords["q1_1"] = "His";
        if (_isSentenceComplete("q1")) {
          _speak(fullSentences["q1"]!);
        } else {
          _speak(word);
        }
      } else if (word == "is") {
        if (!selectedWords.containsKey("q1_2")) {
          selectedWords["q1_2"] = "is";
          if (_isSentenceComplete("q1")) {
            _speak(fullSentences["q1"]!);
          } else {
            _speak(word);
          }
        } else if (!selectedWords.containsKey("q3_1")) {
          selectedWords["q3_1"] = "is";
          if (_isSentenceComplete("q3")) {
            _speak(fullSentences["q3"]!);
          } else {
            _speak(word);
          }
        }
      } else if (word == "from" && !selectedWords.containsKey("q1_3")) {
        selectedWords["q1_3"] = "from";
        if (_isSentenceComplete("q1")) {
          _speak(fullSentences["q1"]!);
        } else {
          _speak(word);
        }
      } else if (word == "Her" && !selectedWords.containsKey("q2_1")) {
        selectedWords["q2_1"] = "Her";
        if (_isSentenceComplete("q2")) {
          _speak(fullSentences["q2"]!);
        } else {
          _speak(word);
        }
      } else {
        _speak(word); // نطق الكلمة فقط إذا لم تكن هي الحل الصحيح التالي
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: const Text("Unit 3: Grammar Practice"),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                // صندوق الكلمات
                Center(
                  child: Container(
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 5)],
                    ),
                    child: Wrap(
                      spacing: 12,
                      children: wordBank.map((word) => ActionChip(
                        label: Text(word, style: const TextStyle(fontWeight: FontWeight.bold)),
                        onPressed: () => _onWordClick(word),
                      )).toList(),
                    ),
                  ),
                ),
                
                const SizedBox(height: 40),

                // الأسئلة مع خاصية الضغط للقراءة
                _buildClickableQuestion("q1", "1", [
                  _blank("q1_1"), _text(" name "), _blank("q1_2"), 
                  _text(" Tom. He is 11. He is "), _blank("q1_3"), _text(" England."),
                ]),

                const SizedBox(height: 30),

                _buildClickableQuestion("q2", "2", [
                  _blank("q2_1"), _text(" name is Anne. She is 10. She is from Sudan."),
                ]),

                const SizedBox(height: 30),

                _buildClickableQuestion("q3", "3", [
                  _text("My name "), _blank("q3_1"), _text(" Rafiq. I am from Yemen."),
                ]),

                const SizedBox(height: 50),
                
                TextButton.icon(
                  onPressed: () => setState(() => selectedWords.clear()),
                  icon: const Icon(Icons.refresh, color: Colors.red),
                  label: const Text("Reset Exercise", style: TextStyle(color: Colors.red)),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  // ودجت تجعل السطر قابلاً للضغط للقراءة
  Widget _buildClickableQuestion(String qId, String label, List<Widget> children) {
    return InkWell(
      onTap: () {
        if (_isSentenceComplete(qId)) {
          _speak(fullSentences[qId]!);
        } else {
          // تنبيه بسيط للطالب أنه يجب إكمال الحل أولاً
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Complete the sentence to hear it all!"), duration: Duration(seconds: 1)),
          );
        }
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 5),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: _isSentenceComplete(qId) ? Colors.green.withOpacity(0.05) : Colors.transparent,
        ),
        child: Row(
          children: [
            CircleAvatar(radius: 12, child: Text(label, style: const TextStyle(fontSize: 12))),
            const SizedBox(width: 10),
            Expanded(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: Row(children: children),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _text(String content) => Text(content, style: const TextStyle(fontSize: 18));

  Widget _blank(String key) {
    bool isFilled = selectedWords.containsKey(key);
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: isFilled ? Colors.green : Colors.blueAccent, width: 2)),
      ),
      child: Text(
        isFilled ? selectedWords[key]! : "  ?  ",
        style: TextStyle(color: isFilled ? Colors.green : Colors.transparent, fontWeight: FontWeight.bold, fontSize: 18),
      ),
    );
  }

  @override
  void dispose() {
    _flutterTts.stop();
    super.dispose();
  }
}