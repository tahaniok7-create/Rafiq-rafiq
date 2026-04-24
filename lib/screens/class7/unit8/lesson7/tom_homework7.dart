import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class TomHomework7 extends StatefulWidget {
  const TomHomework7({super.key});

  @override
  State<TomHomework7> createState() => _TomHomework7State();
}

class _TomHomework7State extends State<TomHomework7> {
  final FlutterTts _flutterTts = FlutterTts();
  
  String? _currentlySpokenText;
  int _startOffset = 0;
  int _endOffset = 0;

  // حالة الحلول القسم A (صح وخطأ)
  Map<int, String?> sectionASolutions = {1: null, 2: null, 3: null, 4: null, 5: null};
  final Map<int, String> correctAnswersA = {1: '✓', 2: 'X', 3: '✓', 4: '✓', 5: 'X'};

  // حالة الحلول القسم B (إعادة الترتيب)
  Map<int, String> sectionBSolutions = {1: "", 2: ""};
  final Map<int, String> correctAnswersB = {
    1: "Bill has got Tom's bicycle.",
    2: "Anne had a 7-up."
  };

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.4);
    _flutterTts.setProgressHandler((text, start, end, word) {
      setState(() {
        _currentlySpokenText = text;
        _startOffset = start;
        _endOffset = end;
      });
    });
    _flutterTts.setCompletionHandler(() => setState(() => _currentlySpokenText = null));
  }

  Future<void> _speak(String text) async {
    await _flutterTts.stop();
    await _flutterTts.speak(text);
  }

  // ودجت تلوين النص عند النطق
  Widget _buildHighlightText(String text, bool isSolvedCorrectly) {
    TextStyle baseStyle = TextStyle(
      fontSize: 18, 
      fontWeight: FontWeight.w500,
      color: isSolvedCorrectly ? Colors.green.shade700 : Colors.black87
    );

    if (_currentlySpokenText != text) return Text(text, style: baseStyle);

    return RichText(
      text: TextSpan(
        children: [
          TextSpan(text: text.substring(0, _startOffset), style: baseStyle),
          TextSpan(
            text: text.substring(_startOffset, _endOffset),
            style: baseStyle.copyWith(backgroundColor: Colors.yellow, color: Colors.black),
          ),
          TextSpan(text: text.substring(_endOffset), style: baseStyle),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Workbook Page 81"),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("8.10", style: TextStyle(fontWeight: FontWeight.bold)),
            const Row(
              children: [
                Text("A  ", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                Text("Read and do.", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              ],
            ),
            const Padding(
              padding: EdgeInsets.only(left: 40, bottom: 20),
              child: Text("Yes = ✓      No = X", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),

            _buildSectionAItem(1, "Tom's bicycle was next to the window."),
            _buildSectionAItem(2, "Anne has got Tom's bicycle."),
            _buildSectionAItem(3, "Bill went to the shop."),
            _buildSectionAItem(4, "Bill was thirsty."),
            _buildSectionAItem(5, "Anne had an orange juice."),

            const SizedBox(height: 30),

            const Row(
              children: [
                Text("B  ", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                Text("Re-order and write.", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              ],
            ),
            const Padding(
              padding: EdgeInsets.only(left: 40, bottom: 10),
              child: Text("(Tap the words to see the answer)", style: TextStyle(fontSize: 14, color: Colors.grey)),
            ),
            const SizedBox(height: 10),
            
            _buildSectionBItem(1, "has got    Bill    bicycle.    Tom's"),
            _buildSectionBItem(2, "7-up.    a    had    Anne"),
          ],
        ),
      ),
    );
  }

  // قسم الصح والخطأ المطور
  Widget _buildSectionAItem(int index, String text) {
    String? currentSelection = sectionASolutions[index];
    bool isCorrect = currentSelection == correctAnswersA[index];
    
    // إذا كانت الإجابة خاطئة تظهر X حمراء، إذا صحيحة يظهر ما اختاره الطالب (صح أو خطأ خضراء)
    String displaySymbol = "";
    if (currentSelection != null) {
      displaySymbol = isCorrect ? currentSelection : "X";
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("$index   ", style: const TextStyle(fontSize: 18)),
          Expanded(
            child: GestureDetector(
              onTap: () => _speak(text),
              child: _buildHighlightText(text, currentSelection != null && isCorrect),
            ),
          ),
          GestureDetector(
            onTap: () {
              setState(() {
                if (sectionASolutions[index] == null) {
                  sectionASolutions[index] = '✓';
                } else if (sectionASolutions[index] == '✓') {
                  sectionASolutions[index] = 'X';
                } else {
                  sectionASolutions[index] = null;
                }
              });
            },
            child: Container(
              width: 45,
              height: 45,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(8),
                color: currentSelection != null 
                    ? (isCorrect ? Colors.green.shade50 : Colors.red.shade50) 
                    : Colors.transparent,
              ),
              child: Center(
                child: Text(
                  displaySymbol,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: isCorrect ? Colors.green : Colors.red,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // قسم إعادة الترتيب المطور
  Widget _buildSectionBItem(int index, String scrambled) {
    String currentText = sectionBSolutions[index] ?? "";
    TextEditingController controller = TextEditingController(text: currentText);
    
    controller.selection = TextSelection.fromPosition(
      TextPosition(offset: controller.text.length),
    );

    bool isFullMatch = currentText.trim().toLowerCase() == 
                       (correctAnswersB[index]?.toLowerCase() ?? "");
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text("$index   ", style: const TextStyle(fontSize: 18)),
            Expanded(
              child: GestureDetector(
                onTap: () {
                  // إظهار الإجابة الصحيحة عند النقر على النص المبعثر
                  setState(() {
                    sectionBSolutions[index] = correctAnswersB[index] ?? "";
                  });
                  _speak(correctAnswersB[index] ?? "");
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 5),
                  child: Text(scrambled, 
                    style: const TextStyle(
                      fontSize: 18, 
                      color: Colors.blueGrey, 
                      fontStyle: FontStyle.italic
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.only(left: 30, right: 10),
          child: TextField(
            controller: controller,
            onChanged: (val) {
              setState(() {
                sectionBSolutions[index] = val;
              });
              if (val.trim().toLowerCase() == (correctAnswersB[index]?.toLowerCase() ?? "")) {
                _speak(correctAnswersB[index]!);
              }
            },
            style: TextStyle(
              fontSize: 18,
              color: isFullMatch ? Colors.green : Colors.black,
              fontWeight: isFullMatch ? FontWeight.bold : FontWeight.normal,
            ),
            decoration: InputDecoration(
              hintText: "Write the correct sentence...",
              suffixIcon: isFullMatch ? const Icon(Icons.check_circle, color: Colors.green) : null,
              enabledBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: isFullMatch ? Colors.green : Colors.grey),
              ),
            ),
          ),
        ),
        const SizedBox(height: 25),
      ],
    );
  }

  @override
  void dispose() {
    _flutterTts.stop();
    super.dispose();
  }
}