import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class SnakeLesson10 extends StatefulWidget {
  const SnakeLesson10({super.key});

  @override
  State<SnakeLesson10> createState() => _SnakeLesson10State();
}

class _SnakeLesson10State extends State<SnakeLesson10> {
  final FlutterTts _flutterTts = FlutterTts();
  final double _speechRate = 0.45;

  // متغيرات للتحكم في تلوين الكلمات
  String? _currentlySpeakingText;
  int? _currentWordStart;
  int? _currentWordEnd;

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(_speechRate);

    // معالج لتحديد مكان الكلمة التي يتم نطقها حالياً
    _flutterTts.setProgressHandler((String text, int start, int end, String word) {
      setState(() {
        _currentlySpeakingText = text;
        _currentWordStart = start;
        _currentWordEnd = end;
      });
    });

    // إعادة التعيين عند انتهاء النطق
    _flutterTts.setCompletionHandler(() {
      setState(() {
        _currentlySpeakingText = null;
      });
    });
  }

  Future<void> _speak(String text) async {
    await _flutterTts.stop();
    await _flutterTts.speak(text);
  }

  void _handleTap(String english, String arabic) {
    _speak(english);
    
    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        content: Text(
          arabic,
          textDirection: TextDirection.rtl,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color.fromARGB(255, 209, 187, 180),
        duration: const Duration(seconds: 3),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 238, 232, 223),
      appBar: AppBar(
        title: const Text("Unit 2 - Lesson 10", 
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 16)),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(15, 0, 15, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("2.14  2.15  Read and answer.  WB Pages 31 and 33", 
              style: TextStyle(color: Colors.blueGrey, fontSize: 11, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            
            const Row(
              children: [
                Text("🐍", style: TextStyle(fontSize: 35)), 
                SizedBox(width: 10),
                Text("The snake", 
                  style: TextStyle(fontSize: 30, fontWeight: FontWeight.w900, fontFamily: 'Serif')),
              ],
            ),
            const SizedBox(height: 15),

            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildLessonText(
                        "Hassan shook his young brother. 'Get up, Khalid,' he said. 'It's quarter past seven.'",
                        "هز حسن أخاه الصغير. وقال: استيقظ يا خالد، إنها السابعة والربع.",
                        ["shook", "said", "Get"]
                      ),
                      _buildLessonText(
                        "'Go away. It's too early to get up,' said Khalid.",
                        "اذهب بعيداً. الوقت مبكر جداً على الاستيقاظ، قال خالد.",
                        ["Go", "said", "get"]
                      ),
                      _buildLessonText(
                        "'OK. I'll see you when I get back,' said Hassan. 'I'm going to look for a black stork.'",
                        "حسناً. سأراك عندما أعود، قال حسن. أنا ذاهب للبحث عن طائر اللقلق الأسود.",
                        ["see", "get", "said", "going", "look"]
                      ),
                      _buildLessonText(
                        "Khalid sat up. ' Can I come?' he shouted.",
                        "جلس خالد وقال صارخاً: هل يمكنني المجيء؟",
                        ["sat", "come", "shouted"]
                      ),
                      _buildLessonText(
                        "'yes , you can . I'm going to make some sandwiches,' Hassan replied.",
                        "أجاب حسن: نعم يمكنك ذلك. سأذهب لتحضير بعض الشطائر.",
                        ["going", "make", "replied"]
                      ),
                      _buildLessonText(
                        "Half an hour later , the two boys left the house. Hassan was carrying his camera. His brother was carrying a plastic bag with food and water in it.",
                        "بعد نصف ساعة، غادر الولدان المنزل. كان حسن يحمل كاميرته، وكان أخوه يحمل كيساً بلاستيكياً فيه طعام وماء.",
                        ["left", "carrying"]
                      ),
                      _buildLessonText(
                        "'What does a black stork look like ?' asked Khalid.",
                        "سأل خالد: كيف يبدو طائر اللقلق الأسود؟",
                        ["look", "asked"]
                      ),
                      _buildLessonText(
                        "'It's a big , beautiful bird, ' said Hassan. 'It lives in Africa for half the year and it lives here for the other half'.",
                        "قال حسن: إنه طائر كبير وجميل. يعيش في أفريقيا لنصف العام ويعيش هنا في النصف الآخر.",
                        ["lives", "said"]
                      ),
                      _buildLessonText(
                        "'Is it here now?' Khalid asked .I don't know, ' Hassan replied. 'We'll see.'.",
                        "سأل خالد: هل هو هنا الآن؟ أجاب حسن: لا أعلم، سوف نرى.",
                        ["asked", "know", "see", "replied"]
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildLessonText(
                        "'Hassan, it's half past ten,' said Khalid. 'I know,' replied Hassan. 'So what?'",
                        "حسن، إنها العاشرة والنصف، قال خالد. أعرف، رد حسن. وماذا في ذلك؟",
                        ["said", "know", "replied"]
                      ),
                      _buildLessonText(
                        "'I'm tired and hot . I'm hungry and thirsty too , 'replied Khalid.'All right ,' said Hassan , smiling .'We'll stop here for a little bit.' They sat down next to a rock . Hassan handed his brother a sandwich",
                        "أجاب خالد: أنا متعب وحران، وجائع وعطش أيضاً. قال حسن مبتسماً: حسناً، سنتوقف هنا قليلاً. جلسوا بجانب صخرة وناول حسن أخاه شطيرة.",
                        ["tired", "hungry", "thirsty", "smiling", "stop", "sat", "handed"]
                      ),
                      _buildLessonText(
                        "Khalid bit into it .It's beautiful here, ' said Khalid . 'Yes, it is , 'replied Hassan.'The mountains are wonderful.'Suddenly, he put his hand on Khalid's arm. 'Look!' he whispered. Khalid looked up. 'It's a falcon,' said Hassan quietly.'Now , watch'",
                        "قضم خالد الشطيرة وقال: المكان جميل هنا. أجاب حسن: نعم، الجبال رائعة. فجأة وضع يده على ذراع خالد وهمس: انظر! نظر خالد للأعلى. قال حسن بهدوء: إنه صقر، الآن راقب.",
                        ["bit", "replied", "put", "whispered", "looked", "watch"]
                      ),
                      _buildLessonText(
                        "The falcon suddenly fell out of the sky like a stone. A few seconds later, it was up and flying again. It was carrying something",
                        "سقط الصقر فجأة من السماء مثل الحجر. بعد ثوانٍ قليلة، صعد وطار مرة أخرى وكان يحمل شيئاً ما.",
                        ["fell", "flying", "carrying"]
                      ),
                      _buildLessonText(
                        "'It looks like a hare,' said Hassan. 'There are lots of hares in the mountains.That's its lunch.'",
                        "قال حسن: يبدو كأنه أرنب بري. هناك الكثير من الأرانب في الجبال، هذا هو غداؤه.",
                        ["looks", "said", "are"]
                      ),
                      _buildLessonText(
                        "'Hare for lunch - that's better. than a cheese and tomato sand - wich,'said Khalid.'",
                        "قال خالد: أرنب للغداء! هذا أفضل من شطيرة الجبن والطماطم.",
                        ["said"]
                      ),
                    ],
                  ),
                ),
              ],
            ),          
            const Divider(height: 40, thickness: 1, color: Colors.grey),                
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  Widget _buildLessonText(String eng, String arb, List<String> verbs) {
    List<TextSpan> spans = [];
    
    // إذا كان هذا النص هو الذي يتم قراءته حالياً
    if (_currentlySpeakingText == eng && _currentWordStart != null) {
      // الكلمات قبل الكلمة الحالية
      spans.add(TextSpan(text: eng.substring(0, _currentWordStart!)));
      
      // الكلمة التي تُقرأ الآن (تلوين بخلفية صفراء أو لون مميز)
      spans.add(TextSpan(
        text: eng.substring(_currentWordStart!, _currentWordEnd),
        style: const TextStyle(
          color: Colors.blue, 
          backgroundColor: Color(0xFFFFF176),
          fontWeight: FontWeight.bold,
        ),
      ));
      
      // الكلمات بعد الكلمة الحالية
      spans.add(TextSpan(text: eng.substring(_currentWordEnd!)));
    } else {
      // النص العادي مع تلوين الأفعال بالأحمر
      List<String> words = eng.split(' ');
      for (var word in words) {
        String cleanWord = word.replaceAll(RegExp(r'[^\w]'), '');
        bool isVerb = verbs.any((v) => cleanWord.toLowerCase() == v.toLowerCase());

        spans.add(TextSpan(
          text: "$word ",
          style: TextStyle(
            color: isVerb ? Colors.red : Colors.black87,
            fontWeight: isVerb ? FontWeight.bold : FontWeight.normal,
          ),
        ));
      }
    }

    return GestureDetector(
      onTap: () => _handleTap(eng, arb),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6.0),
        child: RichText(
          text: TextSpan(
            style: const TextStyle(fontSize: 15, height: 1.6, color: Colors.black87),
            children: spans,
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _flutterTts.stop();
    super.dispose();
  }
}