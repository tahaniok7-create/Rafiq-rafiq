import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class VocabularyData {
  static const Map<String, String> definitions = {
    'Postcard': 'A card for sending a message by post without an envelope. (بطاقة بريدية)',
    'Holiday': 'A time of rest from work or school. (عطلة)',
    'Palace': 'The official home of a king or queen. (قصر)',
    'Museum': 'A building where interesting and old things are kept. (متحف)',
    'Market': 'A place where people go to buy and sell things. (سوق)',
    'Boutique': 'A small shop that sells fashionable clothes. (محل أزياء)',
    'Bakery': 'A place where bread and cakes are made and sold. (مخبز)',
    'Pharmacy': 'A shop where you can buy medicine. (صيدلية)',
  };

  // نصوص الترجمة الباهتة للتعاريف
  static const Map<String, String> definitionsAr = {
    'Postcard': 'بطاقة لإرسال رسالة بالبريد بدون ظرف.',
    'Holiday': 'وقت للراحة من العمل أو المدرسة.',
    'Palace': 'المنزل الرسمي لملك أو ملكة.',
    'Museum': 'مبنى تحفظ فيه الأشياء المثيرة والقديمة.',
    'Market': 'مكان يذهب إليه الناس للبيع والشراء.',
    'Boutique': 'محل صغير يبيع ملابس عصرية.',
    'Bakery': 'مكان يتم فيه صنع وبيع الخبز والكعك.',
    'Pharmacy': 'محل تستطيع منه شراء الدواء.',
  };

  static const Map<String, String> opposites = {
    'Cheap': 'Expensive',
    'Boring': 'Interesting',
    'Fantastic': 'Terrible',
    'Happy': 'Sad',
    'First': 'Last',
    'Bought': 'Sold',
    'Found': 'Lost',
    'Hungry': 'Full',
    'Start': 'Finish',
  };

  static const Map<String, String> oppArabic = {
    'Cheap': 'رخيص × غالي',
    'Boring': 'ممل × ممتع',
    'Fantastic': 'رائع × فظيع',
    'Happy': 'سعيد × حزين',
    'First': 'الأول × الأخير',
    'Bought': 'اشترى × باع',
    'Found': 'وجد × فقد',
    'Hungry': 'جائع × شبعان',
    'Start': 'يبدأ × ينتهي',
  };

  static const Map<String, String> verbTenses = {
    'Go': 'Went',
    'Buy': 'Bought',
    'See': 'Saw',
    'Eat': 'Ate',
    'Take': 'Took',
    'Have': 'Had',
    'Write': 'Wrote',
    'Find': 'Found',
  };
}

class VocabularyPage extends StatefulWidget {
  const VocabularyPage({super.key});

  @override
  State<VocabularyPage> createState() => _VocabularyPageState();
}

class _VocabularyPageState extends State<VocabularyPage> {
  final FlutterTts _flutterTts = FlutterTts();
  
  String? _currentlyReadingText; 
  int _startOffset = 0;
  int _endOffset = 0;
  bool _isPlaying = false;

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setPitch(1.0);
    _flutterTts.setSpeechRate(0.4); 

    _flutterTts.setProgressHandler((String text, int start, int end, String word) {
      setState(() {
        _startOffset = start;
        _endOffset = end;
      });
    });

