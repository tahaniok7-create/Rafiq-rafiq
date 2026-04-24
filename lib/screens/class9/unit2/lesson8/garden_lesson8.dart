import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class GardenLesson8 extends StatefulWidget {
  const GardenLesson8({super.key});

  @override
  State<GardenLesson8> createState() => _GardenLesson8State();
}

class _GardenLesson8State extends State<GardenLesson8> {
  final FlutterTts _tts = FlutterTts();
  bool _isPlaying = false;
  String? _currentlyReading;
  int _currentWordStart = 0;
  int _currentWordEnd = 0;

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    _tts.setLanguage("en-US");
    _tts.setSpeechRate(0.4); 

    // معالج تتبع الكلمات أثناء النطق للتلوين
    _tts.setProgressHandler((String text, int start, int end, String word) {
      setState(() {
        _currentWordStart = start;
        _currentWordEnd = end;
      });
    });

    // إعادة الحالة عند انتهاء القراءة
    _tts.setCompletionHandler(() {
      setState(() {
        _isPlaying = false;
        _currentlyReading = null;
        _currentWordStart = 0;
        _currentWordEnd = 0;
      });
    });
  }

  // دالة القراءة - تقوم بنطق النص بالكامل
  Future<void> _speak(String text) async {
    if (_isPlaying && _currentlyReading == text) {
      await _tts.stop();
      setState(() {
        _isPlaying = false;
        _currentlyReading = null;
      });
    } else {
      setState(() {
        _isPlaying = true;
        _currentlyReading = text;
        _currentWordStart = 0;
        _currentWordEnd = 0;
      });
      await _tts.speak(text);
    }
  }

  @override
  void dispose() {
    _tts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAF8),
      appBar: AppBar(
        title: const Text('Planning a Garden', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.green[700],
        foregroundColor: Colors.white,
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 10.0),
        child: Column(
          children: [
            // العنوان الرئيسي - ينطق عند النقر
            GestureDetector(
              onTap: () => _speak("Planning a garden"),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 15),
                decoration: BoxDecoration(
                  color: const Color(0xFF2E7D32),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                  child: RichText(
                    text: TextSpan(
                      children: _highlightTextPerWord("Planning a garden", isHeader: true),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 15),
            
            _buildParagraph(
                "Aisha and her friends wanted to have a garden. Aisha's father gave them this piece of land. The girls are going to grow vegetables and flowers. First, they are going to read about gardening.",
                "عائشة وصديقاتها أردن الحصول على حديقة. أعطاهن والد عائشة هذه القطعة من الأرض. الفتيات سيقمن بزراعة الخضروات والزهور. أولاً، سيقرأن عن البستنة."),
            
            _buildParagraph(
                "What do they need ? \n What are they going to do first ?", ""),
            
            const SizedBox(height: 15),
            
            // شريط العنوان الفرعي
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: [Colors.green[400]!, Colors.green[600]!]),
                borderRadius: BorderRadius.circular(15),
              ),
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: const Center(
                child: Text(
                  "Gardening",
                  style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold, letterSpacing: 2),
                ),
              ),
            ),
            
            const SizedBox(height: 15),
            
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // عمود الأدوات
                Expanded(
                  flex: 2,
                  child: Column(
                    children: [
                      const Text(
                        "THE TOOLS\nYOU NEED",
                        textAlign: TextAlign.center,
                        style: TextStyle(fontWeight: FontWeight.w900, fontSize: 13, color: Colors.black54),
                      ),
                      const SizedBox(height: 10),
                      _buildToolIcon("🔱", "Fork", hasLongHandle: true),
                      _buildToolIcon("⛏️", "Spade", hasLongHandle: true),
                      _buildToolIcon("🪓", "Hoe", hasLongHandle: true),
                      _buildToolIcon("➰", "Hose"),
                      _buildToolIcon("🚿", "Watering can"),
                    ],
                  ),
                ),
                
                // خط فاصل جمالي
                Container(
                  width: 1.5,
                  height: 750,
                  margin: const EdgeInsets.symmetric(horizontal: 8),
                  color: Colors.green[100],
                ),
                
                // عمود الخطوات المرقمة
                Expanded(
                  flex: 3,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Center(
                        child: Text(
                          "What to do",
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.green),
                        ),
                      ),
                      const SizedBox(height: 10),
                      _buildStep(1, "First, dig the soil to break it up. You can do this with a spade or a fork. This is hard work!", "أولاً، احفر التربة لتفتيتها. يمكنك فعل ذلك باستخدام مجرفة أو شوكة. هذا عمل شاق!"),
                      _buildStep(2, "Next, give the soil some food to make your plants grow well. You can buy artificial fertilizer; or maybe you can get natural fertilizer from a farm. It is called manure. You can dig the fertilizer into the soil, or put it on top.", "بعد ذلك، أعطِ التربة بعض الغذاء لتنمو نباتاتك بشكل جيد. يمكنك شراء سماد صناعي؛ أو ربما يمكنك الحصول على سماد طبيعي من المزرعة. ويسمى السماد العضوي. يمكنك حفر السماد في التربة، أو وضعه في الأعلى."),
                      _buildStep(3, "Now you can plant your seeds. Give them plenty of water, but use a watering can. A hose will wash the seeds away.", "الآن يمكنك زراعة بذورك. امنحها الكثير من الماء، ولكن استخدم مرشة الماء. الخرطوم سوف يجرف البذور بعيداً."),
                      _buildStep(4, "When the young plants appear, they need a lot of water. Water them in the evening when the sun is not very hot.", "عندما تظهر النباتات الصغيرة، فإنها تحتاج إلى الكثير من الماء. اسقِها في المساء عندما لا تكون الشمس حارة جداً."),
                      _buildStep(5, "Weeds will also grow in your garden and they will kill your plants. Use a hoe to get rid of weeds.", "ستنمو الأعشاب الضارة أيضاً في حديقتك وسوف تقتل نباتاتك. استخدم الفأس للتخلص من الأعشاب الضارة."),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // بناء الفقرات النصية
  Widget _buildParagraph(String eng, String arb) {
    return GestureDetector(
      onTap: () => _speak(eng), 
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(8),
        color: _currentlyReading == eng ? Colors.green.withOpacity(0.05) : Colors.transparent,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            RichText(
              text: TextSpan(
                style: const TextStyle(color: Colors.black, fontSize: 18, height: 1.5),
                children: _highlightTextPerWord(eng),
              ),
            ),
            if (arb.isNotEmpty) ...[
              const SizedBox(height: 4),
              Text(arb, style: TextStyle(color: Colors.grey[500], fontSize: 14)),
            ]
          ],
        ),
      ),
    );
  }

  // بناء خطوات العمل
  Widget _buildStep(int num, String eng, String arb) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: GestureDetector(
        onTap: () => _speak(eng), 
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 10,
              backgroundColor: _currentlyReading == eng ? Colors.blue : Colors.green[400],
              child: Text("$num", style: const TextStyle(color: Colors.white, fontSize: 10)),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RichText(
                    text: TextSpan(
                      style: const TextStyle(color: Colors.black, fontSize: 15, height: 1.4),
                      children: _highlightTextPerWord(eng),
                    ),
                  ),
                  Text(arb, style: TextStyle(color: Colors.grey[500], fontSize: 12, fontStyle: FontStyle.italic)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // أيقونات الأدوات
  Widget _buildToolIcon(String emoji, String name, {bool hasLongHandle = false}) {
    bool isBeingRead = _currentlyReading == name;
    return GestureDetector(
      onTap: () => _speak(name),
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 5),
        padding: const EdgeInsets.all(8),
        width: 80,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: isBeingRead ? Colors.blue : Colors.grey[200]!),
        ),
        child: Column(
          children: [
            Text(emoji, style: const TextStyle(fontSize: 40, height: 1)),
            if (hasLongHandle)
              Container(
                width: 4,
                height: 30,
                decoration: BoxDecoration(color: Colors.brown[300], borderRadius: BorderRadius.circular(2)),
              ),
            const SizedBox(height: 5),
            Text(name, textAlign: TextAlign.center, 
                 style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: isBeingRead ? Colors.blue : Colors.black)),
          ],
        ),
      ),
    );
  }

  // دالة تحويل النص إلى قائمة كلمات ملونة حسب حالة القراءة
  List<InlineSpan> _highlightTextPerWord(String fullText, {bool isHeader = false}) {
    final List<String> verbs = [
      'wanted', 'gave', 'grow', 'read', 'dig', 'break', 'give', 'make',
      'buy', 'get', 'called', 'plant', 'use', 'wash', 'appear', 'need', 'kill', 'rid'
    ];

    List<InlineSpan> spans = [];
    bool isParaActive = _currentlyReading == fullText;
    List<String> words = fullText.split(' ');
    int charOffset = 0;

    for (int i = 0; i < words.length; i++) {
      String word = words[i];
      String cleanWord = word.toLowerCase().replaceAll(RegExp(r'[.,;?!]'), '');
      
      // تحديد إذا كانت الكلمة الحالية هي التي تنطق الآن
      bool isWordBeingSpoken = isParaActive &&
          charOffset >= _currentWordStart &&
          charOffset < _currentWordEnd;

      spans.add(
        WidgetSpan(
          alignment: PlaceholderAlignment.baseline,
          baseline: TextBaseline.alphabetic,
          child: GestureDetector(
            onTap: () => _speak(fullText), // ينطق النص بالكامل عند النقر على أي كلمة
            child: Text(
              '$word ',
              style: TextStyle(
                fontSize: isHeader ? 24 : 18,
                color: isWordBeingSpoken
                    ? (isHeader ? Colors.yellow : Colors.blue) 
                    : (verbs.contains(cleanWord) ? const Color(0xFFD32F2F) : (isHeader ? Colors.white : Colors.black)),
                fontWeight: (isWordBeingSpoken || verbs.contains(cleanWord) || isHeader)
                    ? FontWeight.bold
                    : FontWeight.normal,
                backgroundColor: isWordBeingSpoken && !isHeader ? Colors.blue.withOpacity(0.1) : null,
              ),
            ),
          ),
        ),
      );
      charOffset += word.length + 1; // زيادة الإزاحة (طول الكلمة + مسافة)
    }
    return spans;
  }
}