import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class WhatDidVocabulary2 extends StatefulWidget {
  const WhatDidVocabulary2({super.key});

  @override
  State<WhatDidVocabulary2> createState() => _WhatDidVocabulary2State();
}

class _WhatDidVocabulary2State extends State<WhatDidVocabulary2> {
  final FlutterTts _flutterTts = FlutterTts();
  
  String? _currentlySpeakingText;
  int _currentStart = 0;
  int _currentEnd = 0;

  // قائمة الـ 30 مفردة مع الترجمة
  final List<Map<String, String>> _vocabularyList = [
    {"emoji": "👨‍🍳", "text": "He cooked a delicious meal.", "ar": "لقد طبخ وجبة لذيذة."},
    {"emoji": "🚗", "text": "She drove to the city.", "ar": "لقد قادت السيارة إلى المدينة."},
    {"emoji": "🧹", "text": "They cleaned the house.", "ar": "لقد نظفوا المنزل."},
    {"emoji": "🌳", "text": "He planted a small tree.", "ar": "لقد زرع شجرة صغيرة."},
    {"emoji": "🎨", "text": "She painted a beautiful picture.", "ar": "لقد رسمت لوحة جميلة."},
    {"emoji": "🏊", "text": "He swam in the pool.", "ar": "لقد سبح في المسبح."},
    {"emoji": "🚲", "text": "She rode her bike yesterday.", "ar": "لقد ركبت دراجتها أمس."},
    {"emoji": "🛒", "text": "They bought some groceries.", "ar": "لقد اشتروا بعض البقالة."},
    {"emoji": "🎣", "text": "He caught a big fish.", "ar": "لقد اصطاد سمكة كبيرة."},
    {"emoji": "📝", "text": "She wrote a long letter.", "ar": "لقد كتبت رسالة طويلة."},
    {"emoji": "💤", "text": "He slept for ten hours.", "ar": "لقد نام لمدة عشر ساعات."},
    {"emoji": "🏃", "text": "She ran in the race.", "ar": "لقد ركضت في السباق."},
    {"emoji": "🍰", "text": "He ate a piece of cake.", "ar": "لقد أكل قطعة من الكعك."},
    {"emoji": "🥛", "text": "She drank some cold milk.", "ar": "لقد شربت بعض الحليب البارد."},
    {"emoji": "📷", "text": "He took many photos.", "ar": "لقد التقط الكثير من الصور."},
    {"emoji": "🎸", "text": "She played the guitar.", "ar": "لقد عزفت على الجيتار."},
    {"emoji": "📚", "text": "He read an interesting book.", "ar": "لقد قرأ كتاباً ممتعاً."},
    {"emoji": "📺", "text": "They watched an action movie.", "ar": "لقد شاهدوا فيلم أكشن."},
    {"emoji": "🏫", "text": "She went to school early.", "ar": "لقد ذهبت إلى المدرسة مبكراً."},
    {"emoji": "⚽", "text": "He played football with friends.", "ar": "لقد لعب كرة القدم مع أصدقائه."},
    {"emoji": "🧼", "text": "She washed the dirty dishes.", "ar": "لقد غسلت الأطباق المتسخة."},
    {"emoji": "📞", "text": "He talked on the phone.", "ar": "لقد تحدث على الهاتف."},
    {"emoji": "💻", "text": "She used the computer.", "ar": "لقد استخدمت الكمبيوتر."},
    {"emoji": "🎁", "text": "He gave her a nice gift.", "ar": "لقد أعطاها هدية جميلة."},
    {"emoji": "🦜", "text": "She fed the colorful bird.", "ar": "لقد أطعمت الطائر الملون."},
    {"emoji": "🛠️", "text": "He fixed the broken chair.", "ar": "لقد أصلح الكرسي المكسور."},
    {"emoji": "🧺", "text": "She did the laundry.", "ar": "لقد قامت بغسل الملابس."},
    {"emoji": "🚶", "text": "They walked in the park.", "ar": "لقد مشوا في الحديقة."},
    {"emoji": "🔑", "text": "He found his lost keys.", "ar": "لقد وجد مفاتيحه المفقودة."},
    {"emoji": "⏰", "text": "She woke up at six o'clock.", "ar": "لقد استيقظت في الساعة السادسة."},
  ];