    _flutterTts.setCompletionHandler(() {
      setState(() {
        _currentlyReadingText = null;
        _isPlaying = false;
        _startOffset = 0;
        _endOffset = 0;
      });
    });
  }

  // دالة التحكم في القراءة (تشغيل/إيقاف)
  Future<void> _toggleSpeak(String title, String fullText, String uniqueId) async {
    if (_isPlaying && _currentlyReadingText == "$title. $fullText") {
      await _flutterTts.stop();
      setState(() {
        _isPlaying = false;
        _currentlyReadingText = null;
      });
    } else {
      await _flutterTts.stop();
      String cleanText = fullText.replaceAll(RegExp(r'[\u0600-\u06FF()]'), '').trim();
      String finalSpeech = "$title. $cleanText";
      
      setState(() {
        _currentlyReadingText = finalSpeech;
        _isPlaying = true;
        _startOffset = 0;
        _endOffset = 0;
      });
      await _flutterTts.speak(finalSpeech);
    }
  }

  Widget _buildHighlightedText(String text, TextStyle baseStyle) {
    if (_currentlyReadingText == null) return Text(text, style: baseStyle);

    // البحث عن مكان النص الحالي داخل الجملة التي يتم نطقها
    int localStartInSpeech = _currentlyReadingText!.indexOf(text);
    if (localStartInSpeech == -1) return Text(text, style: baseStyle);

    // حساب الإزاحة النسبية للكلمة المنطوقة حالياً
    int relativeStart = _startOffset - localStartInSpeech;
    int relativeEnd = _endOffset - localStartInSpeech;

    if (relativeStart >= 0 && relativeStart < text.length) {
      return RichText(
        text: TextSpan(
          style: baseStyle,
          children: [
            TextSpan(text: text.substring(0, relativeStart)),
            TextSpan(
              text: text.substring(relativeStart, relativeEnd.clamp(0, text.length)),
              style: baseStyle.copyWith(
                backgroundColor: Colors.yellowAccent,
                color: Colors.red,
                fontWeight: FontWeight.bold,
              ),
            ),
            TextSpan(text: text.substring(relativeEnd.clamp(0, text.length))),
          ],
        ),
      );
    }
    return Text(text, style: baseStyle);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: const Text("Unit 1: Smart Reading", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: Colors.teal[800],
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 30),
        children: [
          _buildSectionTitle("Definitions (التعاريف)", Icons.menu_book),
          ...VocabularyData.definitions.entries.map((e) => _buildDefinitionTile(e.key, e.value)),
          
          _buildSectionTitle("Opposites (الأضداد والترجمة)", Icons.compare_arrows),
          ...VocabularyData.opposites.entries.map((e) => _buildOppositeTile(e.key, e.value)),
          
          _buildSectionTitle("Irregular Verbs (تصريف الأفعال)", Icons.bolt),
          _buildVerbTable(),
        ],
      ),
    );
  }

  Widget _buildDefinitionTile(String word, String definition) {
    bool isThisReading = _currentlyReadingText?.contains(word) ?? false;
    String arabicTranslation = VocabularyData.definitionsAr[word] ?? "";

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: BorderSide(color: Colors.grey.shade200)),
      child: ListTile(
        onTap: () => _toggleSpeak(word, definition, word),
        leading: Icon(
          isThisReading ? Icons.pause_circle_filled : Icons.play_circle_fill, 
          color: isThisReading ? Colors.red : Colors.teal
        ),
        title: _buildHighlightedText(word, TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.teal[900])),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHighlightedText(definition, const TextStyle(fontSize: 15, color: Colors.black87, height: 1.4)),
            const SizedBox(height: 4),
            Text(arabicTranslation, style: TextStyle(fontSize: 13, color: Colors.black.withOpacity(0.2), fontStyle: FontStyle.italic)),
          ],
        ),
      ),
    );
  }

  Widget _buildOppositeTile(String word, String opposite) {
    String arabic = VocabularyData.oppArabic[word] ?? "";
    String sentence = "$word × $opposite";
    bool isThisReading = _currentlyReadingText?.contains(word) ?? false;
    
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 3),
      child: ListTile(
        onTap: () => _toggleSpeak(word, "opposite is $opposite", sentence),
        leading: Icon(
          isThisReading ? Icons.pause_circle : Icons.swap_horiz, 
          color: isThisReading ? Colors.red : Colors.grey
        ),
        title: Row(
          children: [
            Expanded(child: _buildHighlightedText(sentence, const TextStyle(fontWeight: FontWeight.bold, fontSize: 16))),
            Text(arabic, style: TextStyle(fontSize: 13, color: Colors.black.withOpacity(0.2))),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title, IconData icon) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 10),
      child: Row(
        children: [
          Icon(icon, color: Colors.teal[800], size: 22),
          const SizedBox(width: 10),
          Text(title, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17, color: Colors.teal[900])),
        ],
      ),
    );
  }

  Widget _buildVerbTable() {
    return Container(
      margin: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.grey.shade200)),
      child: Table(
        children: [
          TableRow(
            decoration: BoxDecoration(color: Colors.teal[50]),
            children: const [
              Padding(padding: EdgeInsets.all(12), child: Text("Present (مضارع)", style: TextStyle(fontWeight: FontWeight.bold))),
              Padding(padding: EdgeInsets.all(12), child: Text("Past (ماضي)", style: TextStyle(fontWeight: FontWeight.bold))),
            ]
          ),
          ...VocabularyData.verbTenses.entries.map((e) {
            return TableRow(
              children: [
                TableCell(child: InkWell(onTap: () => _toggleSpeak(e.key, "", e.key), child: Padding(padding: const EdgeInsets.all(12), child: _buildHighlightedText(e.key, const TextStyle())))),
                TableCell(child: InkWell(onTap: () => _toggleSpeak(e.value, "", e.value), child: Padding(padding: const EdgeInsets.all(12), child: _buildHighlightedText(e.value, TextStyle(color: Colors.red[800], fontWeight: FontWeight.bold))))),
              ]
            );
          }),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _flutterTts.stop();
    super.dispose();
  }
}