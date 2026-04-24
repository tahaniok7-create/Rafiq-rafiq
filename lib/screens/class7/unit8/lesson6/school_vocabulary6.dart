import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class SchoolVocabulary6 extends StatefulWidget {
  const SchoolVocabulary6({super.key});

  @override
  State<SchoolVocabulary6> createState() => _SchoolVocabulary6State();
}

class _VocabItem {
  final String word;
  final String meaning;
  final String sentence;
  final String emoji;
  final Color color;

  _VocabItem({
    required this.word,
    required this.meaning,
    required this.sentence,
    required this.emoji,
    required this.color,
  });
}

class _SchoolVocabulary6State extends State<SchoolVocabulary6> {
  final FlutterTts _flutterTts = FlutterTts();
  String? _activeSentence;
  int _start = 0;
  int _end = 0;

  final List<_VocabItem> _vocabList = [
    _VocabItem(word: "Went", meaning: "ذهب", sentence: "I went to school by bus.", emoji: "🚶", color: Colors.blue),
    _VocabItem(word: "Talked", meaning: "تحدث", sentence: "I talked to my best friend.", emoji: "🗣️", color: Colors.green),
    _VocabItem(word: "Watched", meaning: "شاهد", sentence: "I watched a movie at night.", emoji: "📺", color: Colors.orange),
    _VocabItem(word: "Played", meaning: "لعب", sentence: "We played football together.", emoji: "⚽", color: Colors.red),
    _VocabItem(word: "Did", meaning: "فعل/حل", sentence: "I did my homework alone.", emoji: "📝", color: Colors.purple),
    _VocabItem(word: "Had", meaning: "تناول/ملك", sentence: "I had a delicious lunch.", emoji: "🍽️", color: Colors.teal),
    _VocabItem(word: "Saw", meaning: "رأى", sentence: "I saw a big bird in the park.", emoji: "👁️", color: Colors.cyan),
    _VocabItem(word: "Read", meaning: "قرأ", sentence: "She read an interesting book.", emoji: "📖", color: Colors.brown),
    _VocabItem(word: "Wrote", meaning: "كتب", sentence: "He wrote a letter to Ali.", emoji: "✍️", color: Colors.indigo),
    _VocabItem(word: "Bought", meaning: "اشترى", sentence: "I bought a new blue pen.", emoji: "🛒", color: Colors.pink),
    _VocabItem(word: "Ate", meaning: "أكل", sentence: "They ate apples in the break.", emoji: "🍎", color: Colors.redAccent),
    _VocabItem(word: "Drank", meaning: "شرب", sentence: "I drank fresh orange juice.", emoji: "🥤", color: Colors.orangeAccent),
    _VocabItem(word: "Slept", meaning: "نام", sentence: "I slept early last night.", emoji: "😴", color: Colors.deepPurple),
    _VocabItem(word: "Came", meaning: "جاء", sentence: "My father came home at 5.", emoji: "🏠", color: Colors.blueGrey),
    _VocabItem(word: "Cleaned", meaning: "نظف", sentence: "I cleaned my room today.", emoji: "🧹", color: Colors.lightGreen),
    _VocabItem(word: "Helped", meaning: "ساعد", sentence: "I helped my mother in the kitchen.", emoji: "🤝", color: Colors.amber),
    _VocabItem(word: "Learnt", meaning: "تعلم", sentence: "We learnt new English words.", emoji: "🎓", color: Colors.deepOrange),
    _VocabItem(word: "Listen", meaning: "يستمع", sentence: "Listen to the teacher carefully.", emoji: "👂", color: Colors.blueAccent),
    _VocabItem(word: "School", meaning: "مدرسة", sentence: "My school is very clean.", emoji: "🏫", color: Colors.lime),
    _VocabItem(word: "Library", meaning: "مكتبة", sentence: "I went to the library to read.", emoji: "🏛️", color: Colors.tealAccent),
  ];

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.45);
    _flutterTts.setProgressHandler((text, start, end, word) {
      if (mounted && _activeSentence == text) {
        setState(() { _start = start; _end = end; });
      }
    });
    _flutterTts.setCompletionHandler(() {
      if (mounted) setState(() { _activeSentence = null; _start = 0; _end = 0; });
    });
  }

  Future<void> _speak(String text) async {
    await _flutterTts.stop();
    setState(() { _activeSentence = text; });
    await _flutterTts.speak(text);
  }

  @override
  void dispose() { _flutterTts.stop(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F5F9),
      appBar: AppBar(
        title: const Text("Vocabulary List (20 Words)", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.indigo.shade900,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Column(
        children: [
          _buildHeader(),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              itemCount: _vocabList.length,
              itemBuilder: (context, index) => _buildVocabCard(_vocabList[index]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
      decoration: BoxDecoration(
        color: Colors.indigo.shade900,
        borderRadius: const BorderRadius.only(bottomLeft: Radius.circular(25), bottomRight: Radius.circular(25)),
      ),
      child: const Text(
        "Tap to listen & track the words!",
        textAlign: TextAlign.center,
        style: TextStyle(color: Colors.white70, fontSize: 13, fontStyle: FontStyle.italic),
      ),
    );
  }

  Widget _buildVocabCard(_VocabItem item) {
    bool isBeingRead = _activeSentence == item.sentence;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: isBeingRead ? Border.all(color: item.color, width: 1.5) : null,
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8, offset: const Offset(0, 2))],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => _speak(item.sentence),
          borderRadius: BorderRadius.circular(15),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                // Emoji Icon
                Container(
                  width: 45, height: 45,
                  decoration: BoxDecoration(color: item.color.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
                  child: Center(child: Text(item.emoji, style: const TextStyle(fontSize: 22))),
                ),
                const SizedBox(width: 12),
                // Text Content
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(item.word, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: item.color)),
                          const SizedBox(width: 8),
                          Text("- ${item.meaning}", style: TextStyle(fontSize: 13, color: Colors.grey.shade600)),
                        ],
                      ),
                      const SizedBox(height: 4),
                      isBeingRead ? _buildHighlightedSentence(item.sentence) : 
                      Text(item.sentence, style: const TextStyle(fontSize: 13, color: Colors.black54), maxLines: 1, overflow: TextOverflow.ellipsis),
                    ],
                  ),
                ),
                Icon(isBeingRead ? Icons.volume_up : Icons.play_arrow_outlined, size: 20, color: isBeingRead ? item.color : Colors.grey),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHighlightedSentence(String text) {
    int safeStart = _start.clamp(0, text.length);
    int safeEnd = _end.clamp(0, text.length);
    return RichText(
      text: TextSpan(
        style: const TextStyle(fontSize: 13, color: Colors.black87),
        children: [
          TextSpan(text: text.substring(0, safeStart)),
          TextSpan(
            text: text.substring(safeStart, safeEnd),
            style: const TextStyle(color: Colors.indigo, fontWeight: FontWeight.bold, backgroundColor: Color(0xFFE8EAF6)),
          ),
          TextSpan(text: text.substring(safeEnd)),
        ],
      ),
    );
  }
}