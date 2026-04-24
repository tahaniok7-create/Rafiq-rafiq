import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class Homework2Job extends StatefulWidget {
  const Homework2Job({super.key});

  @override
  State<Homework2Job> createState() => _Homework2JobState();
}

class _Homework2JobState extends State<Homework2Job> {
  final FlutterTts _flutterTts = FlutterTts();

  String? _currentlyReadingText;
  int? _startOffset;
  int? _endOffset;

  final List<Map<String, String>> _sectionAData = [
    {"en": "architect", "ar": "مهندس معماري"},
    {"en": "engineer", "ar": "مهندس"},
    {"en": "dentist", "ar": "طبيب أسنان"},
    {"en": "doctor", "ar": "طبيب"},
  ];
  late List<TextEditingController> _controllersA;

  final List<Map<String, String>> _sectionBData = [
    {"tools": "nails, a hammer, wood", "arTools": "مسامير، مطرقة، خشب", "answer": "carpenter", "arAnswer": "نجار"},
    {"tools": "flour, water", "arTools": "دقيق، ماء", "answer": "baker", "arAnswer": "خباز"},
    {"tools": "food, a plane, a uniform", "arTools": "طعام، طائرة، زي رسمي", "answer": "flight attendant", "arAnswer": "مضيف طيران"},
    {"tools": "a ladder, brushes", "arTools": "سلم، فرشاة طلاء", "answer": "painter", "arAnswer": "رسام/دهان"},
    {"tools": "a boat", "arTools": "قارب", "answer": "fisherman", "arAnswer": "صياد"},
    {"tools": "books, a board, a classroom", "arTools": "كتب، سبورة، فصل دراسي", "answer": "teacher", "arAnswer": "مدرس"},
  ];

  late List<TextEditingController> _controllersB;
  final List<bool?> _resultsB = List.generate(6, (_) => null);

  @override
  void initState() {
    super.initState();
    _setupTts();
    _controllersA = List.generate(_sectionAData.length, (i) => TextEditingController(text: _sectionAData[i]['en']));
    _controllersB = List.generate(_sectionBData.length, (i) => TextEditingController(text: _sectionBData[i]['answer']));
  }

  Future<void> _setupTts() async {
    await _flutterTts.setLanguage("en-US");
    await _flutterTts.setSpeechRate(0.4);
    _flutterTts.setProgressHandler((String text, int start, int end, String word) {
      setState(() { _startOffset = start; _endOffset = end; });
    });
    _flutterTts.setCompletionHandler(() {
      setState(() { _currentlyReadingText = null; _startOffset = null; _endOffset = null; });
    });
  }

  Future<void> _speak(String text) async {
    if (_currentlyReadingText == text) {
      await _flutterTts.stop();
      setState(() => _currentlyReadingText = null);
    } else {
      setState(() { _currentlyReadingText = text; _startOffset = 0; _endOffset = 0; });
      await _flutterTts.speak(text);
    }
  }

  Widget _buildHighlightableText(String text, {double fontSize = 14, Color defaultColor = Colors.black87}) {
    if (_currentlyReadingText != text || _startOffset == null || _endOffset == null) {
      return Text(text, style: TextStyle(fontSize: fontSize, color: defaultColor));
    }
    return RichText(
      text: TextSpan(
        style: TextStyle(fontSize: fontSize, color: defaultColor, fontFamily: 'Roboto'),
        children: [
          TextSpan(text: text.substring(0, _startOffset)),
          TextSpan(
            text: text.substring(_startOffset!, _endOffset),
            style: const TextStyle(backgroundColor: Colors.yellow, color: Colors.red, fontWeight: FontWeight.bold),
          ),
          TextSpan(text: text.substring(_endOffset!)),
        ],
      ),
    );
  }

  void _checkAnswersB() {
    setState(() {
      for (int i = 0; i < _sectionBData.length; i++) {
        _resultsB[i] = _controllersB[i].text.trim().toLowerCase() == _sectionBData[i]['answer'];
      }
    });
  }

