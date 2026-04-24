import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class GoingLesson9 extends StatefulWidget {
  const GoingLesson9({super.key});

  @override
  State<GoingLesson9> createState() => _GoingLesson9State();
}

class _GoingLesson9State extends State<GoingLesson9> {
  final FlutterTts _flutterTts = FlutterTts();
  int? _currentWordIndex; 
  String? _activeParagraphText; 
  bool _isSpeaking = false; 

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.4);

    _flutterTts.setProgressHandler((String text, int start, int end, String word) {
      setState(() {
        _activeParagraphText = text;
        _isSpeaking = true;
        _currentWordIndex = text.substring(0, start).split(RegExp(r'\s+')).length - 1;
        if (text.substring(0, start).trim().isEmpty) _currentWordIndex = 0;
      });
    });

    _flutterTts.setCompletionHandler(() {
      setState(() {
        _currentWordIndex = null;
        _activeParagraphText = null;
        _isSpeaking = false;
      });
    });

    _flutterTts.setCancelHandler(() {
      setState(() {
        _currentWordIndex = null;
        _activeParagraphText = null;
        _isSpeaking = false;
      });
    });

    _flutterTts.setPauseHandler(() {
      setState(() => _isSpeaking = false);
    });

    _flutterTts.setContinueHandler(() {
      setState(() => _isSpeaking = true);
    });
  }

  // الدالة المعدلة للتحكم الديناميكي (تشغيل -> توقف مؤقت -> استمرار)
  Future<void> _speak(String text) async {
    if (_activeParagraphText == text) {
      if (_isSpeaking) {
        // إذا كان يقرأ حالياً، نضغط للتوقف المؤقت
        await _flutterTts.pause();
      } else {
        // إذا كان متوقفاً، نضغط للاستمرار من حيث وقف
        await _flutterTts.speak(text); 
      }
    } else {
      // إذا كان النص جديداً تماماً، نبدأ من الصفر
      await _flutterTts.stop();
      setState(() {
        _activeParagraphText = text;
        _currentWordIndex = 0;
      });
      await _flutterTts.speak(text);
    }
  }

  @override
  void dispose() {
    _flutterTts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F4F8),
      appBar: AppBar(
        title: const Text('Interactive Lesson', 
          style: TextStyle(fontWeight: FontWeight.w900, color: Colors.white)),
        backgroundColor: Colors.teal[800],
        centerTitle: true,
        elevation: 10,
        shadowColor: Colors.teal.withOpacity(0.5),
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(bottom: Radius.circular(25))),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 25),
        child: Column(
          children: [
            _buildInstructionBanner(),
            const SizedBox(height: 20),
            
            _buildProfessionalCard(
              name: "Hassan",
              icon: Icons.history_edu,
              accentColor: Colors.blue[700]!,
              englishHeader: "Hassan is seventeen. His favourite school subject is history because he is interested in Yemen's past. He also loves animals. Every Friday he goes walking in the mountains. He takes photographs of birds and animals.",
              arabicHeader: "حسن يبلغ من العمر سبعة عشر عاماً. مادته الدراسية المفضلة هي التاريخ لأنه مهتم بماضي اليمن. كما أنه يحب الحيوانات. في كل يوم جمعة يذهب للمشي في الجبال. ويقوم بالتقاط صور للطيور والحيوانات.",
              content: [
                "He has a lot of photographs of foxes and hares, but he has only one of a gazelle.He saw it in the Hijaz. His favourite animal is the ibex, but he does not think that there are any ibex left in Yemen.Hassan wants to study animals. He also wants to bring the ibex back to the mountains of Yemen.",
              ],
              footer: _buildCenteredAnimalGallery(),
            ),

            const SizedBox(height: 30),

            _buildProfessionalCard(
              name: "Laila",
              icon: Icons.medical_services,
              accentColor: Colors.pink[600]!,
              englishHeader: "Laila is eighteen. Her favourite school subjects are physics and chemistry. She is interested in helping people. She is very kind and friendly.",
              arabicHeader: "ليلى تبلغ من العمر ثمانية عشر عاماً. موادها الدراسية المفضلة هي الفيزياء والكيمياء. هي مهتمة بمساعدة الناس. إنها طيبة جداً وودودة.",
              content: [
                "On Fridays, she visits a hospital. Some patients have no visitors.",
                "Laila takes flowers to these patients and she sits and talks with them.",
                "Laila is going to work in a hospital, but first she has to go to university."
              ],
            ),

            const SizedBox(height: 40),
            const Text("What are they going to be?", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.teal)),
            const SizedBox(height: 20),
            _buildInteractiveJobSection(),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildProfessionalCard({
    required String name,
    required IconData icon,
    required Color accentColor,
    required String englishHeader,
    required String arabicHeader,
    required List<String> content,
    Widget? footer,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(color: accentColor.withOpacity(0.15), blurRadius: 20, offset: const Offset(0, 10))
        ],
      ),
      child: Column(
        children: [
          _buildCardHeader(name, icon, accentColor),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildClickableText(englishHeader, accentColor),
                const SizedBox(height: 8),
                Text(arabicHeader, style: TextStyle(fontSize: 14, color: Colors.grey[600], fontStyle: FontStyle.italic)),
                const Padding(padding: EdgeInsets.symmetric(vertical: 15), child: Divider()),
                
                ...content.map((p) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: _buildClickableText(p, accentColor),
                )),
                
                if (footer != null) footer,
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCardHeader(String name, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [color, color.withOpacity(0.7)]),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.white, size: 28),
          const SizedBox(width: 15),
          Text(name, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white)),
          const Spacer(),
          // التغيير هنا: تحديث الأيقونة لتظهر حالة التشغيل أو التوقف
          Icon(_isSpeaking ? Icons.pause_circle_filled : Icons.play_circle_fill, color: Colors.white70),
        ],
      ),
    );
  }

  Widget _buildClickableText(String text, Color accent) {
    List<String> words = text.split(RegExp(r'\s+'));
    return InkWell(
      onTap: () => _speak(text),
      child: Wrap(
        children: List.generate(words.length, (index) {
          String word = words[index];
          String cleanWord = word.replaceAll(RegExp(r'[.,!?]'), "").toLowerCase();
          
          bool isCurrent = _currentWordIndex == index && _activeParagraphText == text;
          bool isSpecialVerb = ["saw", "think", "wants", "visits", "takes", "sits", "talks", "going", "go", "is", "has", "loves", "takes"].contains(cleanWord);

          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 2),
            child: Text(
              "$word ",
              style: TextStyle(
                fontSize: 17,
                height: 1.8,
                fontWeight: isCurrent || isSpecialVerb ? FontWeight.bold : FontWeight.normal,
                color: isCurrent 
                    ? Colors.orange[800] 
                    : (isSpecialVerb ? Colors.red : Colors.black87),
                decoration: isSpecialVerb ? TextDecoration.underline : TextDecoration.none,
                backgroundColor: isCurrent ? Colors.orange.withOpacity(0.2) : Colors.transparent,
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildCenteredAnimalGallery() {
    return Container(
      margin: const EdgeInsets.only(top: 20),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          const Text("Photos of Yemen's Wildlife", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blueGrey)),
          const SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildLargeAnimalItem("🦊", "Fox"),
              _buildLargeAnimalItem("🦌", "Gazelle"),
              _buildLargeAnimalItem("🐇", "Hare"),
              _buildLargeAnimalItem("🐐", "Ibex"),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLargeAnimalItem(String emoji, String name) {
    return InkWell(
      onTap: () => _speak(name), 
      child: Container(
        width: 70,
        margin: const EdgeInsets.symmetric(horizontal: 5),
        child: Column(
          children: [
            Container(
              height: 60,
              width: 60,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 5)],
              ),
              child: Center(child: Text(emoji, style: const TextStyle(fontSize: 35))),
            ),
            const SizedBox(height: 5),
            Text(name, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }

  Widget _buildInteractiveJobSection() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _buildJobCard("Hassan", Icons.pets, ["Zoologist", "Farmer", "Pilot"]),
        _buildJobCard("Laila", Icons.local_pharmacy, ["Secretary", "Police", "Doctor"]),
      ],
    );
  }

  Widget _buildJobCard(String name, IconData icon, List<String> jobs) {
    return Container(
      width: 160,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF9C4),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.orange.withOpacity(0.2)),
      ),
      child: Column(
        children: [
          Icon(icon, color: Colors.orange[800]),
          const SizedBox(height: 10),
          Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
          const Divider(),
          ...jobs.map((j) => InkWell(
            onTap: () => _speak(j),
            child: Text(j, style: const TextStyle(height: 1.8, fontSize: 15))
          )),
        ],
      ),
    );
  }

  Widget _buildInstructionBanner() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: Colors.teal[50], borderRadius: BorderRadius.circular(15)),
      child: const Row(
        children: [
          Icon(Icons.touch_app, color: Colors.teal),
          SizedBox(width: 10),
          Expanded(child: Text("Tap to play. Tap again to pause. Red verbs are highlighted for learning.", style: TextStyle(color: Colors.teal, fontSize: 13))),
        ],
      ),
    );
  }
}