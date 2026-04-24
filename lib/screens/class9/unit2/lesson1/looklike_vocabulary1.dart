import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class LookLikeVocabulary1 extends StatefulWidget {
  const LookLikeVocabulary1({super.key});

  @override
  State<LookLikeVocabulary1> createState() => _LookLikeVocabulary1State();
}

class _LookLikeVocabulary1State extends State<LookLikeVocabulary1> {
  final FlutterTts _flutterTts = FlutterTts();
  int? _activeTrack;
  String _currentWord = ""; 
  bool _isPlaying = false;

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    _flutterTts.setProgressHandler((String text, int start, int end, String word) {
      setState(() {
        _currentWord = word.toLowerCase().replaceAll(RegExp(r'[.,()]'), '');
      });
    });

    _flutterTts.setCompletionHandler(() {
      setState(() {
        _activeTrack = null;
        _currentWord = "";
        _isPlaying = false;
      });
    });
  }

  Future<void> _handleSpeech(String text, int index) async {
    if (_activeTrack == index && _isPlaying) {
      await _flutterTts.stop();
      setState(() {
        _activeTrack = null;
        _isPlaying = false;
        _currentWord = "";
      });
    } else {
      setState(() {
        _activeTrack = index;
        _isPlaying = true;
      });
      await _flutterTts.setLanguage("en-US");
      await _flutterTts.speak(text);
    }
  }

  // القائمة الكاملة لـ 15 شخصية مع الوصف التفصيلي
  final List<Map<String, String>> characters = [
    {
      "name": "Ahmed",
      "desc": "Ahmed is tall (185 cm) and slim (75 kg). He has fair skin, blue eyes, and short blonde hair. He is wearing a blue suit and a white shirt.",
      "tr": "أحمد طويل (185 سم) ونحيف (75 كجم). بشرته بيضاء، عيناه زرقاوان، وشعره أشقر قصير. يرتدي بدلة زرقاء وقميصاً أبيض.",
      "emoji": "👨‍💼"
    },
    {
      "name": "Sara",
      "desc": "Sara is short (155 cm) and average weight (60 kg). She has tanned skin, brown eyes, and long wavy black hair. She is wearing a floral dress.",
      "tr": "سارة قصيرة (155 سم) ووزنها متوسط (60 كجم). بشرتها قمحية، عيناها بنيتان، وشعرها أسود طويل ومموج. ترتدي فستاناً مشجراً.",
      "emoji": "👩‍🦱"
    },
    {
      "name": "Mohammed",
      "desc": "Mohammed is very tall (190 cm) and muscular (90 kg). He has dark skin, black eyes, and curly black hair. He is wearing a red tracksuit.",
      "tr": "محمد طويل جداً (190 سم) ومفتول العضلات (90 كجم). بشرته داكنة، عيناه سوداوان، وشعره أسود مجعد. يرتدي بدلة رياضية حمراء.",
      "emoji": "🏃‍♂️"
    },
    {
      "name": "Fatima",
      "desc": "Fatima is medium height (165 cm) and slim (55 kg). She has pale skin, green eyes, and straight brown hair. She is wearing a purple abaya.",
      "tr": "فاطمة متوسطة الطول (165 سم) ونحيفة (55 كجم). بشرتها شاحبة، عيناها خضراوان، وشعرها بني ناعم. ترتدي عباءة بنفسجية.",
      "emoji": "🧕"
    },
    {
      "name": "Ali",
      "desc": "Ali is short (160 cm) and a bit fat (85 kg). He has olive skin, brown eyes, and is bald. He is wearing a grey sweater and jeans.",
      "tr": "علي قصير (160 سم) وسمين قليلاً (85 كجم). بشرته زيتونية، عيناه بنيتان، وهو أصلع. يرتدي سترة رمادية وبنطال جينز.",
      "emoji": "👨‍🦲"
    },
    {
      "name": "Omar",
      "desc": "Omar is tall (180 cm) and fit (78 kg). He has fair skin, hazel eyes, and short spiked hair. He is wearing a black leather jacket.",
      "tr": "عمر طويل (180 سم) وجسمه رياضي (78 كجم). بشرته بيضاء، عيناه عسليتان، وشعره قصير وشائك. يرتدي سترة جلدية سوداء.",
      "emoji": "😎"
    },
    {
      "name": "Laila",
      "desc": "Laila is very short (150 cm) and slim (48 kg). She has light skin, grey eyes, and a ponytail. She is wearing a school uniform.",
      "tr": "ليلى قصيرة جداً (150 سم) ونحيفة (48 كجم). بشرتها فاتحة، عيناها رماديتان، وتصرح شعرها (ذيل حصان). ترتدي الزي المدرسي.",
      "emoji": "👧"
    },
    {
      "name": "Hassan",
      "desc": "Hassan is medium height (172 cm) and heavy (95 kg). He has tanned skin, brown eyes, and a thick beard. He is wearing a traditional dishdasha.",
      "tr": "حسن متوسط الطول (172 سم) ووزنه ثقيل (95 كجم). بشرته قمحية، عيناه بنيتان، وله لحية كثيفة. يرتدي دشداشة تقليدية.",
      "emoji": "🧔"
    },
    {
      "name": "Yousef",
      "desc": "Yousef is tall (188 cm) and very thin (65 kg). He has pale skin, blue eyes, and wears glasses. He is wearing a yellow t-shirt and shorts.",
      "tr": "يوسف طويل (188 سم) ونحيف جداً (65 كجم). بشرته شاحبة، عيناه زرقاوان، ويرتدي نظارات. يرتدي قميصاً أصفر وشورت.",
      "emoji": "👓"
    },
    {
      "name": "Noor",
      "desc": "Noor is average height (162 cm) and slim (52 kg). She has fair skin, brown eyes, and short black hair. She is wearing a green blouse and a skirt.",
      "tr": "نور متوسطة الطول (162 سم) ونحيفة (52 كجم). بشرتها بيضاء، عيناها بنيتان، وشعرها أسود قصير. ترتدي بلوزة خضراء وتنورة.",
      "emoji": "👩"
    },
    {
      "name": "Zaid",
      "desc": "Zaid is short (158 cm) and slim (50 kg). He has dark skin, black eyes, and a small afro. He is wearing a hoodie and trainers.",
      "tr": "زيد قصير (158 سم) ونحيف (50 كجم). بشرته داكنة، عيناه سوداوان، وشعره (أفرو) صغير. يرتدي سترة بقلنسوة وحذاء رياضي.",
      "emoji": "🧒"
    },
    {
      "name": "Mona",
      "desc": "Mona is tall (175 cm) and elegant (68 kg). She has olive skin, green eyes, and long blonde hair. She is wearing an evening gown.",
      "tr": "منى طويلة (175 سم) وأنيقة (68 كجم). بشرتها زيتونية، عيناها خضراوان، وشعرها أشقر طويل. ترتدي فستان سهرة.",
      "emoji": "💃"
    },
    {
      "name": "Khaled",
      "desc": "Khaled is medium height (170 cm) and muscular (82 kg). He has fair skin, brown eyes, and a mustache. He is wearing a polo shirt.",
      "tr": "خالد متوسط الطول (170 سم) وعضلي (82 كجم). بشرته بيضاء، عيناه بنيتان، وله شارب. يرتدي قميص بولو.",
      "emoji": "👨"
    },
    {
      "name": "Huda",
      "desc": "Huda is short (152 cm) and chubby (70 kg). She has tanned skin, black eyes, and short curly hair. She is wearing a pink sweater.",
      "tr": "هدى قصيرة (152 سم) وممتلئة (70 كجم). بشرتها قمحية، عيناها سوداوان، وشعرها قصير مجعد. ترتدي سترة وردية.",
      "emoji": "👩‍🦱"
    },
    {
      "name": "Amir",
      "desc": "Amir is tall (182 cm) and slim (72 kg). He has light skin, blue eyes, and messy brown hair. He is wearing an orange shirt and jeans.",
      "tr": "أمير طويل (182 سم) ونحيف (72 كجم). بشرتها فاتحة، عيناه زرقاوان، وشعره بني مبعثر. يرتدي قميصاً برتقالياً وبنطال جينز.",
      "emoji": "👱‍♂️"
    },
  ];

  Widget _buildHighlightedText(String text, bool isActive) {
    List<String> words = text.split(" ");
    return Wrap(
      children: words.map((word) {
        String cleanWord = word.toLowerCase().replaceAll(RegExp(r'[.,()]'), '');
        bool isCurrent = isActive && _currentWord == cleanWord;

        return Text(
          "$word ",
          style: TextStyle(
            fontSize: 16,
            fontWeight: isCurrent ? FontWeight.bold : FontWeight.normal,
            color: isCurrent ? Colors.deepPurple : Colors.black,
            backgroundColor: isCurrent ? Colors.yellow.withOpacity(0.3) : Colors.transparent,
          ),
        );
      }).toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: const Text("People's Description", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: Colors.deepPurple,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(15),
        itemCount: characters.length,
        itemBuilder: (context, index) {
          final char = characters[index];
          bool isActive = _activeTrack == index;

          return Container(
            margin: const EdgeInsets.only(bottom: 15),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 5, offset: Offset(0, 2))],
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.all(15),
              leading: CircleAvatar(
                backgroundColor: Colors.deepPurple.withOpacity(0.1),
                child: Text(char['emoji']!, style: const TextStyle(fontSize: 24)),
              ),
              title: Text(char['name']!, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.deepPurple)),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 8),
                  _buildHighlightedText(char['desc']!, isActive),
                  const SizedBox(height: 8),
                  Text(
                    char['tr']!,
                    style: TextStyle(color: Colors.grey.shade400, fontSize: 13, fontStyle: FontStyle.italic),
                  ),
                ],
              ),
              trailing: IconButton(
                icon: Icon(
                  isActive && _isPlaying ? Icons.stop_circle : Icons.play_circle_fill,
                  color: isActive && _isPlaying ? Colors.red : Colors.deepPurple,
                  size: 35,
                ),
                onPressed: () => _handleSpeech(char['desc']!, index),
              ),
            ),
          );
        },
      ),
    );
  }

  @override
  void dispose() {
    _flutterTts.stop();
    super.dispose();
  }
}