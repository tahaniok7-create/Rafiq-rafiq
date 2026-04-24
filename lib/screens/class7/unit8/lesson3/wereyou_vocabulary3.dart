import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class WereYouVocabulary3 extends StatefulWidget {
  const WereYouVocabulary3({super.key});

  @override
  State<WereYouVocabulary3> createState() => _WereYouVocabulary3State();
}

class _WereYouVocabulary3State extends State<WereYouVocabulary3> {
  final FlutterTts _flutterTts = FlutterTts();

  // مصفوفة القصص (10 قصص قصيرة بالماضي البسيط)
  final List<Map<String, String>> stories = [
    {
      'en': 'Ahmed phoned his friend yesterday. They talked about the football match.',
      'ar': 'أحمد اتصل بصديقه بالأمس. لقد تحدثوا عن مباراة كرة القدم.'
    },
    {
      'en': 'Sara went shopping with her mother. They bought some new clothes.',
      'ar': 'ذهبت سارة للتسوق مع والدتها. لقد اشتروا بعض الملابس الجديدة.'
    },
    {
      'en': 'Ali helped his father in the garden. They planted a small tree.',
      'ar': 'ساعد علي والده في الحديقة. لقد زرعوا شجرة صغيرة.'
    },
    {
      'en': 'The boys played football in the park. They scored three goals.',
      'ar': 'لعب الأولاد كرة القدم في المتنزه. لقد سجلوا ثلاثة أهداف.'
    },
    {
      'en': 'I did my homework in the evening. It was very easy and fun.',
      'ar': 'لقد أديت واجبي المنزلي في المساء. كان سهلاً جداً وممتعاً.'
    },
    {
      'en': 'Mona read a story book before bed. She liked the happy ending.',
      'ar': 'قرأت منى كتاب قصص قبل النوم. لقد أحبت النهاية السعيدة.'
    },
    {
      'en': 'The family drove to the beach on Friday. They swam in the blue sea.',
      'ar': 'قادت العائلة إلى الشاطئ يوم الجمعة. لقد سبحوا في البحر الأزرق.'
    },
    {
      'en': 'We went to a restaurant for lunch. We ate delicious chicken and rice.',
      'ar': 'ذهبنا إلى مطعم لتناول الغداء. أكلنا دجاجاً وأرزاً لذيذاً.'
    },
    {
      'en': 'Salem prayed at the mosque at noon. Then he walked back home.',
      'ar': 'صلى سالم في المسجد عند الظهر. ثم عاد إلى المنزل ماشياً.'
    },
    {
      'en': 'Fatima cooked a big dinner for her family. She was very happy.',
      'ar': 'طبخت فاطمة عشاءً كبيراً لعائلتها. لقد كانت سعيدة جداً.'
    },
  ];

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  // إعدادات محرك النطق
  void _initTts() async {
    await _flutterTts.setLanguage("en-US");
    await _flutterTts.setSpeechRate(0.45); // سرعة هادئة للمبتدئين
    await _flutterTts.setPitch(1.0);
  }

  // وظيفة القراءة
  Future<void> _speak(String text) async {
    await _flutterTts.stop();
    await _flutterTts.speak(text);
  }

  // إيقاف القراءة
  Future<void> _stop() async {
    await _flutterTts.stop();
  }

  @override
  void dispose() {
    // التوقف التلقائي عند الخروج من الصفحة
    _flutterTts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F5F9),
      appBar: AppBar(
        title: const Text("Past Stories - Unit 8", style: TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xFF0F172A),
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          IconButton(
            onPressed: _stop,
            icon: const Icon(Icons.stop_circle_rounded, color: Colors.redAccent, size: 30),
            tooltip: "Stop Reading",
          )
        ],
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.indigo.withOpacity(0.1),
            child: const Row(
              children: [
                Icon(Icons.info_outline, color: Colors.indigo, size: 20),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    "Click on any card to hear the story. Follow the faded translation below.",
                    style: TextStyle(fontSize: 13, color: Colors.indigo, fontWeight: FontWeight.w500),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: stories.length,
              itemBuilder: (context, index) {
                return Card(
                  elevation: 2,
                  margin: const EdgeInsets.only(bottom: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  child: InkWell(
                    onTap: () => _speak(stories[index]['en']!),
                    borderRadius: BorderRadius.circular(15),
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              CircleAvatar(
                                backgroundColor: Colors.indigo.shade50,
                                radius: 15,
                                child: Text("${index + 1}", style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.indigo)),
                              ),
                              const SizedBox(width: 10),
                              const Icon(Icons.volume_up, color: Colors.grey, size: 18),
                            ],
                          ),
                          const SizedBox(height: 12),
                          // النص الإنجليزي (واضح)
                          Text(
                            stories[index]['en']!,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF1E293B),
                              height: 1.4,
                            ),
                          ),
                          const SizedBox(height: 8),
                          // الترجمة العربية (باهتة)
                          Text(
                            stories[index]['ar']!,
                            style: TextStyle(
                              fontSize: 15,
                              color: Colors.grey.shade400, // لون باهت
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}