import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class PeopleLesson3 extends StatefulWidget {
  const PeopleLesson3({super.key});

  @override
  State<PeopleLesson3> createState() => _PeopleLesson3State();
}

class _PeopleLesson3State extends State<PeopleLesson3> {
  final FlutterTts flutterTts = FlutterTts();
  String? currentlyReadingSection;
  int? currentWordIndex;

  final List<Map<String, dynamic>> sections = [
    {
      "id": "fatma",
      "emoji": "👧🏻",
      "title": "Fatma",
      "text": "Fatma is my young sister. She is short and very slim. She is 1 metre 10 centimetres tall and weighs 27 kilos. She has got long black hair and brown eyes. She works very hard at school and she is very good at Arabic. She quite likes English too. She is very helpful. She likes working in the garden at the weekend.",
      "translation": "فاطمة هي أختي الصغيرة. هي قصيرة ونحيفة جداً. طولها متر و 10 سنتيمترات ووزنها 27 كيلوجراماً. لديها شعر أسود طويل وعينان بنيتان. هي تعمل بجد في المدرسة وهي جيدة جداً في اللغة العربية. هي تحب اللغة الإنجليزية أيضاً. هي متعاونة جداً. تحب العمل في الحديقة في عطلة نهاية الأسبوع.",
      "verbs": ["is", "weighs", "has", "got", "works", "likes", "working"],
      "accent": Colors.purple,
      "bg": const Color(0xFFF3E5F5),
    },
    {
      "id": "ali",
      "emoji": "👦🏻",
      "title": "Ali",
      "text": "Ali is one of my friends. He is quite short and a bit fat. He is 1 metre 55 and weighs 63 kilos. Some of my friends say he is rude, but that is not true. He has got a bad memory, so he forgets things people say to him. Ali is also a bit lazy. He likes motor bikes and he is good at fixing them. He wants to buy a motor-bike, but he does not have enough money.",
      "translation": "علي هو أحد أصدقائي. هو قصير نوعاً ما وسمين قليلاً. طوله متر و 55 سنتيمتراً ووزنه 63 كيلوجراماً. بعض أصدقائي يقولون إنه فظ، لكن هذا ليس صحيحاً. لديه ذاكرة سيئة، لذلك ينسى الأشياء التي يقولها الناس له. علي أيضاً كسول قليلاً. يحب الدراجات النارية وهو جيد في إصلاحها. يريد شراء دراجة نارية، لكن ليس لديه مال كافٍ.",
      "verbs": ["is", "weighs", "say", "has", "got", "forgets", "likes", "fixing", "wants", "buy", "does", "have"],
      "accent": Colors.orange[900]!,
      "bg": const Color(0xFFFFF3E0),
    },
    {
      "id": "hassan",
      "emoji": "🙋‍♂️",
      "title": "Hassan",
      "text": "Hassan is another friend. He is the opposite of Ali. He is tall and slim. He is 1 metre 78 and he weighs 60 kilos. He has got a good memory and he is very hard-working. He does not like cars or motor-bikes. He likes animals and birds, so he goes walking in the mountains at the weekend. He also likes photography, so he takes his camera with him. His favourite bird is the black stork.",
      "translation": "حسن هو صديق آخر. هو عكس علي تماماً. هو طويل ونحيف. طوله متر و 78 سنتيمتراً ووزنه 60 كيلوجراماً. لديه ذاكرة جيدة وهو مجتهد جداً. هو لا يحب السيارات أو الدراجات النارية. يحب الحيوانات والطيور، لذلك يذهب للمشي في الجبال في عطلة نهاية الأسبوع. يحب التصوير أيضاً، لذا يأخذ كاميرته معه. طائره المفضل هو اللقلق الأسود.",
      "verbs": ["is", "weighs", "has", "got", "does", "like", "likes", "goes", "walking", "takes"],
      "accent": Colors.blue[900]!,
      "bg": const Color(0xFFE3F2FD),
    }
  ];

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    flutterTts.setLanguage("en-US");
    flutterTts.setPitch(1.0);
    flutterTts.setProgressHandler((text, start, end, word) {
      setState(() => currentWordIndex = text.substring(0, start).split(' ').length - 1);
    });
    flutterTts.setCompletionHandler(() {
      setState(() { currentlyReadingSection = null; currentWordIndex = null; });
    });
  }

  Future<void> _speak(String sectionId, String text) async {
    if (currentlyReadingSection == sectionId) {
      await flutterTts.stop();
      setState(() => currentlyReadingSection = null);
    } else {
      setState(() { currentlyReadingSection = sectionId; currentWordIndex = 0; });
      await flutterTts.speak(text);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA), // خلفية فاتحة مريحة
      appBar: AppBar(
        title: const Text("Describing People", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildBookHeader(),
            const SizedBox(height: 20),
            _buildFuadIntro(),
            const SizedBox(height: 25),
            ...sections.map((section) => _buildProfessionalCard(section)).toList(),
            const SizedBox(height: 20),
            const Text("Page 7", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey)),
          ],
        ),
      ),
    );
  }

  Widget _buildBookHeader() {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: Colors.cyan[700],
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Text("Unit 2.5", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        ),
        const SizedBox(width: 10),
        const Text("Read and write", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.blueGrey)),
      ],
    );
  }

  Widget _buildFuadIntro() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
      ),
      child: const Row(
        children: [
          CircleAvatar(radius: 30, backgroundColor: Color(0xFFE0E0E0), child: Text("👦", style: TextStyle(fontSize: 35))),
          SizedBox(width: 15),
          Expanded(
            child: Text(
              "I'm Fuad. I want to tell you about my sister and two friends of mine.",
              style: TextStyle(fontSize: 16, height: 1.4, fontStyle: FontStyle.italic),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfessionalCard(Map<String, dynamic> section) {
    List<String> words = section['text'].split(' ');
    bool isSpeaking = currentlyReadingSection == section['id'];

    return Container(
      margin: const EdgeInsets.only(bottom: 25),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: section['accent'].withOpacity(0.1),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
        border: Border.all(color: Colors.white, width: 2),
      ),
      child: Column(
        children: [
          // رأس الصندوق (العنوان والصورة)
          Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: section['bg'],
              borderRadius: const BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20)),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                  child: Text(section['emoji'], style: const TextStyle(fontSize: 30)),
                ),
                const SizedBox(width: 15),
                Text(section['title'], style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: section['accent'])),
                const Spacer(),
                IconButton(
                  onPressed: () => _speak(section['id'], section['text']),
                  icon: Icon(isSpeaking ? Icons.stop_circle : Icons.play_circle_fill, size: 40, color: section['accent']),
                )
              ],
            ),
          ),
          // محتوى الصندوق (النص)
          Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 6,
                  runSpacing: 8,
                  children: List.generate(words.length, (index) {
                    String cleanWord = words[index].replaceAll(RegExp(r'[.,]'), '').toLowerCase();
                    bool isVerb = section['verbs'].contains(cleanWord);
                    return Container(
                      padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 1),
                      decoration: BoxDecoration(
                        color: (isSpeaking && currentWordIndex == index) ? Colors.yellow[400] : Colors.transparent,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        words[index],
                        style: TextStyle(
                          fontSize: 17,
                          height: 1.4,
                          color: isVerb ? Colors.red[900] : Colors.black87,
                          fontWeight: isVerb ? FontWeight.bold : FontWeight.normal,
                        ),
                      ),
                    );
                  }),
                ),
                const SizedBox(height: 20),
                const Divider(),
                const SizedBox(height: 10),
                // الترجمة بتصميم هادئ
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.grey[50],
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey[200]!),
                  ),
                  child: Text(
                    section['translation'],
                    style: TextStyle(fontSize: 15, color: Colors.blueGrey[700], height: 1.6),
                    textAlign: TextAlign.right,
                    textDirection: TextDirection.rtl,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    flutterTts.stop();
    super.dispose();
  }
}