import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class OppositesHomework2 extends StatefulWidget {
  const OppositesHomework2({super.key});

  @override
  State<OppositesHomework2> createState() => _OppositesHomeworkInteractiveState();
}

class _OppositesHomeworkInteractiveState extends State<OppositesHomework2> {
  final FlutterTts _flutterTts = FlutterTts();
  
  // الكلمات المتاحة في الصندوق
  List<String> _availableWords = [];

  // خريطة الإجابات الصحيحة (للمقارنة والنقل التلقائي)
  final Map<String, String> _correctPairs = {
    "hard-working": "lazy",
    "helpful": "unhelpful",
    "tidy": "untidy",
    "friendly": "unfriendly",
    "tall": "short",
    "remembers": "forgets",
    "polite": "rude",
    "good at": "bad at",
    "fat": "slim",
  };

  // تخزين ما اختاره المستخدم (فارغ في البداية)
  final Map<String, String?> _userAnswers = {
    "hard-working": null,
    "helpful": null,
    "tidy": null,
    "friendly": null,
    "tall": null,
    "remembers": null,
    "polite": null,
    "good at": null,
    "fat": null,
  };

  // ترجمة الكلمات للقسم A
  final Map<String, String> _translations = {
    "hard-working": "مجتهد",
    "helpful": "متعاون",
    "tidy": "مرتب",
    "friendly": "ودود",
    "tall": "طويل",
    "remembers": "يتذكر",
    "polite": "مهذب",
    "good at": "جيد في",
    "fat": "سمين",
    "lazy": "كسول",
    "unhelpful": "غير متعاون",
    "untidy": "فوضوي",
    "unfriendly": "غير ودود",
    "short": "قصير",
    "forgets": "ينسى",
    "rude": "فظ/وقح",
    "bad at": "سيء في",
    "slim": "نحيف",
  };

  final List<String> _questions = [
    "Are you tidy?",
    "Are you lazy?",
    "Have you got a good memory?",
    "Are you good at games?",
  ];
  
  final Map<int, String?> _youAnswers = {};
  final Map<int, String?> _friendAnswers = {};

  @override
  void initState() {
    super.initState();
    // نضع الكلمات المعاكسة فقط في الصندوق العلوي
    _availableWords = _correctPairs.values.toList()..shuffle();
    _flutterTts.setLanguage("en-US");
  }

  Future<void> _speak(String text) async {
    await _flutterTts.speak(text);
  }

  // دالة لنقل الكلمة من الصندوق إلى مكانها الصحيح عند النقر
  void _onWordTap(String tappedWord) {
    String? targetKey;
    // البحث عن الكلمة المفتاحية التي تطابق هذه الكلمة من حيث العكس
    _correctPairs.forEach((key, value) {
      if (value == tappedWord) targetKey = key;
    });

    if (targetKey != null) {
      setState(() {
        _userAnswers[targetKey!] = tappedWord;
        _availableWords.remove(tappedWord);
      });
      _speak(tappedWord);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("WB Page 20 - Interactive Study"),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildSectionA(),
            const SizedBox(height: 30),
            _buildSectionB(),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionA() {
    return Column(
      children: [
        const Text("A. Find the opposites in the box", 
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.indigo)),
        const Text("انقر على الكلمة لتنتقل إلى مكانها الصحيح", 
          style: TextStyle(fontSize: 13, color: Colors.grey)),
        const SizedBox(height: 15),
        
        // صندوق الكلمات (Word Box)
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.grey[100],
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.indigo.withOpacity(0.2)),
          ),
          child: Wrap(
            alignment: WrapAlignment.center,
            spacing: 10,
            runSpacing: 10,
            children: _availableWords.map((word) => ActionChip(
              label: Text(word, style: const TextStyle(color: Colors.indigo, fontWeight: FontWeight.bold)),
              backgroundColor: Colors.white,
              onPressed: () => _onWordTap(word),
            )).toList(),
          ),
        ),
        
        const SizedBox(height: 20),
        
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 2.1,
            mainAxisSpacing: 10,
            crossAxisSpacing: 20,
          ),
          itemCount: _userAnswers.length,
          itemBuilder: (context, index) {
            String wordKey = _userAnswers.keys.elementAt(index);
            return _buildOppositeRow(wordKey);
          },
        ),
      ],
    );
  }

  Widget _buildOppositeRow(String questionWord) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InkWell(
          onTap: () => _speak(questionWord),
          child: Text("$questionWord (${_translations[questionWord]})", 
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
        ),
        const SizedBox(height: 4),
        Container(
          height: 30,
          width: double.infinity,
          alignment: Alignment.centerLeft,
          decoration: const BoxDecoration(
            border: Border(bottom: BorderSide(color: Colors.red, width: 1.5)),
          ),
          child: _userAnswers[questionWord] != null 
            ? Text("${_userAnswers[questionWord]} (${_translations[_userAnswers[questionWord]]})", 
                style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 13))
            : const Text("...........", style: TextStyle(color: Colors.grey)),
        ),
      ],
    );
  }

  Widget _buildSectionB() {
    return Column(
      children: [
        const Text("B. Ask and answer", 
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.indigo)),
        const SizedBox(height: 20),
        Row(
          children: [
            const Expanded(flex: 3, child: SizedBox()),
            Expanded(child: _columnTitle("You")),
            Expanded(child: _columnTitle("Your friend")),
          ],
        ),
        const SizedBox(height: 10),
        ..._questions.asMap().entries.map((entry) {
          int i = entry.key;
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 5),
            child: Row(
              children: [
                Expanded(
                  flex: 3,
                  child: InkWell(
                    onTap: () => _speak(_questions[i]),
                    child: Text(_questions[i], style: const TextStyle(fontSize: 14)),
                  ),
                ),
                Expanded(child: _buildCheckDropdown(i, _youAnswers)),
                Expanded(child: _buildCheckDropdown(i, _friendAnswers)),
              ],
            ),
          );
        }).toList(),
      ],
    );
  }

  Widget _columnTitle(String title) {
    return Text(title, 
      textAlign: TextAlign.center, 
      style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.indigo, fontSize: 13));
  }

  Widget _buildCheckDropdown(int index, Map<int, String?> targetMap) {
    return Container(
      margin: const EdgeInsets.all(4),
      padding: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[300]!),
        borderRadius: BorderRadius.circular(4),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: targetMap[index],
          isExpanded: true,
          iconSize: 18,
          items: ["✔", "✘"].map((String val) {
            return DropdownMenuItem<String>(
              value: val,
              child: Center(
                child: Text(val, style: TextStyle(
                  color: val == "✔" ? Colors.green : Colors.red,
                  fontWeight: FontWeight.bold,
                )),
              ),
            );
          }).toList(),
          onChanged: (val) {
            setState(() => targetMap[index] = val);
          },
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