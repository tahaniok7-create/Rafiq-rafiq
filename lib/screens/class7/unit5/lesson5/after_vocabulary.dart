import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class AfterVocabulary extends StatefulWidget {
  const AfterVocabulary({super.key});

  @override
  State<AfterVocabulary> createState() => _AfterVocabularyState();
}

class _AfterVocabularyState extends State<AfterVocabulary> {
  final FlutterTts _flutterTts = FlutterTts();
  
  // متغيرات لتتبع الكلمة الحالية
  int? _currentWordStart;
  int? _currentWordEnd;
  int? _playingIndex; // لتحديد أي بطاقة يتم قراءتها حالياً

  final List<Map<String, String>> dailyHabits = [
    {"en": "I wake up at 6 AM.", "ar": "أستيقظ في السادسة صباحاً."},
    {"en": "I make my bed every morning.", "ar": "أرتب سريري كل صباح."},
    {"en": "I wash my face with cold water.", "ar": "أغسل وجهي بالماء البارد."},
    {"en": "I brush my teeth twice a day.", "ar": "أنظف أسناني مرتين في اليوم."},
    {"en": "I take a quick shower.", "ar": "آخذ حماماً سريعاً."},
    {"en": "I get dressed for work.", "ar": "أرتدي ملابسي للعمل."},
    {"en": "I comb my hair.", "ar": "أمشط شعري."},
    {"en": "I drink a glass of water.", "ar": "أشرب كوباً من الماء."},
    {"en": "I have breakfast with my family.", "ar": "أتناول الفطور مع عائلتي."},
    {"en": "I drink coffee in the morning.", "ar": "أشرب القهوة في الصباح."},
    {"en": "I check my emails.", "ar": "أتفقد بريدي الإلكتروني."},
    {"en": "I go to school by bus.", "ar": "أذهب إلى المدرسة بالحافلة."},
    {"en": "I drive my car to work.", "ar": "أقود سيارتي إلى العمل."},
    {"en": "I start working at 8 AM.", "ar": "أبدأ العمل في الثامنة صباحاً."},
    {"en": "I listen to the news.", "ar": "أستمع إلى الأخبار."},
    {"en": "I water the plants.", "ar": "أسقي النباتات."},
    {"en": "I feed my cat.", "ar": "أطعم قطتي."},
    {"en": "I exercise for thirty minutes.", "ar": "أمارس الرياضة لمدة ثلاثين دقيقة."},
    {"en": "I go for a morning run.", "ar": "أذهب للجري الصباحي."},
    {"en": "I pack my lunch box.", "ar": "أجهز حقيبة غدائي."},
    {"en": "I read a book on the train.", "ar": "أقرأ كتاباً في القطار."},
    {"en": "I take a break at noon.", "ar": "آخذ استراحة عند الظهيرة."},
    {"en": "I have lunch at the office.", "ar": "أتناول الغداء في المكتب."},
    {"en": "I call my mother every day.", "ar": "أتصل بوالدتي كل يوم."},
    {"en": "I buy groceries on my way home.", "ar": "أشتري البقالة في طريقي للمنزل."},
    {"en": "I arrive home at 5 PM.", "ar": "أصل للمنزل في الخامسة مساءً."},
    {"en": "I take off my shoes.", "ar": "أخلع حذائي."},
    {"en": "I rest on the sofa for a while.", "ar": "أرتاح على الأريكة لفترة."},
    {"en": "I cook dinner for my kids.", "ar": "أطبخ العشاء لأطفالي."},
    {"en": "I set the table.", "ar": "أجهز المائدة."},
    {"en": "I wash the dishes.", "ar": "أغسل الأطباق."},
    {"en": "I take out the trash.", "ar": "أخرج النفايات."},
    {"en": "I do my homework.", "ar": "أحل واجباتي المدرسية."},
    {"en": "I study for my exams.", "ar": "أذاكر للامتحانات."},
    {"en": "I watch TV for an hour.", "ar": "أشاهد التلفاز لمدة ساعة."},
    {"en": "I surf the internet.", "ar": "أتصفح الإنترنت."},
    {"en": "I chat with my friends online.", "ar": "أدردش مع أصدقائي عبر الإنترنت."},
    {"en": "I play video games.", "ar": "ألعب ألعاب الفيديو."},
    {"en": "I clean my room.", "ar": "أنظف غرفتي."},
    {"en": "I listen to music to relax.", "ar": "أستمع للموسيقى للاسترخاء."},
    {"en": "I write in my diary.", "ar": "أكتب في مذكراتي."},
    {"en": "I charge my phone.", "ar": "أشحن هاتفي."},
    {"en": "I set the alarm for tomorrow.", "ar": "أضبط المنبه للغد."},
    {"en": "I lock the front door.", "ar": "أقفل الباب الأمامي."},
    {"en": "I turn off the lights.", "ar": "أطفئ الأنوار."},
    {"en": "I put on my pajamas.", "ar": "أرتدي ملابس النوم."},
    {"en": "I pray before sleeping.", "ar": "أصلي قبل النوم."},
    {"en": "I meditate for ten minutes.", "ar": "أتأمل لمدة عشر دقائق."},
    {"en": "I read a story to my brother.", "ar": "أقرأ قصة لأخي."},
    {"en": "I go to sleep at 10 PM.", "ar": "أذهب للنوم في العاشرة مساءً."},
  ];

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.4); // سرعة هادئة لتناسب التلوين
    _flutterTts.setVolume(1.0);

    // هذا المعالج هو المسؤول عن تحديد الكلمة التي تُنطق حالياً
    _flutterTts.setProgressHandler((String text, int start, int end, String word) {
      setState(() {
        _currentWordStart = start;
        _currentWordEnd = end;
      });
    });

    _flutterTts.setCompletionHandler(() {
      setState(() {
        _currentWordStart = null;
        _currentWordEnd = null;
        _playingIndex = null;
      });
    });
  }

  Future<void> _speak(String text, int index) async {
    setState(() {
      _playingIndex = index;
    });
    await _flutterTts.stop();
    await _flutterTts.speak(text);
  }

  // دالة لبناء النص مع التلوين
  Widget _buildHighlightedText(String text, int index) {
    if (_playingIndex != index || _currentWordStart == null) {
      return Text(text, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.black87));
    }

    return RichText(
      text: TextSpan(
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.black87),
        children: [
          TextSpan(text: text.substring(0, _currentWordStart)),
          TextSpan(
            text: text.substring(_currentWordStart!, _currentWordEnd),
            style: const TextStyle(color: Colors.deepPurple, backgroundColor: Color(0xFFE1BEE7)),
          ),
          TextSpan(text: text.substring(_currentWordEnd!)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("Daily Habits - المفردات"),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        elevation: 0,
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            color: Colors.deepPurple,
            child: const Text(
              "Word-by-word highlighting activated!\nتفعيل تلوين الكلمات عند النطق",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w300),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: dailyHabits.length,
              itemBuilder: (context, index) {
                final habit = dailyHabits[index];
                bool isPlaying = _playingIndex == index;

                return Card(
                  elevation: isPlaying ? 4 : 2,
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                    side: BorderSide(
                      color: isPlaying ? Colors.deepPurple : Colors.transparent,
                      width: 1,
                    ),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                    leading: CircleAvatar(
                      backgroundColor: isPlaying ? Colors.deepPurple : Colors.deepPurple.shade50,
                      child: Text(
                        "${index + 1}",
                        style: TextStyle(
                          color: isPlaying ? Colors.white : Colors.deepPurple,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    title: _buildHighlightedText(habit['en']!, index),
                    subtitle: Text(
                      habit['ar']!,
                      style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                    ),
                    trailing: Icon(
                      isPlaying ? Icons.volume_up : Icons.volume_mute,
                      color: Colors.deepPurple,
                    ),
                    onTap: () => _speak(habit['en']!, index),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _flutterTts.stop();
    super.dispose();
  }
}