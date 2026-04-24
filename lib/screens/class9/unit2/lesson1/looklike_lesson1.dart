import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class LookLikeLesson1 extends StatefulWidget {
  const LookLikeLesson1({super.key});

  @override
  State<LookLikeLesson1> createState() => _LookLikeLesson1State();
}

class _LookLikeLesson1State extends State<LookLikeLesson1> {
  final FlutterTts _flutterTts = FlutterTts();
  int _currentReadingIndex = -1;
  int? _startOffset;
  int? _endOffset;

  // قائمة الأفعال لتلوينها بالأحمر (Verbs)
  final List<String> _verbs = [
    "is", "weighs", "has", "are", "wearing", "look", "does", "weigh"
  ];

  // --- البيانات المستخرجة من الدرس ---
  final String _introText = "He is tall and slim. He is 1 metre 87 centimetres tall and weighs 79 kilos. He has short dark hair. His eyes are brown. He is wearing a blue shirt, black trousers and white shoes.";
  final String _introAr = "هو طويل ونحيف. طوله 1.87 سم ويزن 79 كيلو. لديه شعر داكن قصير. عيناه بنيتان. يرتدي قميصاً أزرق وبنطالاً أسود وحذاءً أبيض.";

  final List<Map<String, String>> _characters = [
    {"en": "short and slim\n1 metre 49\n40 kilos", "ar": "قصيرة ونحيفة\n1 متر 49\n40 كيلو"},
    {"en": "tall and a bit fat\n1 metre 88\n90 kilos", "ar": "طويل وسمين قليلاً\n1 متر 88\n90 كيلو"},
    {"en": "long fair hair\n1 metre 50\n46 kilos", "ar": "شعر أشقر طويل\n1 متر 50\n46 كيلو"},
  ];

  @override
  void initState() {
    super.initState();
    _setupTts();
  }