  @override
  void dispose() {
    for (var c in _controllersA) {c.dispose();}
    for (var c in _controllersB) {c.dispose();}
    _flutterTts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Homework: Jobs", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.blueAccent,
        centerTitle: true,
        toolbarHeight: 45, // تقليل ارتفاع البار العلوي
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0), // تقليل البادينج العمودي
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader("A", "Read and write. - اقرأ واكتب"),
            _buildClickableHeader("What are their jobs? - ما هي وظائفهم؟"),
            const SizedBox(height: 5), // تقليل المسافة
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, 
                childAspectRatio: 2.8, // تضييق المساحة الرأسية للعناصر
                crossAxisSpacing: 8, 
                mainAxisSpacing: 0, // إلغاء المسافة الرئيسية بين الأسطر في الجريد
              ),
              itemCount: _sectionAData.length,
              itemBuilder: (context, index) => _buildInputLineWithTranslation(
                index + 1, _controllersA[index], _sectionAData[index]['ar']!
              ),
            ),

            const Divider(height: 20, thickness: 1), // تقليل ارتفاع الفاصل

            _buildHeader("B", "Who needs these? - من يحتاج هذه الأشياء؟"),
            const SizedBox(height: 5), // تقليل المسافة
            ...List.generate(_sectionBData.length, (index) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 4.0), // تقليل المسافة بين أسطر السؤال الثاني
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("${index + 1}. ", style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.blueAccent)),
                    Expanded(
                      child: InkWell(
                        onTap: () => _speak(_sectionBData[index]['tools']!),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildHighlightableText(_sectionBData[index]['tools']!),
                            Text(_sectionBData[index]['arTools']!, 
                                style: const TextStyle(fontSize: 11, color: Colors.black26, fontStyle: FontStyle.italic)),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Column(
                      children: [
                        _buildAnswerBox(index),
                        Text(_sectionBData[index]['arAnswer']!, 
                            style: const TextStyle(fontSize: 10, color: Colors.blueGrey, fontWeight: FontWeight.w300)),
                      ],
                    ),
                  ],
                ),
              );
            }),
            
            const SizedBox(height: 15),
            Center(
              child: ElevatedButton.icon(
                onPressed: _checkAnswersB,
                icon: const Icon(Icons.fact_check, size: 18),
                label: const Text("Verify My Answers"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green, 
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 10),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInputLineWithTranslation(int num, TextEditingController controller, String arTranslation) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min, // جعل العمود يأخذ أقل مساحة ممكنة
      children: [
        Row(
          children: [
            Text("$num. ", style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.blueAccent, fontSize: 13)),
            Expanded(
              child: SizedBox(
                height: 25, // تقليل ارتفاع حقل الإدخال
                child: TextField(
                  controller: controller,
                  onTap: () => _speak(controller.text),
                  style: const TextStyle(color: Colors.blue, fontWeight: FontWeight.bold, fontSize: 12),
                  decoration: const InputDecoration(isDense: true, contentPadding: EdgeInsets.symmetric(vertical: 5)),
                ),
              ),
            ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.only(left: 18, top: 0),
          child: Text(arTranslation, style: const TextStyle(fontSize: 10, color: Colors.black26)),
        ),
      ],
    );
  }

  Widget _buildAnswerBox(int index) {
    return SizedBox(
      width: 110, // تقليل عرض الصندوق
      height: 32, // تقليل ارتفاع الصندوق
      child: TextField(
        controller: _controllersB[index],
        onTap: () => _speak(_controllersB[index].text),
        textAlign: TextAlign.center,
        style: const TextStyle(color: Colors.blue, fontWeight: FontWeight.bold, fontSize: 12),
        decoration: InputDecoration(
          isDense: true,
          filled: true,
          fillColor: _resultsB[index] == null 
              ? Colors.grey[50] 
              : (_resultsB[index]! ? Colors.green[50] : Colors.red[50]),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide.none),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: Colors.grey.shade200),
          ),
          contentPadding: EdgeInsets.zero,
        ),
      ),
    );
  }

  Widget _buildHeader(String letter, String title) {
    return Row(
      children: [
        CircleAvatar(
          radius: 12, // تصغير حجم الدائرة
          backgroundColor: Colors.blueAccent,
          child: Text(letter, style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
        ),
        const SizedBox(width: 8),
        Expanded(child: InkWell(
          onTap: () => _speak(title),
          child: _buildHighlightableText(title, fontSize: 14, defaultColor: Colors.blueAccent),
        )),
      ],
    );
  }

  Widget _buildClickableHeader(String text) {
    return InkWell(
      onTap: () => _speak(text),
      child: Padding(
        padding: const EdgeInsets.only(left: 32, top: 2),
        child: _buildHighlightableText(text, fontSize: 12, defaultColor: Colors.black45),
      ),
    );
  }
}