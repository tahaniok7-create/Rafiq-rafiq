import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class Exam21445 extends StatefulWidget {
  const Exam21445({super.key});

  @override
  State<Exam21445> createState() => _Exam21445State();
}

class _Exam21445State extends State<Exam21445> {
  final FlutterTts _flutterTts = FlutterTts();
  
  // المتغير المسؤول عن الكلمة الجاري نطقها حالياً لتلوينها
  String _currentWord = "";

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  // إعداد محرك النطق
  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setPitch(1.0);

    // تحديث الكلمة الحالية عند النطق لتغيير اللون في واجهة المستخدم
    _flutterTts.setProgressHandler((String text, int start, int end, String word) {
      setState(() {
        _currentWord = word;
      });
    });

    // إعادة تعيين الكلمة عند انتهاء النطق
    _flutterTts.setCompletionHandler(() {
      setState(() {
        _currentWord = "";
      });
    });
  }

  // دالة النطق الصوتي
  Future<void> _speak(String text) async {
    await _flutterTts.stop();
    await _flutterTts.speak(text);
  }

  // دالة لنطق الاختبار كاملاً عند الضغط على زر التشغيل في الأعلى
  void _speakFullExam() {
    String fullContent = """
    English Exam Class 7. 
    Read the passage and answer the questions.
    Emad is a doctor. He is 32 years old. He is from Taiz. He works in Al-Thorah hospital. He likes his job very much.
    Choose words from the box to complete the conversation.
    my, favourite, colours, like, you.
    Find the correct word. Monday, read, seven, phone, buy, juice.
    """;
    _speak(fullContent);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("English Exam - Class 7", 
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 1,
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.black),
        actions: [
          IconButton(
            icon: const Icon(Icons.play_circle_fill, color: Colors.blue),
            onPressed: _speakFullExam,
            tooltip: "نطق الاختبار كاملاً",
          ),
          IconButton(
            icon: const Icon(Icons.stop_circle, color: Colors.red),
            onPressed: () => _flutterTts.stop(),
          ),
        ],
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(10.0),
        child: Container(
          decoration: BoxDecoration(border: Border.all(color: Colors.black, width: 1.2)),
          child: Column(
            children: [
              _buildHeader(),
              _buildQ1(),
              _buildQ2(),
              _buildQ3(),
              _buildQ4(),
              _buildQ5(),
              _buildQ6(),
              _buildQ7(),
              _buildFooter(),
            ],
          ),
        ),
      ),
    );
  }

  // ودجت ذكية تقوم بتقسيم النص وتلوين الكلمة المنطوقة فقط
  Widget _highlightableText(String text, {TextStyle? style, bool isAnswer = false}) {
    if (_currentWord.isEmpty) {
      return Text(text, style: style ?? (isAnswer ? const TextStyle(color: Colors.red, fontWeight: FontWeight.bold) : null));
    }

    final words = text.split(' ');
    return Wrap(
      children: words.map((word) {
        // تنظيف الكلمة من الرموز للمقارنة الدقيقة
        bool isCurrent = _currentWord.replaceAll(RegExp(r'[^\w]'), "").toLowerCase() == 
                         word.replaceAll(RegExp(r'[^\w]'), "").toLowerCase();
        
        return Text(
          "$word ",
          style: (style ?? const TextStyle()).copyWith(
            color: isCurrent ? Colors.blue : (isAnswer ? Colors.red : Colors.black),
            // ignore: deprecated_member_use
            backgroundColor: isCurrent ? Colors.yellow.withOpacity(0.3) : null,
            fontWeight: isCurrent ? FontWeight.bold : (isAnswer ? FontWeight.bold : FontWeight.normal),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(10),
      decoration: const BoxDecoration(
        color: Color(0xFFF8F9FA), 
        border: Border(bottom: BorderSide(color: Colors.black))
      ),
      child: const Text("مستعيناً بالله أجب عن جميع الأسئلة", 
        textAlign: TextAlign.center, 
        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
    );
  }

  Widget _buildQ1() {
    return _questionContainer("Q1", Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _interactiveText("Read the passage and answer the questions:", "اقرأ القطعة وأجب عن الأسئلة"),
        const SizedBox(height: 8),
        _interactiveText(
          "Emad is a doctor. He is 32 years old. He is from Taiz. He works in Al-Thorah hospital. He likes his job very much.", 
          "عماد طبيب. عمره 32 عاماً. هو من تعز. يعمل في مستشفى الثورة. يحب عمله كثيراً."
        ),
        const SizedBox(height: 10),
        _trueFalseRow("1 - Emad likes his job.", "T", "عماد يحب عمله"),
        _trueFalseRow("2 - He is 30 years old.", "F", "عمره 30 سنة"),
        _trueFalseRow("3 - He works in Al-Thorah hospital.", "T", "يعمل في مستشفى الثورة"),
        const SizedBox(height: 8),
        _interactiveText("1 - Is Emad a doctor?", "هل عماد طبيب؟"),
        _answerText("Yes, he is."),
        _interactiveText("2 - Where is he from?", "من أين هو؟"),
        _answerText("He is from Taiz."),
      ],
    ), "5");
  }

  Widget _buildQ2() {
    return _questionContainer("Q2", Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _interactiveText("Choose words from the box to complete the conversation:", "اختر الكلمات من الصندوق لإكمال المحادثة"),
        _boxContainer("my - favourite - colours - like - you"),
        _dialogueRow("A: What ", "colours ", "do ", "you ", "like?", "ماذا تحب من لون؟"),
        _dialogueRow("B: I ", "like ", "red, blue, green.", "", "", "أنا أحب الأحمر والأزرق والأخضر"),
        _dialogueRow("A: What's your ", "favourite ", "colour?", "", "", "ما هو لونك المفضل؟"),
        _dialogueRow("B: ", "My ", "favourite colour is red.", "", "", "لوني المفضل هو الأحمر"),
      ],
    ), "5");
  }

  Widget _buildQ3() {
    return _questionContainer("Q3", Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _interactiveText("Choose letters from the box:", "اختر الحروف من الصندوق"),
        _boxContainer("ee - ea - th - bl - br"),
        const SizedBox(height: 5),
        Wrap(
          spacing: 15, runSpacing: 10,
          children: [
            _wordCompletion("1- fa", "th", "er", "أب"),
            _wordCompletion("2- ", "br", "own", "بني"),
            _wordCompletion("3- t", "ee", "th", "أسنان"),
            _wordCompletion("4- h", "ea", "d", "رأس"),
            _wordCompletion("5- cl", "ea", "n", "نظيف"),
            _wordCompletion("6- ", "bl", "ack", "أسود"),
          ],
        )
      ],
    ), "3");
  }

  Widget _buildQ4() {
    return _questionContainer("Q4", Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _interactiveText("Find the correct word:", "استخرج الكلمة الصحيحة من بين الحروف"),
        const SizedBox(height: 8),
        _wordExtractionRow("1- rdmondaylf", "monday", "الاثنين"),
        _wordExtractionRow("2- dreadm", "read", "يقرأ"),
        _wordExtractionRow("3- msevenrd", "seven", "سبعة"),
        _wordExtractionRow("4- dphonehm", "phone", "هاتف"),
        _wordExtractionRow("5- dbuyiz", "buy", "يشتري"),
        _wordExtractionRow("6- gjjuicef", "juice", "عصير"),
      ],
    ), "3");
  }

  Widget _buildQ5() {
    return _questionContainer("Q5", Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _interactiveText("Re-order the letters and write the words:", "أعد ترتيب الحروف واكتب الكلمات"),
        const SizedBox(height: 10),
        GridView.count(
          shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2, mainAxisSpacing: 10, crossAxisSpacing: 10, childAspectRatio: 2.5,
          children: [
            _imageWordRow(Icons.chair_rounded, "o f s a", "sofa", "كنبة"),
            _imageWordRow(Icons.checkroom_rounded, "s e s d r", "dress", "فستان"),
            _imageWordRow(Icons.directions_run_rounded, "y p a l", "play", "يلعب"),
            _imageWordRow(Icons.menu_book_rounded, "l e s h f", "shelf", "رف"),
          ],
        ),
      ],
    ), "4");
  }

  Widget _buildQ6() {
    return _questionContainer("Q6", Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _interactiveText("Choose the correct word:", "اختر الكلمة الصحيحة"),
        _choiceRow("1 - I like ", "playing", " football.", "[play- plays- playing]", "أنا أحب لعب كرة القدم"),
        _choiceRow("2 - He comes to school ", "at", " seven.", "[in- on- at]", "يأتي للمدرسة الساعة 7"),
        _choiceRow("3 - I ", "don't", " read a book.", "[don't- doesn't- aren't]", "أنا لا أقرأ كتاباً"),
        _choiceRow("4 - ", "Are", " you eating an apple?", "[Is- Am- Are]", "هل تأكل تفاحة؟"),
        _choiceRow("5 - I like ", "some", " dates.", "[a- an- some]", "أنا أحب بعض التمر"),
      ],
    ), "5");
  }

  Widget _buildQ7() {
    return _questionContainer("Q7", Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _interactiveText("Give the past form of the infinitive below:", "أعطِ صيغة الماضي للأفعال التالية"),
        const SizedBox(height: 10),
        Table(
          border: TableBorder.all(color: Colors.black),
          children: [
            TableRow(children: [
              const _CellText("Infinitive (المصدر)", isBold: true),
              _cellHighlightText("visit"), _cellHighlightText("live"), _cellHighlightText("watch"), _cellHighlightText("see"), _cellHighlightText("run"),
            ]),
            TableRow(children: [
              const _CellText("Past (الماضي)", isBold: true),
              _cellHighlightAnswer("visited"), _cellHighlightAnswer("lived"), _cellHighlightAnswer("watched"), _cellHighlightAnswer("saw"), _cellHighlightAnswer("ran"),
            ]),
          ],
        ),
      ],
    ), "5");
  }

  Widget _buildFooter() {
    return Container(
      width: double.infinity, padding: const EdgeInsets.all(10),
      child: const Text("Best of Luck", textAlign: TextAlign.center, 
        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, fontStyle: FontStyle.italic)),
    );
  }

  // --- دوال التصميم المساعدة مع دعم التلوين ---

  Widget _cellHighlightText(String text) => Padding(padding: const EdgeInsets.all(4), child: Center(child: _highlightableText(text, style: const TextStyle(fontSize: 11))));
  Widget _cellHighlightAnswer(String text) => Padding(padding: const EdgeInsets.all(4), child: Center(child: _highlightableText(text, isAnswer: true, style: const TextStyle(fontSize: 11))));

  Widget _questionContainer(String qNum, Widget content, String marks) {
    return Container(
      decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: Colors.black))),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(width: 35, padding: const EdgeInsets.all(5), child: Text(qNum, style: const TextStyle(fontWeight: FontWeight.bold))),
          Container(width: 1.2, color: Colors.black, height: 40), 
          Expanded(child: Container(padding: const EdgeInsets.all(8.0), decoration: const BoxDecoration(border: Border(right: BorderSide(color: Colors.black, width: 1.2))), child: content)),
          Container(width: 30, padding: const EdgeInsets.all(5), alignment: Alignment.center, child: Text(marks, style: const TextStyle(fontSize: 12))),
        ],
      ),
    );
  }

  Widget _interactiveText(String eng, String arb) {
    return InkWell(
      onTap: () => _speak(eng),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _highlightableText(eng, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
          if (arb.isNotEmpty) Text(arb, style: TextStyle(color: Colors.grey.shade400, fontSize: 11)),
        ],
      ),
    );
  }

  Widget _answerText(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8, left: 10),
      child: _highlightableText(text, isAnswer: true),
    );
  }

  Widget _trueFalseRow(String text, String ans, String trans) {
    return Row(
      children: [
        Expanded(child: _interactiveText(text, trans)),
        const Text("( "),
        _highlightableText(ans, isAnswer: true),
        const Text(" )"),
      ],
    );
  }

  Widget _boxContainer(String words) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(6),
      width: double.infinity,
      decoration: BoxDecoration(border: Border.all(color: Colors.black), borderRadius: BorderRadius.circular(10)),
      child: Center(child: _highlightableText(words, style: const TextStyle(fontWeight: FontWeight.w500))),
    );
  }

  Widget _dialogueRow(String p1, String p2, String p3, String p4, String p5, String trans) {
    return InkWell(
      onTap: () => _speak("$p1 $p2 $p3 $p4 $p5"),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            _highlightableText(p1), 
            _highlightableText(p2, isAnswer: true), 
            _highlightableText(p3), 
            _highlightableText(p4), 
            _highlightableText(p5)
          ]),
          Text(trans, style: TextStyle(color: Colors.grey.shade400, fontSize: 10)),
        ],
      ),
    );
  }

  Widget _wordCompletion(String start, String ans, String end, String trans) {
    return Column(
      children: [
        Row(mainAxisSize: MainAxisSize.min, children: [
          _highlightableText(start), 
          _highlightableText(ans, isAnswer: true, style: const TextStyle(decoration: TextDecoration.underline)), 
          _highlightableText(end)
        ]),
        Text(trans, style: TextStyle(color: Colors.grey.shade400, fontSize: 10)),
      ],
    );
  }

  Widget _wordExtractionRow(String mixed, String correct, String trans) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        children: [
          _highlightableText(mixed, style: const TextStyle(fontSize: 13)),
          const Icon(Icons.arrow_right_alt, size: 16),
          _highlightableText(correct, isAnswer: true),
          const SizedBox(width: 10),
          Text(trans, style: TextStyle(color: Colors.grey.shade400, fontSize: 10)),
        ],
      ),
    );
  }

  Widget _imageWordRow(IconData icon, String letters, String correct, String trans) {
    return Row(
      children: [
        Icon(icon, size: 24, color: Colors.blueGrey),
        const SizedBox(width: 5),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _highlightableText(letters, style: const TextStyle(fontSize: 11, letterSpacing: 2)),
              _highlightableText(correct, isAnswer: true, style: const TextStyle(fontSize: 14)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _choiceRow(String text, String ans, String end, String options, String trans) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            _highlightableText(text, style: const TextStyle(fontSize: 13)), 
            _highlightableText(ans, isAnswer: true), 
            _highlightableText(end, style: const TextStyle(fontSize: 13))
          ]),
          Row(children: [
            _highlightableText(options, style: const TextStyle(fontSize: 10, color: Colors.blueGrey)), 
            const SizedBox(width: 10), 
            Text(trans, style: TextStyle(color: Colors.grey.shade400, fontSize: 10))
          ]),
        ],
      ),
    );
  }
}

class _CellText extends StatelessWidget {
  final String text; 
  final bool isBold;
  const _CellText(this.text, {this.isBold = false});
  @override
  Widget build(BuildContext context) => Padding(padding: const EdgeInsets.all(4), child: Text(text, textAlign: TextAlign.center, style: TextStyle(fontSize: 11, fontWeight: isBold ? FontWeight.bold : FontWeight.normal)));
}