  // قائمة الـ 5 قصص مع الترجمة
  final List<Map<String, String>> _stories = [
    {
      "title": "The Busy Chef",
      "content": "Yesterday, the chef cooked a big dinner. He washed the vegetables and fixed the table. His friends ate everything and played music.",
      "ar": "بالأمس، طبخ الطاهي عشاءً كبيراً. غسل الخضار وأصلح الطاولة. أكل أصدقاؤه كل شيء وعزفوا الموسيقى."
    },
    {
      "title": "A Day at the Park",
      "content": "Sami walked to the park. He saw a small bird and fed it some bread. Then he sat on the grass and read a story book.",
      "ar": "مشى سامي إلى الحديقة. رأى طائراً صغيراً وأطعمه بعض الخبز. ثم جلس على العشب وقرأ كتاب قصص."
    },
    {
      "title": "The Weekend Trip",
      "content": "Laila drove her car to the seaside. She swam in the blue water and took many photos. She came back home at eight o'clock.",
      "ar": "قادت ليلى سيارتها إلى شاطئ البحر. سبحت في المياه الزرقاء والتقطت الكثير من الصور. عادت إلى المنزل في الساعة الثامنة."
    },
    {
      "title": "Cleaning Day",
      "content": "They cleaned the whole house on Friday. They washed the windows and did the laundry. After that, they watched a movie on TV.",
      "ar": "نظفوا المنزل بأكمله يوم الجمعة. غسلوا النوافذ وقاموا بغسيل الملابس. بعد ذلك، شاهدوا فيلماً على التلفاز."
    },
    {
      "title": "The Missing Key",
      "content": "Ahmed lost his house key yesterday. He looked under the chair and found it. He was very happy and went out to buy some fruit.",
      "ar": "فقد أحمد مفتاح منزله بالأمس. بحث تحت الكرسي ووجده. كان سعيداً جداً وخرج ليشتري بعض الفاكهة."
    },
  ];

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.38);

    _flutterTts.setProgressHandler((String text, int start, int end, String word) {
      if (mounted && _currentlySpeakingText == text) {
        setState(() {
          _currentStart = start;
          _currentEnd = end;
        });
      }
    });

    _flutterTts.setCompletionHandler(() {
      if (mounted) {
        setState(() {
          _currentlySpeakingText = null;
        });
      }
    });
  }

  Future<void> _speak(String text) async {
    await _flutterTts.stop();
    if (mounted) {
      setState(() {
        _currentlySpeakingText = text;
        _currentStart = 0;
        _currentEnd = 0;
      });
    }
    await _flutterTts.speak(text);
  }

  Widget _buildHighlightedText(String fullText, {double fontSize = 13, TextAlign align = TextAlign.center}) {
    if (_currentlySpeakingText != fullText || _currentEnd > fullText.length) {
      return Text(
        fullText,
        textAlign: align,
        style: TextStyle(fontSize: fontSize, fontWeight: FontWeight.bold, color: Colors.black87),
      );
    }

    return RichText(
      textAlign: align,
      text: TextSpan(
        style: TextStyle(fontSize: fontSize, fontWeight: FontWeight.bold, color: Colors.black87),
        children: [
          TextSpan(text: fullText.substring(0, _currentStart)),
          TextSpan(
            text: fullText.substring(_currentStart, _currentEnd),
            style: const TextStyle(color: Colors.red, backgroundColor: Colors.yellowAccent),
          ),
          TextSpan(text: fullText.substring(_currentEnd)),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _flutterTts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F5F9),
      appBar: AppBar(
        title: const Text("Unit 8: Actions & Stories", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF0F172A),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: CustomScrollView(
        slivers: [
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(16.0),
              child: Text("Daily Actions (Past)", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: Colors.indigo)),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 1.5,
              ),
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final item = _vocabularyList[index];
                  bool isSelected = _currentlySpeakingText == item['text'];
                  return GestureDetector(
                    onTap: () => _speak(item['text']!),
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(color: isSelected ? Colors.redAccent : Colors.white, width: 2),
                        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10)],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(item['emoji']!, style: const TextStyle(fontSize: 30)),
                          const SizedBox(height: 5),
                          _buildHighlightedText(item['text']!),
                          const SizedBox(height: 4),
                          Text(
                            item['ar']!,
                            textAlign: TextAlign.center,
                            style: TextStyle(fontSize: 11, color: Colors.grey.shade400, fontWeight: FontWeight.w500),
                          ),
                        ],
                      ),
                    ),
                  );
                },
                childCount: _vocabularyList.length,
              ),
            ),
          ),
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.only(top: 30, left: 16, right: 16, bottom: 10),
              child: Text("Reading Practice", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: Colors.indigo)),
            ),
          ),
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                final story = _stories[index];
                bool isSelected = _currentlySpeakingText == story['content'];
                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: isSelected ? Colors.indigo : Colors.transparent),
                    boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10)],
                  ),
                  child: InkWell(
                    onTap: () => _speak(story['content']!),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.star, color: Colors.amber, size: 18),
                            const SizedBox(width: 8),
                            Text(story['title']!, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.indigo, fontSize: 16)),
                          ],
                        ),
                        const SizedBox(height: 10),
                        _buildHighlightedText(story['content']!, fontSize: 14, align: TextAlign.left),
                        const Divider(height: 20),
                        Text(
                          story['ar']!,
                          style: TextStyle(fontSize: 13, color: Colors.grey.shade400, height: 1.4),
                          textDirection: TextDirection.rtl,
                        ),
                      ],
                    ),
                  ),
                );
              },
              childCount: _stories.length,
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 50)),
        ],
      ),
    );
  }
}