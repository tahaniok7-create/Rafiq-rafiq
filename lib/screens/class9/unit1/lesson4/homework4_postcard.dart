import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class Homework4Postcard extends StatefulWidget {
  const Homework4Postcard({super.key});

  @override
  State<Homework4Postcard> createState() => _Homework4PostcardState();
}

class _Homework4PostcardState extends State<Homework4Postcard> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final FlutterTts _flutterTts = FlutterTts();
  int _currentReadingIndex = -1;
  
  int? _startOffset;
  int? _endOffset;

  // --- البيانات المحدثة مع الترجمة ---
  final String _mrsWhiteStory = "Mrs White went shopping yesterday morning. She didn't have any money, so first she went to get some. Her little girl, Jane, is four years old today, so she wanted to buy her a birthday present. She looked at lots of toys, but she didn't like them. She was thirsty, so she had a cup of coffee. She needed food for Jane's party. First she bought some eggs and some tomatoes to make sandwiches. Then she bought some bread and some lovely cakes. After that she started to look for a present again and she found a big book and some paints. Then she went home.";
  final String _mrsWhiteStoryAr = "ذهبت السيدة وايت للتسوق صباح أمس. لم يكن لديها أي مال، لذا ذهبت أولاً للحصول على البعض. ابنتها الصغيرة جين تبلغ من العمر أربع سنوات اليوم، لذا أرادت شراء هدية عيد ميلاد لها. نظرت إلى الكثير من الألعاب، لكنها لم تعجبها. كانت عطشى، فتناولت فنجانًا من القهوة. كانت بحاجة إلى طعام لحفلة جين. أولاً اشترت بعض البيض وبعض الطماطم لعمل الشطائر. ثم اشترت بعض الخبز وبعض الكعك الجميل. بعد ذلك بدأت في البحث عن هدية مرة أخرى ووجدت كتابًا كبيرًا وبعض الأصباغ. ثم عادت للمنزل..";

  final List<String> _orderedPlaces = ["Bank", "Toy Shop", "Restaurant/Café", "Supermarket/Market", "Bookshop", "Home"];
  
  final List<Map<String, dynamic>> _amnaPostcardLogic = [
    {"q": "There were lots of birds on the lake.", "qAr": "كان هناك الكثير من الطيور في البحيرة.", "isTrue": true, "correction": ""},
    {"q": "Amna went to a restaurant to buy some cakes for the birds.", "qAr": "ذهبت آمنة إلى مطعم لشراء بعض الكعك للطيور.", "isTrue": false, "correction": "She went to a supermarket/shop."},
    {"q": "They didn't feed the birds.", "qAr": "هم لم يطعموا الطيور.", "isTrue": false, "correction": "They fed the birds."},
    {"q": "They went in a boat on the lake.", "qAr": "ذهبوا في قارب في البحيرة.", "isTrue": true, "correction": ""},
    {"q": "They sat on the ground.", "qAr": "جلسوا على الأرض.", "isTrue": true, "correction": ""},
  ];

  final String _sequencedStory = "First, Asma and Fuad went shopping. Next, they bought some meat and vegetables. After that, they made a salad. Then, the family sat down and ate their dinner.";
  final String _sequencedStoryAr = "أولاً، ذهبت أسماء وفؤاد للتسوق. بعد ذلك، اشتروا بعض اللحم والخضروات...";

  final List<Map<String, String>> _joinedSentencesData = [
    {"en": "Mrs White was thirsty, so she had a cup of coffee.", "ar": "كانت السيدة وايت عطشى، لذا تناولت فنجانًا من القهوة."},
    {"en": "He wanted to buy a present, but he didn't have any money.", "ar": "أراد شراء هدية، لكن لم يكن لديه أي مال."},
    {"en": "Would you like a cup of tea or would you like a cup of coffee?", "ar": "هل تود فنجانًا من الشاي أم تود فنجانًا من القهوة؟"},
    {"en": "She had two eggs and some cheese for breakfast.", "ar": "تناولت بيضتين وبعض الجبن على الإفطار."}
  ];

  final List<String> _verbsToHighlight = ["went", "have", "get", "wanted", "buy", "looked", "like", "was", "had", "needed", "bought", "make", "started", "look", "found", "ate", "made", "sat"];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _setupTts();
  }

  Future<void> _setupTts() async {
    await _flutterTts.setLanguage("en-US");
    await _flutterTts.setSpeechRate(0.45);
    
    _flutterTts.setProgressHandler((text, start, end, word) {
      setState(() {
        _startOffset = start;
        _endOffset = end;
      });
    });

    _flutterTts.setCompletionHandler(() => _resetTts());
    _flutterTts.setErrorHandler((msg) => _resetTts());
  }

  void _resetTts() {
    setState(() {
      _currentReadingIndex = -1;
      _startOffset = null;
      _endOffset = null;
    });
  }

  // دالة التحكم الذكي: تشغيل أو إيقاف
  Future<void> _toggleSpeech(String text, int index) async {
    if (_currentReadingIndex == index) {
      await _flutterTts.stop();
      _resetTts();
    } else {
      await _flutterTts.stop();
      setState(() => _currentReadingIndex = index);
      await _flutterTts.speak(text);
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    _flutterTts.stop();
    super.dispose();
  }

  // --- دالة النص الذكي (حل مشكلة الخطأ وتلوين الكلمات) ---
  Widget _buildSmartText(String text, String translation, int index, {TextStyle? customStyle}) {
    bool isReadingThis = _currentReadingIndex == index;
    TextStyle baseStyle = customStyle ?? const TextStyle(fontSize: 16, height: 1.6, color: Colors.black87);

    Widget textWidget;
    // التأكد من أن الإزاحة (Offset) لا تتجاوز طول النص الفعلي لتجنب الخطأ
    if (isReadingThis && _startOffset != null && _endOffset != null && _endOffset! <= text.length) {
      textWidget = RichText(
        text: TextSpan(
          style: baseStyle,
          children: [
            TextSpan(text: text.substring(0, _startOffset)),
            TextSpan(
              text: text.substring(_startOffset!, _endOffset),
              style: baseStyle.copyWith(backgroundColor: Colors.yellow, color: Colors.red, fontWeight: FontWeight.bold),
            ),
            TextSpan(text: text.substring(_endOffset!)),
          ],
        ),
      );
    } else {
      textWidget = RichText(
        text: TextSpan(
          style: baseStyle,
          children: _buildVerbSpans(text, baseStyle),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InkWell(
          onTap: () => _toggleSpeech(text, index),
          child: textWidget,
        ),
        if (translation.isNotEmpty)
          Text(translation, style: const TextStyle(fontSize: 13, color: Colors.black38, fontStyle: FontStyle.italic)),
      ],
    );
  }

  List<TextSpan> _buildVerbSpans(String text, TextStyle baseStyle) {
    List<TextSpan> spans = [];
    List<String> words = text.split(' ');
    for (int i = 0; i < words.length; i++) {
      String cleanWord = words[i].replaceAll(RegExp(r'[.,!?;]'), '').toLowerCase();
      bool isVerb = _verbsToHighlight.contains(cleanWord);
      spans.add(TextSpan(
        text: words[i] + (i == words.length - 1 ? "" : " "),
        style: baseStyle.copyWith(
          color: isVerb ? Colors.red : baseStyle.color,
          fontWeight: isVerb ? FontWeight.bold : baseStyle.fontWeight,
        ),
      ));
    }
    return spans;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Unit 1 - Homework (Postcard)"),
        backgroundColor: Colors.deepPurple,
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.yellow,
          tabs: const [
            Tab(text: "Page 11", icon: Icon(Icons.menu_book)),
            Tab(text: "Page 12", icon: Icon(Icons.edit_note)),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [_buildPage11(), _buildPage12()],
      ),
    );
  }

  Widget _buildPage11() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionHeader("B", "Read and answer the questions.", 110),
          _whiteCard(_mrsWhiteStory, _mrsWhiteStoryAr, 111),
          const SizedBox(height: 20),
          _sectionHeader("1", "Where did Mrs White go? (Correct Order)", 112),
          _buildPlacesGrid(),
          const SizedBox(height: 20),
          _sectionHeader("2", "What do these words look back to?", 113),
          _buildPronounLogic(),
          const Divider(height: 40, thickness: 2),
          _sectionHeader("A", "Read Amna's postcard. Tick (✔) or (✘).", 114),
          ..._amnaPostcardLogic.map((item) => _buildTrueFalseItem(item)),
        ],
      ),
    );
  }

  Widget _buildPage12() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionHeader("B", "Write the story. (First / Next / After that / Then)", 121),
          _whiteCard(_sequencedStory, _sequencedStoryAr, 122),
          const SizedBox(height: 25),
          _sectionHeader("C", "Read and join pairs of sentences.", 120),
          const Text("Use: and / but / so / or", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey)),
          const SizedBox(height: 15),
          ...List.generate(_joinedSentencesData.length, (index) => _buildJoinedSentenceItem(index)),
        ],
      ),
    );
  }

  Widget _whiteCard(String text, String translation, int index) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: _currentReadingIndex == index ? Colors.yellow[50] : Colors.grey[50],
        border: Border.all(color: Colors.deepPurple.shade100),
        borderRadius: BorderRadius.circular(8),
      ),
      child: _buildSmartText(text, translation, index),
    );
  }

  Widget _buildPlacesGrid() {
    return Wrap(
      spacing: 10, runSpacing: 10,
      children: List.generate(_orderedPlaces.length, (index) => Container(
        width: MediaQuery.of(context).size.width * 0.44,
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(border: Border.all(color: Colors.grey.shade300), borderRadius: BorderRadius.circular(5)),
        child: Row(children: [
          Text("${index + 1}. ", style: const TextStyle(fontWeight: FontWeight.bold)),
          Expanded(child: Text(_orderedPlaces[index], style: const TextStyle(color: Colors.blue, fontWeight: FontWeight.bold))),
        ]),
      )),
    );
  }

  Widget _buildPronounLogic() {
    final Map<String, String> referTo = {"some": "money", "her": "Jane", "them": "toys"};
    return Column(
      children: referTo.entries.map((entry) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(children: [
          Text("${entry.key} = ", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
          Text(entry.value, style: const TextStyle(color: Colors.green, fontSize: 17, fontWeight: FontWeight.bold, decoration: TextDecoration.underline)),
        ]),
      )).toList(),
    );
  }

  Widget _buildTrueFalseItem(Map<String, dynamic> item) {
    int uniqueIndex = item.hashCode;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            Expanded(child: _buildSmartText(item['q'], item['qAr'], uniqueIndex, customStyle: const TextStyle(fontSize: 15))),
            Icon(item['isTrue'] ? Icons.check_circle : Icons.cancel, color: item['isTrue'] ? Colors.green : Colors.red),
          ]),
          if (!item['isTrue'])
            Text("Correction: ${item['correction']}", style: const TextStyle(color: Colors.blue, fontSize: 13, fontStyle: FontStyle.italic)),
        ],
      ),
    );
  }

  Widget _buildJoinedSentenceItem(int index) {
    var data = _joinedSentencesData[index];
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text("${index + 1}. ", style: const TextStyle(fontWeight: FontWeight.bold)),
        _buildSmartText(data['en']!, data['ar']!, index + 200, 
            customStyle: const TextStyle(color: Colors.blue, fontSize: 15, fontWeight: FontWeight.w600)),
        const Divider(color: Colors.deepPurple),
      ]),
    );
  }

  Widget _sectionHeader(String letter, String title, int index) {
    bool isPlaying = _currentReadingIndex == index;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(children: [
        GestureDetector(
          onTap: () => _toggleSpeech(title, index),
          child: CircleAvatar(
            backgroundColor: isPlaying ? Colors.red : Colors.deepPurple, 
            radius: 15, 
            child: Icon(isPlaying ? Icons.stop : Icons.play_arrow, size: 18, color: Colors.white),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(child: _buildSmartText(title, "", index, customStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold))),
      ]),
    );
  }
}