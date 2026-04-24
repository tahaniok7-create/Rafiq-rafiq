import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class PeopleVocabulary3 extends StatefulWidget {
  const PeopleVocabulary3({super.key});

  @override
  State<PeopleVocabulary3> createState() => _PeopleVocabulary3State();
}

class _PeopleVocabulary3State extends State<PeopleVocabulary3> {
  final FlutterTts flutterTts = FlutterTts();
  int? currentWordIndex;
  String currentReadingText = "";
  bool isReading = false;

  final Color primaryColor = const Color(0xFF6366F1);
  final Color accentColor = const Color(0xFFF43F5E);
  final Color backgroundColor = const Color(0xFFF8FAFC);

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    flutterTts.setLanguage("en-US");
    flutterTts.setSpeechRate(0.4);

    flutterTts.setProgressHandler((text, start, end, word) {
      setState(() {
        currentReadingText = text;
        currentWordIndex = text.substring(0, start).split(RegExp(r'\s+')).length - 1;
        if (text.substring(0, start).trim().isEmpty) currentWordIndex = 0;
      });
    });

    flutterTts.setCompletionHandler(() => _stopReading());
  }

  void _stopReading() {
    setState(() {
      isReading = false;
      currentWordIndex = null;
      currentReadingText = "";
    });
    flutterTts.stop();
  }

  Future<void> _speak(String text) async {
    if (isReading && currentReadingText == text) {
      _stopReading();
    } else {
      await flutterTts.stop();
      setState(() {
        isReading = true;
        currentReadingText = text;
      });
      await flutterTts.speak(text);
    }
  }

  @override
  void dispose() {
    flutterTts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverAppBar(
            expandedHeight: 120.0,
            pinned: true,
            elevation: 0,
            backgroundColor: primaryColor,
            flexibleSpace: FlexibleSpaceBar(
              title: const Text("Rafiq Al-Talib: People", 
                style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16, color: Colors.white)),
              centerTitle: true,
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [primaryColor, primaryColor.withOpacity(0.8)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
              ),
            ),
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
            ),
          ),

          SliverPadding(
            padding: const EdgeInsets.all(20),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                
                _buildSectionHeader("Word & Opposite", Icons.swap_horiz_rounded, Colors.orange),
                _buildVocabularyGrid([
                  {"word": "Tall", "opp": "Short", "tr": "طويل × قصير"},
                  {"word": "Slim", "opp": "Fat", "tr": "نحيف × سمين"},
                  {"word": "Hard-working", "opp": "Lazy", "tr": "مجتهد × كسول"},
                  {"word": "Friendly", "opp": "Unfriendly", "tr": "ودود × غير ودود"},
                  {"word": "Cheerful", "opp": "Miserable", "tr": "مبتهج × بائس"},
                  {"word": "Polite", "opp": "Rude", "tr": "مؤدب × وقح"},
                  {"word": "Generous", "opp": "Stingy", "tr": "كريم × بخيل"},
                  {"word": "Quiet", "opp": "Noisy", "tr": "هادئ × صاخب"},
                  {"word": "Clever", "opp": "Stupid", "tr": "ذكي × غبي"},
                  {"word": "Patient", "opp": "Impatient", "tr": "صبور × نفود"},
                ], const Color.fromARGB(255, 198, 237, 143)), // لون برتقالي خفيف جداً

                _buildSectionHeader("Word & Meaning", Icons.translate_rounded, Colors.blue),
                _buildVocabularyGrid([
                  {"word": "Hard-working", "opp": "Diligent", "tr": "مجتهد = مثابر"},
                  {"word": "Slim", "opp": "Thin", "tr": "نحيف = رشيق"},
                  {"word": "Appearance", "opp": "Look", "tr": "المظهر = الشكل"},
                  {"word": "Cheerful", "opp": "Happy", "tr": "مبتهج = سعيد"},
                  {"word": "Intelligent", "opp": "Smart", "tr": "ذكي = لبيب"},
                  {"word": "Rude", "opp": "Impolite", "tr": "وقح = غير مهذب"},
                  {"word": "Helpful", "opp": "Cooperative", "tr": "متعاون = مساعد"},
                  {"word": "Tidy", "opp": "Organized", "tr": "مرتب = منظم"},
                  {"word": "Wealthy", "opp": "Rich", "tr": "ثري = غني"},
                  {"word": "Beautiful", "opp": "Pretty", "tr": "جميلة = حسناء"},
                ], const Color.fromARGB(255, 238, 203, 236)), // لون أزرق خفيف جداً

                _buildSectionHeader("Definitions", Icons.auto_awesome_rounded, Colors.purple),
                _buildDefinitionList([
                  {"w": "Character", "d": "The qualities of a person.", "tr": "الشخصية: صفات تميز الإنسان"},
                  {"w": "Helpful", "d": "Someone who likes to help.", "tr": "متعاون: شخص يحب المساعدة"},
                  {"w": "Lazy", "d": "Person who does not want to work.", "tr": "كسول: شخص لا يرغب بالعمل"},
                  {"w": "Generous", "d": "Gives more than expected.", "tr": "كريم: يعطي أكثر من المتوقع"},
                  {"w": "Polite", "d": "Behaves in a respectful way.", "tr": "مؤدب: يتصرف باحترام"},
                  {"w": "Patient", "d": "Able to stay calm easily.", "tr": "صبور: قادر على البقاء هادئاً"},
                  {"w": "Reliable", "d": "Someone you can trust.", "tr": "موثوق: شخص تعتمد عليه"},
                  {"w": "Creative", "d": "Having original ideas.", "tr": "مبدع: يمتلك أفكاراً مبتكرة"},
                  {"w": "Brave", "d": "Showing no fear at all.", "tr": "شجاع: لا يظهر أي خوف"},
                  {"w": "Honest", "d": "Someone who tells the truth.", "tr": "صادق: شخص يقول الحقيقة"},
                ], const Color.fromARGB(255, 196, 175, 219)), // لون بنفسجي خفيف جداً

                _buildSectionHeader("Detailed Descriptions", Icons.face_retouching_natural_rounded, Colors.teal),
                _buildDescriptionBox(
                  "Fatma has long black hair and brown eyes. She is very hard-working and polite.",
                  "فاطمة لديها شعر أسود طويل وعينان بنيتان، وهي مجتهدة جداً ومؤدبة.",
                  const Color(0xFFF0FDFA) // لون تيل خفيف جداً
                ),
                _buildDescriptionBox(
                  "Ali is quite short and a bit fat. He has curly hair and wears glasses. He is clever.",
                  "علي قصير القامة وسمين قليلاً، شعره مجعد ويرتدي نظارات، وهو ذكي.",
                  const Color(0xFFFDF2F8) // لون وردي خفيف جداً
                ),
                _buildDescriptionBox(
                  "Hassan is tall and slim. He is a friendly person with a great smile. He loves photography.",
                  "حسن طويل ونحيف، هو شخص ودود بابتسامة رائعة ويحب التصوير.",
                  const Color(0xFFF0F9FF)
                ),
                _buildDescriptionBox(
                  "Sara is medium height and very tidy. She is a patient teacher who helps her students.",
                  "سارة متوسطة الطول ومرتبة جداً، هي معلمة صبورة تساعد طلابها دائماً.",
                  const Color(0xFFF5F3FF)
                ),
                _buildDescriptionBox(
                  "Ahmed is a brave firefighter. He is strong and has a serious face, but he is very generous.",
                  "أحمد إطفائي شجاع، هو قوي وذو وجه جاد، لكنه كريم جداً مع الجميع.",
                  const Color(0xFFECFDF5)
                ),
                const SizedBox(height: 50),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title, IconData icon, Color color) {
    return Padding(
      padding: const EdgeInsets.only(top: 25, bottom: 15),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(width: 15),
          Text(title, style: TextStyle(fontSize: 19, fontWeight: FontWeight.w900, color: Colors.blueGrey[900])),
        ],
      ),
    );
  }

  Widget _buildVocabularyGrid(List<Map<String, String>> items, Color bgColor) {
    return Column(
      children: items.map((item) {
        String textToRead = "${item['word']} and ${item['opp']}";
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          decoration: _modernCardDecoration(bgColor),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(20),
              onTap: () => _speak(textToRead),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildTrackedText(textToRead, isBold: true),
                        const SizedBox(height: 6),
                        Text(item['tr']!, 
                          style: TextStyle(color: Colors.blueGrey[600], fontSize: 13, fontWeight: FontWeight.bold)),
                      ],
                    ),
                    Icon(Icons.volume_up_rounded, color: primaryColor.withOpacity(0.5)),
                  ],
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildDefinitionList(List<Map<String, String>> items, Color bgColor) {
    return Column(
      children: items.map((item) {
        String fullText = "${item['w']}: ${item['d']}";
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          decoration: _modernCardDecoration(bgColor),
          child: ListTile(
            contentPadding: const EdgeInsets.all(15),
            onTap: () => _speak(fullText),
            title: _buildTrackedText(fullText, isBold: true),
            subtitle: Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(item['tr']!, style: TextStyle(color: primaryColor, fontSize: 12, fontWeight: FontWeight.bold)),
            ),
            trailing: CircleAvatar(
              backgroundColor: primaryColor.withOpacity(0.1),
              child: Icon(Icons.play_arrow_rounded, color: primaryColor),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildDescriptionBox(String eng, String arb, Color bgColor) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(20),
      decoration: _modernCardDecoration(bgColor).copyWith(
        border: Border(left: BorderSide(color: accentColor, width: 5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InkWell(
            onTap: () => _speak(eng),
            child: _buildTrackedText(eng, fontSize: 15),
          ),
          const Padding(padding: EdgeInsets.symmetric(vertical: 10), child: Divider(color: Colors.black12)),
          Align(
            alignment: Alignment.centerRight,
            child: Text(arb, 
              style: const TextStyle(color: Colors.blueGrey, fontSize: 13, fontWeight: FontWeight.bold),
              textDirection: TextDirection.rtl),
          ),
        ],
      ),
    );
  }

  Widget _buildTrackedText(String text, {bool isBold = false, double fontSize = 15}) {
    final words = text.split(' ');
    bool isThisReading = isReading && currentReadingText == text;

    return Wrap(
      spacing: 4,
      children: List.generate(words.length, (index) {
        bool isCurrent = isThisReading && currentWordIndex == index;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
          decoration: BoxDecoration(
            color: isCurrent ? primaryColor : Colors.transparent,
            borderRadius: BorderRadius.circular(6),
          ),
          child: Text(
            words[index],
            style: TextStyle(
              fontSize: fontSize,
              fontWeight: isBold || isCurrent ? FontWeight.w800 : FontWeight.w500,
              color: isCurrent ? Colors.white : Colors.blueGrey[800],
            ),
          ),
        );
      }),
    );
  }

  BoxDecoration _modernCardDecoration(Color cardColor) {
    return BoxDecoration(
      color: cardColor,
      borderRadius: BorderRadius.circular(20),
      boxShadow: [
        BoxShadow(
          color: const Color(0xFF64748B).withOpacity(0.08),
          blurRadius: 10,
          offset: const Offset(0, 4),
        ),
      ],
    );
  }
}