import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class GrammarVocabulary8 extends StatefulWidget {
  const GrammarVocabulary8({super.key});

  @override
  State<GrammarVocabulary8> createState() => _GrammarVocabulary8State();
}

class _GrammarVocabulary8State extends State<GrammarVocabulary8> with SingleTickerProviderStateMixin {
  final FlutterTts _flutterTts = FlutterTts();
  late TabController _tabController;
  
  String? _currentWords;
  int? _start, _end;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _setupTts();
  }

  void _setupTts() {
    _flutterTts.setProgressHandler((String text, int start, int end, String word) {
      setState(() {
        _currentWords = text;
        _start = start;
        _end = end;
      });
    });
    _flutterTts.setCompletionHandler(() {
      setState(() {
        _currentWords = null;
        _start = null;
        _end = null;
      });
    });
  }

  Future<void> _speak(String text) async {
    await _flutterTts.stop();
    await _flutterTts.setLanguage("en-US");
    await _flutterTts.setSpeechRate(0.4);
    await _flutterTts.speak(text);
  }

  Widget _buildStoryText(String text) {
    if (_currentWords != text || _start == null || _end == null) {
      return Text(text, style: const TextStyle(fontSize: 16, height: 1.8, color: Colors.black87));
    }
    return RichText(
      text: TextSpan(
        style: const TextStyle(fontSize: 16, height: 1.8, color: Colors.black87),
        children: [
          TextSpan(text: text.substring(0, _start)),
          TextSpan(
            text: text.substring(_start!, _end),
            style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold, backgroundColor: Colors.yellowAccent),
          ),
          TextSpan(text: text.substring(_end!)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: const Text("Reading & Stories", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        centerTitle: true,
        backgroundColor: Colors.orange.shade700,
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.white,
          isScrollable: true,
          tabs: const [
            Tab(text: "Past Tense Story"),
            Tab(text: "Places Story"),
            Tab(text: "Continuous Story"),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildStoryTab(
            title: "A Busy Day Yesterday",
            englishStory: "Yesterday was a very busy day for Ali. He woke up early at six o'clock. He washed his face and had a big breakfast. Then, he walked to the bus station. He waited for ten minutes. The bus arrived at seven. Ali went to the city center. He met his friend, Ahmed. They visited the museum and saw many old things. They talked about history. At noon, they felt hungry, so they went to a small restaurant. Ali ordered a pizza and Ahmed had a burger. They finished lunch and walked in the park. Ali took many photos. In the evening, he returned home by taxi. He was tired but happy. He watched a movie and then he slept.",
            arabicTranslation: "كان يوم أمس حافلاً جداً لعلي. استيقظ باكراً في الساعة السادسة. غسل وجهه وتناول فطوراً كبيراً. ثم مشى إلى محطة الحافلات. انتظر لمدة عشر دقائق. وصلت الحافلة في السابعة. ذهب علي إلى وسط المدينة. التقى بصديقه أحمد. زاروا المتحف وشاهدوا أشياء قديمة كثيرة. تحدثوا عن التاريخ. عند الظهر، شعروا بالجوع فذهبوا إلى مطعم صغير. طلب علي بيتزا وتناول أحمد برجر. أنهوا الغداء وتمشوا في المنتزه. التقط علي صوراً كثيرة. في المساء، عاد إلى المنزل بسيارة أجرة. كان متعباً لكن سعيداً. شاهد فيلماً ثم نام.",
            color: Colors.blue,
          ),
          _buildStoryTab(
            title: "My Beautiful Neighborhood",
            englishStory: "I live in a beautiful house in the middle of the city. My house is next to a large library. In front of the library, there is a green park where children play. Behind my house, there is a tall building and a bakery. I love the smell of fresh bread every morning. To go to school, I walk across the street. There is a pharmacy on the corner. Between the pharmacy and the hospital, there is a small post office. On the table inside my room, there is a map of the neighborhood. My school is not far, it is near the supermarket. Under the big tree in the park, my friends and I usually meet. There are many interesting places in my town, and everything is close to my home.",
            arabicTranslation: "أعيش في منزل جميل في وسط المدينة. منزلي بجوار مكتبة كبيرة. أمام المكتبة، يوجد منتزه أخضر حيث يلعب الأطفال. خلف منزلي، يوجد مبنى طويل ومخبز. أحب رائحة الخبز الطازج كل صباح. للذهاب إلى المدرسة، أمشي عبر الشارع. توجد صيدلية على الزاوية. بين الصيدلية والمستشفى، يوجد مكتب بريد صغير. على الطاولة داخل غرفتي، توجد خريطة للحي. مدرستي ليست بعيدة، إنها بالقرب من السوبر ماركت. تحت الشجرة الكبيرة في المنتزه، نلتقي أنا وأصدقائي عادة. هناك العديد من الأماكن الممتعة في بلدتي، وكل شيء قريب من منزلي.",
            color: Colors.green,
          ),
          _buildStoryTab(
            title: "What Was Happening?",
            englishStory: "Last Saturday at seven o'clock, everyone was doing something. I was sitting in my room and I was studying for my English exam. My mother was cooking dinner in the kitchen. The water was boiling on the stove. My father was washing his car in the garden. My younger brothers were playing football outside. They were shouting and laughing loudly. While I was reading, the phone suddenly rang. My sister was talking to her friend on her mobile phone, so she didn't answer the door. A cat was sitting on the fence and it was watching the birds. The sun was going down and the sky was turning orange. It was a peaceful evening and everyone was enjoying their time before the rain started falling.",
            arabicTranslation: "السبت الماضي في الساعة السابعة، كان الجميع يفعل شيئاً ما. كنت جالساً في غرفتي وكنت أدرس لامتحان اللغة الإنجليزية. كانت أمي تطبخ العشاء في المطبخ. كان الماء يغلي على الموقد. كان والدي يغسل سيارته في الحديقة. كان إخوتي الصغار يلعبون كرة القدم في الخارج. كانوا يصرخون ويضحكون بصوت عالٍ. بينما كنت أقرأ، رن الهاتف فجأة. كانت أختي تتحدث إلى صديقتها على هاتفها المحمول، لذا لم تجب على الباب. كانت قطة تجلس على السياج وكانت تراقب الطيور. كانت الشمس تغرب والسماء تتحول إلى اللون البرتقالي. كان مساءً هادئاً وكان الجميع يستمتع بوقته قبل أن يبدأ المطر بالسقوط.",
            color: Colors.purple,
          ),
        ],
      ),
    );
  }

  Widget _buildStoryTab({required String title, required String englishStory, required String arabicTranslation, required Color color}) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [BoxShadow(color: color.withOpacity(0.1), blurRadius: 20, offset: const Offset(0, 5))],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(title, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: color)),
                  IconButton(
                    icon: Icon(Icons.volume_up, color: color, size: 30),
                    onPressed: () => _speak(englishStory),
                  ),
                ],
              ),
              const Divider(height: 30),
              _buildStoryText(englishStory),
              const SizedBox(height: 25),
              const Text("الترجمة:", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black45)),
              const SizedBox(height: 10),
              Text(
                arabicTranslation,
                style: const TextStyle(fontSize: 14, color: Colors.black26, height: 1.6),
                textAlign: TextAlign.right,
              ),
            ],
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    _flutterTts.stop();
    super.dispose();
  }
}