  void _setupTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.45);
    _flutterTts.setProgressHandler((text, start, end, word) {
      setState(() {
        _startOffset = start;
        _endOffset = end;
      });
    });
    _flutterTts.setCompletionHandler(() => _resetState());
  }

  void _resetState() {
    setState(() {
      _currentReadingIndex = -1;
      _startOffset = null;
      _endOffset = null;
    });
  }

  Future<void> _toggleSpeech(String text, int index) async {
    if (_currentReadingIndex == index) {
      await _flutterTts.stop();
      _resetState();
    } else {
      await _flutterTts.stop();
      setState(() => _currentReadingIndex = index);
      await _flutterTts.speak(text);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Unit 2: What do they look like?", style: TextStyle(color: Colors.white, fontSize: 18)),
        backgroundColor: Colors.teal[700],
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ترويسة الصفحة
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(color: Colors.teal[100], borderRadius: BorderRadius.circular(4)),
                  child: const Text("Unit 2", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.teal)),
                ),
                const Text("Read, talk and write.", style: TextStyle(color: Colors.grey, fontSize: 14)),
              ],
            ),
            const SizedBox(height: 15),
            const Center(
              child: Text("What do they look like?", 
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.black87)),
            ),
            const SizedBox(height: 25),

            // النص التعريفي الأساسي
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 3,
                  child: _buildSmartText(_introText, _introAr, 100),
                ),
                const SizedBox(width: 15),
                Expanded(
                  flex: 1,
                  child: Column(
                    children: [
                      Icon(Icons.straighten, size: 40, color: Colors.red[300]),
                      const Text("Height", style: TextStyle(fontSize: 10)),
                      const SizedBox(height: 20),
                      Icon(Icons.monitor_weight_outlined, size: 40, color: Colors.blue[300]),
                      const Text("Weight", style: TextStyle(fontSize: 10)),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 40),

            // عرض الشخصيات الثلاث
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: List.generate(_characters.length, (index) {
                return _buildCharacterColumn(
                  (index + 1).toString(),
                  _characters[index]['en']!,
                  _characters[index]['ar']!,
                  index,
                );
              }),
            ),

            const SizedBox(height: 40),

            // صندوق الأسئلة (المربع الأصفر)
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.yellow[50],
                border: Border.all(color: Colors.yellow[200]!),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                children: [
                  _buildQuestionRow("How tall is he/she?", "Is his/her hair long or short?", 10, 11),
                  const Divider(color: Colors.yellow),
                  _buildQuestionRow("How much does he/she weigh?", "What colour are his/her eyes?", 12, 13),
                  const Divider(color: Colors.yellow),
                  _buildQuestionRow("What colour is his/her hair?", "What is he/she wearing?", 14, 15),
                ],
              ),
            ),

            const SizedBox(height: 25),
            Center(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                decoration: BoxDecoration(
                  color: Colors.orange[50],
                  border: Border.all(color: Colors.orange[200]!),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text("What do you look like?", 
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.orange)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // دالة بناء النص مع منطق التلوين والترجمة
  Widget _buildSmartText(String text, String translation, int index, {TextStyle? style}) {
    bool isReading = _currentReadingIndex == index;
    TextStyle baseStyle = style ?? const TextStyle(fontSize: 15, height: 1.6, color: Colors.black87);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InkWell(
          onTap: () => _toggleSpeech(text, index),
          child: RichText(
            text: TextSpan(
              style: baseStyle,
              children: isReading && _startOffset != null && _endOffset != null
                  ? _buildReadingSpans(text, baseStyle)
                  : _buildVerbHighlightSpans(text, baseStyle),
            ),
          ),
        ),
        if (translation.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 4), // تم تصحيح الخطأ هنا
            child: Text(translation, 
              style: TextStyle(fontSize: 12, color: Colors.black.withOpacity(0.15), fontStyle: FontStyle.italic)),
          ),
      ],
    );
  }

  // تلوين الكلمة الجاري قراءتها
  List<TextSpan> _buildReadingSpans(String text, TextStyle baseStyle) {
    // التأكد من أن الأوفست لا يتجاوز طول النص
    int safeStart = _startOffset!.clamp(0, text.length);
    int safeEnd = _endOffset!.clamp(0, text.length);

    return [
      TextSpan(text: text.substring(0, safeStart)),
      TextSpan(
        text: text.substring(safeStart, safeEnd),
        style: baseStyle.copyWith(backgroundColor: Colors.yellow, color: Colors.red, fontWeight: FontWeight.bold),
      ),
      TextSpan(text: text.substring(safeEnd)),
    ];
  }

  // تلوين الأفعال بالأحمر
  List<TextSpan> _buildVerbHighlightSpans(String text, TextStyle baseStyle) {
    List<TextSpan> spans = [];
    List<String> words = text.split(' ');
    for (var word in words) {
      String cleanWord = word.replaceAll(RegExp(r'[.,!?]'), '').toLowerCase();
      bool isVerb = _verbs.contains(cleanWord);
      spans.add(TextSpan(
        text: "$word ",
        style: baseStyle.copyWith(
          color: isVerb ? Colors.red : baseStyle.color,
          fontWeight: isVerb ? FontWeight.bold : FontWeight.normal,
        ),
      ));
    }
    return spans;
  }

  // بناء عمود الشخصية المصور
  Widget _buildCharacterColumn(String num, String en, String ar, int index) {
    return Expanded(
      child: Column(
        children: [
          CircleAvatar(
            radius: 25,
            backgroundColor: Colors.grey[100],
            child: Icon(Icons.person, color: Colors.teal[200], size: 35),
          ),
          const SizedBox(height: 5),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            color: Colors.pink[400],
            child: Text(num, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          ),
          const SizedBox(height: 8),
          _buildSmartText(en, ar, index, style: const TextStyle(fontSize: 13, height: 1.3, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  // بناء صفوف الأسئلة
  Widget _buildQuestionRow(String q1, String q2, int id1, int id2) {
    return Row(
      children: [
        Expanded(child: _buildSmartText(q1, "", id1, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold))),
        const SizedBox(width: 10),
        Expanded(child: _buildSmartText(q2, "", id2, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold))),
      ],
    );
  }

  @override
  void dispose() {
    _flutterTts.stop();
    super.dispose();
  }
}