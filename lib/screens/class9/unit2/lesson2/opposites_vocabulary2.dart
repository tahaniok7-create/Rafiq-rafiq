import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class OppositesVocabulary2 extends StatefulWidget {
  const OppositesVocabulary2({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _OppositesVocabulary2State createState() => _OppositesVocabulary2State();
}

class _OppositesVocabulary2State extends State<OppositesVocabulary2> {
  final FlutterTts flutterTts = FlutterTts();

  // تم توحيد جميع المفاتيح لتصبح (word, mean, opp, oppMean)
  final List<Map<String, String>> oppositesList = [
    {"word": "Tall", "mean": "طويل", "opp": "Short", "oppMean": "قصير"},
    {"word": "Fat", "mean": "سمين", "opp": "Thin", "oppMean": "نحيف"},
    {"word": "Big", "mean": "كبير", "opp": "Small", "oppMean": "صغير"},
    {"word": "Hot", "mean": "حار", "opp": "Cold", "oppMean": "بارد"},
    {"word": "Fast", "mean": "سريع", "opp": "Slow", "oppMean": "بطيء"},
    {"word": "Happy", "mean": "سعيد", "opp": "Sad", "oppMean": "حزين"},
    {"word": "Hard-working", "mean": "مجتهد", "opp": "Lazy", "oppMean": "كسول"},
    {"word": "Rich", "mean": "غني", "opp": "Poor", "oppMean": "فقير"},
    {"word": "Clean", "mean": "نظيف", "opp": "Dirty", "oppMean": "متسخ"},
    {"word": "Strong", "mean": "قوي", "opp": "Weak", "oppMean": "ضعيف"},
    {"word": "Early", "mean": "مبكراً", "opp": "Late", "oppMean": "متأخراً"},
    {"word": "Easy", "mean": "سهل", "opp": "Difficult", "oppMean": "صعب"},
    {"word": "New", "mean": "جديد", "opp": "Old", "oppMean": "قديم"},
    {"word": "Expensive", "mean": "غالي", "opp": "Cheap", "oppMean": "رخيص"},
    {"word": "Right", "mean": "يمين/صح", "opp": "Left/Wrong", "oppMean": "يسار/خطأ"},
    {"word": "Full", "mean": "ممتلئ", "opp": "Empty", "oppMean": "فارغ"},
    {"word": "Bright", "mean": "لامع", "opp": "Dark", "oppMean": "مظلم"},
    {"word": "Safe", "mean": "آمن", "opp": "Dangerous", "oppMean": "خطير"},
    {"word": "Young", "mean": "شاب", "opp": "Old", "oppMean": "عجوز"},
    {"word": "Beautiful", "mean": "جميل", "opp": "Ugly", "oppMean": "قبيح"},
    {"word": "Good", "mean": "جيد", "opp": "Bad", "oppMean": "سيئ"},
    {"word": "Hard", "mean": "صلب", "opp": "Soft", "oppMean": "ناعم"},
    {"word": "Heavy", "mean": "ثقيل", "opp": "Light", "oppMean": "خفيف"},
    {"word": "High", "mean": "مرتفع", "opp": "Low", "oppMean": "منخفض"},
    {"word": "Wide", "mean": "واسع", "opp": "Narrow", "oppMean": "ضيق"},
    {"word": "Near", "mean": "قريب", "opp": "Far", "oppMean": "بعيد"},
    {"word": "True", "mean": "حقيقة", "opp": "False", "oppMean": "خيال/خطأ"},
    {"word": "Open", "mean": "مفتوح", "opp": "Closed", "oppMean": "مغلق"},
    {"word": "Sweet", "mean": "حلو", "opp": "Bitter", "oppMean": "مرّ"},
    {"word": "Smart", "mean": "ذكي", "opp": "Stupid", "oppMean": "غبي"},
    {"word": "Alive", "mean": "حي", "opp": "Dead", "oppMean": "ميت"},
    {"word": "Calm", "mean": "هادئ", "opp": "Noisy", "oppMean": "مزعج"},
    {"word": "First", "mean": "الأول", "opp": "Last", "oppMean": "الأخير"},
    {"word": "Deep", "mean": "عميق", "opp": "Shallow", "oppMean": "ضحل"},
    {"word": "Kind", "mean": "لطيف", "opp": "Cruel", "oppMean": "قاسٍ"},
    {"word": "Love", "mean": "يحب", "opp": "Hate", "oppMean": "يكره"},
    {"word": "Push", "mean": "يدفع", "opp": "Pull", "oppMean": "يسحب"},
    {"word": "Top", "mean": "قمة", "opp": "Bottom", "oppMean": "قاع"},
    {"word": "Always", "mean": "دائماً", "opp": "Never", "oppMean": "أبداً"},
    {"word": "Win", "mean": "يفوز", "opp": "Lose", "oppMean": "يخسر"},
    {"word": "Polite", "mean": "مهذب", "opp": "Rude", "oppMean": "فظ"},
    {"word": "Tidy", "mean": "مرتب", "opp": "Untidy", "oppMean": "فوضوي"},
    {"word": "Hard-working", "mean": "مجتهد", "opp": "Lazy", "oppMean": "كسول"},
    {"word": "Good memory", "mean": "ذاكرة جيدة", "opp": "Bad memory", "oppMean": "ذاكرة سيئة"},
  ];

  @override
  void initState() {
    super.initState();
    flutterTts.setLanguage("en-US");
    flutterTts.setPitch(1.0);
  }

  Future<void> _speak(String text) async {
    await flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("Opposites Vocabulary - الأضداد", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.indigo,
        centerTitle: true,
      ),
      body: Column(
        children: [
          _buildHeaderInfo(),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              itemCount: oppositesList.length,
              itemBuilder: (context, index) {
                return _buildOppositeRow(oppositesList[index], index + 1);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderInfo() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      color: Colors.indigo[50],
      child: const Text(
        "انقر على الكلمة الإنجليزية لسماع نطقها الصحيح",
        textAlign: TextAlign.center,
        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.indigo),
      ),
    );
  }

  Widget _buildOppositeRow(Map<String, String> item, int number) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          children: [
            // الكلمة الأولى
            Expanded(
              child: InkWell(
                onTap: () => _speak(item['word']!),
                child: Column(
                  children: [
                    Text(item['word']!, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blue[900])),
                    Text(item['mean']!, style: TextStyle(fontSize: 14, color: Colors.grey[600])),
                  ],
                ),
              ),
            ),
            
            // أيقونة التضاد
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Column(
                children: [
                  Text("$number", style: TextStyle(color: Colors.grey[400], fontSize: 12)),
                  const Icon(Icons.compare_arrows, color: Colors.redAccent),
                ],
              ),
            ),

            // الكلمة المقابلة
            Expanded(
              child: InkWell(
                onTap: () => _speak(item['opp']!),
                child: Column(
                  children: [
                    Text(item['opp']!, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.red[900])),
                    Text(item['oppMean']!, style: TextStyle(fontSize: 14, color: Colors.grey[600])),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}