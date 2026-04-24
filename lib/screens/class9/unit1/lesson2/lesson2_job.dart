import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class Lesson2Job extends StatefulWidget {
  const Lesson2Job({super.key});

  @override
  State<Lesson2Job> createState() => _Lesson2JobState();
}

class _Lesson2JobState extends State<Lesson2Job> {
  final FlutterTts flutterTts = FlutterTts();
  String? currentlyReadingText;
  int? startOffset;
  int? endOffset;

  final List<String> verbs = [
    'sit', 'work', 'answer', 'type', 'take care', 'is', 'start', 'stop', 
    'wear', 'help', 'tell', 'cross', 'happen', 'meet', 'clean', 'pull', 'rains', 'like'
  ];

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    flutterTts.setLanguage("en-US");
    flutterTts.setSpeechRate(0.4);
    flutterTts.setPitch(1.0);

    flutterTts.setProgressHandler((String text, int start, int end, String word) {
      setState(() {
        currentlyReadingText = text;
        startOffset = start;
        endOffset = end;
      });
    });

    flutterTts.setCompletionHandler(() {
      _stopSpeaking();
    });
  }

  Future<void> _handleSpeech(String text) async {
    if (currentlyReadingText == text) {
      await _stopSpeaking();
    } else {
      await flutterTts.speak(text);
    }
  }

  Future<void> _stopSpeaking() async {
    await flutterTts.stop();
    setState(() {
      currentlyReadingText = null;
      startOffset = null;
      endOffset = null;
    });
  }

  @override
  void dispose() {
    flutterTts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE0F7FA),
      appBar: AppBar(
        title: const Text("Unit 1: What's my job?", 
          style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold, fontSize: 18)),
        backgroundColor: Colors.white,
        elevation: 1,
        centerTitle: true,
        actions: [
          if (currentlyReadingText != null)
            IconButton(onPressed: _stopSpeaking, icon: const Icon(Icons.stop_circle, color: Colors.red))
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            _buildHeaderSection(),
            const SizedBox(height: 20),
            _buildJobCard(
              number: "1",
              color: Colors.pinkAccent,
              text: "I sit at a desk in an office. I work with other people. I answer the telephone and type letters. Sometimes I have to take care of visitors. I like working here. Every day is different. I start work at 8 o'clock and stop work at 2 o'clock.",
              translation: "أنا أجلس خلف مكتب في مكتب. أعمل مع أشخاص آخرين. أرد على الهاتف وأطبع الرسائل. أحياناً عليّ الاعتناء بالزوار. أحب العمل هنا. كل يوم مختلف. أبدأ العمل الساعة 8 وأتوقف الساعة 2.",
              jobTitle: "Secretary / Office Worker",
            ),
            _buildJobCard(
              number: "2",
              color: Colors.purple,
              text: "I work outside and I have to wear a uniform. I help people. I tell people the way and help them cross the street. Sometimes there are accidents and I have to find out what happened. I like my work. I meet lots of different people.",
              translation: "أعمل في الخارج وعليّ ارتداء زي رسمي. أساعد الناس. أدل الناس على الطريق وأساعدهم في عبور الشارع. أحياناً تحدث حوادث وعليّ معرفة ما حدث. أحب عملي. أقابل الكثير من الناس المختلفين.",
              jobTitle: "Police Officer",
            ),
            _buildJobCard(
              number: "3",
              color: Colors.pink,
              text: "I help people. I work in a clinic. I take care of people's teeth. I clean them and sometimes I have to pull them out. I also tell people how to take care of their teeth. I don't have to wear a uniform, but I always wear clean clothes. I like my job, but it is very hard work.",
              translation: "أساعد الناس. أعمل في عيادة. أهتم بأسنان الناس. أنظفها وأحياناً عليّ خلعها. كما أخبر الناس كيف يعتنون بأسنانهم. ليس عليّ ارتداء زي رسمي، لكني دائماً أرتدي ملابس نظيفة. أحب وظيفتي، لكنها عمل شاق جداً.",
              jobTitle: "Dentist",
            ),
            _buildJobCard(
              number: "4",
              color: Colors.teal,
              text: "I work in a hospital and I have to wear a uniform. Sometimes I work in a clinic. I take care of other people when they are ill. I help the doctors. I like my job. I meet lots of nice people.",
              translation: "أعمل في مستشفى وعليّ ارتداء زي رسمي. أحياناً أعمل في عيادة. أعتني بالآخرين عندما يكونون مرضى. أساعد الأطباء. أحب وظيفتي. أقابل الكثير من الناس اللطيفين.",
              jobTitle: "Nurse",
            ),
            const SizedBox(height: 30),
            _buildVocabularySection(),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildHighlightedText(String text, bool isReadingThisBlock) {
    List<String> words = text.split(' ');
    List<TextSpan> spans = [];
    int currentLength = 0;

    for (String word in words) {
      String cleanWord = word.toLowerCase().replaceAll(RegExp(r'[.,!?]'), '');
      bool isVerb = verbs.contains(cleanWord);
      
      int wordStart = text.indexOf(word, currentLength);
      int wordEnd = wordStart + word.length;
      bool isWordBeingRead = isReadingThisBlock && startOffset != null && wordStart >= startOffset! && wordEnd <= endOffset!;

      spans.add(TextSpan(
        text: "$word ",
        style: TextStyle(
          backgroundColor: isWordBeingRead ? Colors.yellow : Colors.transparent,
          color: isWordBeingRead ? Colors.red : (isVerb ? Colors.red : Colors.black),
          fontWeight: (isWordBeingRead || isVerb) ? FontWeight.bold : FontWeight.normal,
        ),
      ));
      currentLength = wordEnd;
    }

    return RichText(
      text: TextSpan(
        style: const TextStyle(fontSize: 16, height: 1.6, fontFamily: 'Verdana', color: Colors.black),
        children: spans,
      ),
    );
  }

  Widget _buildHeaderSection() {
    String headerText = "When the Al Sabri family go back home, Taha's father will go back to work. He's a doctor. What do these people do?";
    return Column(
      children: [
        const Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Icon(Icons.help_outline, size: 50, color: Colors.green),
            Text("What's my job?", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            Icon(Icons.help_outline, size: 50, color: Colors.orange),
          ],
        ),
        const SizedBox(height: 10),
        GestureDetector(
          onTap: () => _handleSpeech(headerText),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHighlightedText(headerText, currentlyReadingText == headerText),
              const Text("عندما تعود عائلة الصبري للمنزل، سيعود والد طه للعمل. إنه طبيب. ماذا يفعل هؤلاء الناس؟",
                style: TextStyle(fontSize: 13, color: Colors.black38, fontStyle: FontStyle.italic)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildJobCard({required String number, required Color color, required String text, required String translation, required String jobTitle}) {
    bool isReading = currentlyReadingText == text;
    return Stack(
      children: [
        GestureDetector(
          onTap: () => _handleSpeech(text),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            margin: const EdgeInsets.symmetric(vertical: 12),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: isReading ? color.withOpacity(0.05) : Colors.white,
              borderRadius: BorderRadius.circular(8),
              boxShadow: [
                BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(2, 2))
              ],
              border: Border.all(color: isReading ? color : Colors.transparent, width: 2),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 10),
                _buildHighlightedText(text, isReading),
                const SizedBox(height: 8),
                Text(translation, style: const TextStyle(fontSize: 12, color: Colors.black38, fontStyle: FontStyle.italic)),
                if (isReading) ...[
                  const Divider(),
                  Text("Possible Job: $jobTitle", 
                    style: TextStyle(color: color, fontWeight: FontWeight.bold, fontStyle: FontStyle.italic)),
                ]
              ],
            ),
          ),
        ),
        Positioned(
          top: 0, left: 0,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(4)),
            child: Text(number, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          ),
        ),
      ],
    );
  }

  Widget _buildVocabularySection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionTitle("Opposites (الكلمة وعكسها)"),
          _vocabRow("Inside", "Outside", "داخل / خارج"),
          _vocabRow("Start", "Stop", "يبدأ / يتوقف"),
          _vocabRow("Clean", "Dirty", "نظيف / متسخ"),
          _vocabRow("Different", "Same", "مختلف / نفس الشيء"),
          _vocabRow("Go back", "Leave", "يعود /  يغادر"),
          _vocabRow("Hard", "Easy", "صعب & شاق /  سهل"),
          _vocabRow("ill", "well & Healthy", "مريض /  بصحة جيدة "),
          _vocabRow("Nice", "Bad", "لطيف /  سيء"),
          const Divider(),
          _sectionTitle("Verbs (الأفعال المستخدمة)"),
          _vocabRow("Wear", "", "يرتدي"),
          _vocabRow("Answer", "", "يجيب"),
          _vocabRow("Cross", "", "يعبر"),
          _vocabRow("Take care of", "", "يعتني بـ"),
          _vocabRow("Sit", "", "يجلس"),
          _vocabRow("work", "", "يعمل"),
          _vocabRow("stop", "", "يتوقف"),
          _vocabRow("help", "", "يساعد"),
          _vocabRow("Tell", "", "يخبر"),
          _vocabRow("Find out", "", "يكتشف / يعرف ( ماذا حدث )"),
          _vocabRow("Happen", "", "يحدث"),
          _vocabRow("Meet", "", "يقابل"),
          _vocabRow("Type", "", "يطبع"),
          _vocabRow("Like", "", "يحب ( عمله)"),
          _vocabRow("Pull out", "", "يخلغ & يسحب ( الاسنان )"),
          const Divider(),
          _sectionTitle("Meanings (الكلمة ومعناها)"),
          _vocabRow("Uniform", "", "زي رسمي"),
          _vocabRow("Clinic", "", "عيادة"),
          _vocabRow("Accidents", "", "حوادث"),
          _vocabRow("Visitors", "", "زوار"),
          _vocabRow("Office", "", "مكتب"),
          _vocabRow("Teeth", "", "اسنان"),
          _vocabRow("Hospital", "", "مستشفى"),
          _vocabRow("Doctor", "", "طبيب"),
          _vocabRow("Letters", "", "رسائل & خطابات "),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.blueAccent, fontSize: 16)),
    );
  }

  Widget _vocabRow(String en, String enOpposite, String ar) {
    String fullEnText = enOpposite.isEmpty ? en : "$en and $enOpposite";
    bool isReading = currentlyReadingText == fullEnText;

    return InkWell(
      onTap: () => _handleSpeech(fullEnText),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 6.0, horizontal: 4),
        decoration: BoxDecoration(
          color: isReading ? Colors.yellow.withOpacity(0.2) : Colors.transparent,
          borderRadius: BorderRadius.circular(4),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: RichText(
                text: TextSpan(
                  style: const TextStyle(color: Colors.black, fontSize: 15),
                  children: [
                    TextSpan(
                      text: en,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: (currentlyReadingText == fullEnText && startOffset == 0) ? Colors.red : Colors.black,
                      ),
                    ),
                    if (enOpposite.isNotEmpty) ...[
                      const TextSpan(text: " / "),
                      TextSpan(
                        text: enOpposite,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: (currentlyReadingText == fullEnText && startOffset != null && startOffset! > en.length) ? Colors.red : Colors.black,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            Text(ar, style: const TextStyle(color: Colors.grey, fontSize: 13)),
            const Icon(Icons.volume_up, size: 16, color: Colors.blueGrey),
          ],
        ),
      ),
    );
  }
}