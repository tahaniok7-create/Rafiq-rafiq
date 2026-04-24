import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class SnakeVocabulary10 extends StatefulWidget {
  const SnakeVocabulary10({super.key});

  @override
  State<SnakeVocabulary10> createState() => _SnakeVocabulary10State();
}

class _SnakeVocabulary10State extends State<SnakeVocabulary10> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final FlutterTts _flutterTts = FlutterTts();
  String? _speakingText;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _initTts();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.45);
    _flutterTts.setCompletionHandler(() => setState(() => _speakingText = null));
  }

  Future<void> _speak(String text) async {
    setState(() => _speakingText = text);
    await _flutterTts.stop();
    await _flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F2F5),
      appBar: AppBar(
        title: const Text("Vocabulary Master", 
          style: TextStyle(color: Color(0xFF2D3436), fontWeight: FontWeight.w900, letterSpacing: 0.5)),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        bottom: TabBar(
          controller: _tabController,
          labelColor: const Color(0xFF6C5CE7),
          unselectedLabelColor: Colors.grey[400],
          indicatorWeight: 4,
          indicatorSize: TabBarIndicatorSize.label,
          indicatorColor: const Color(0xFF6C5CE7),
          tabs: const [
            Tab(text: "Meanings", icon: Icon(Icons.menu_book_rounded)),
            Tab(text: "Opposites", icon: Icon(Icons.swap_horizontal_circle_outlined)),
            Tab(text: "Definitions", icon: Icon(Icons.manage_search_rounded)),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildVocabularyList(_meanings, const Color(0xFF6C5CE7)),
          _buildVocabularyList(_opposites, const Color(0xFF00B894)),
          _buildVocabularyList(_definitions, const Color(0xFF0984E3)),
        ],
      ),
    );
  }

  Widget _buildVocabularyList(List<Map<String, String>> data, Color accentColor) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      itemCount: data.length,
      physics: const BouncingScrollPhysics(),
      itemBuilder: (context, index) {
        final item = data[index];
        bool isSpeaking = _speakingText == item['en'];
        
        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: const EdgeInsets.only(bottom: 16),
          child: InkWell(
            onTap: () => _speak(item['en']!),
            borderRadius: BorderRadius.circular(20),
            child: Container(
              padding: const EdgeInsets.all(4), // للإطار الخارجي عند التحدث
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: isSpeaking 
                    ? LinearGradient(colors: [accentColor.withOpacity(0.5), accentColor.withOpacity(0.1)])
                    : null,
              ),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [
                    BoxShadow(
                      color: isSpeaking ? accentColor.withOpacity(0.2) : Colors.black.withOpacity(0.04),
                      blurRadius: 15,
                      offset: const Offset(0, 8),
                    )
                  ],
                ),
                child: Row(
                  children: [
                    // مؤشر اللون الجانبي
                    Container(
                      width: 5,
                      height: 45,
                      decoration: BoxDecoration(
                        color: isSpeaking ? accentColor : accentColor.withOpacity(0.3),
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    const SizedBox(width: 15),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(item['en']!, 
                            style: TextStyle(
                              fontSize: 19, 
                              fontWeight: FontWeight.w800, 
                              color: isSpeaking ? accentColor : const Color(0xFF2D3436),
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(item['ar']!, 
                            style: TextStyle(
                              fontSize: 15, 
                              color: Colors.grey[600], 
                              fontStyle: FontStyle.normal,
                              fontFamily: 'Tajawal', // إذا كان متوفراً
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (item.containsKey('extra'))
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: accentColor.withOpacity(0.08),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: accentColor.withOpacity(0.1)),
                        ),
                        child: Text(item['extra']!, 
                          style: TextStyle(
                            color: accentColor, 
                            fontWeight: FontWeight.bold, 
                            fontSize: 11,
                          ),
                        ),
                      ),
                    const SizedBox(width: 10),
                    Icon(
                      isSpeaking ? Icons.pause_circle_filled_rounded : Icons.play_circle_fill_rounded, 
                      color: isSpeaking ? accentColor : Colors.grey[300],
                      size: 32,
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  final List<Map<String, String>> _meanings = [
    {'en': 'Shook', 'ar': 'هزّ / أيقظ'},
    {'en': 'Quarter past seven', 'ar': 'السابعة والربع'},
    {'en': 'Black stork', 'ar': 'اللقلق الأسود'},
    {'en': 'Sandwiches', 'ar': 'شطائر'},
    {'en': 'Mountains', 'ar': 'جبال'},
    {'en': 'Falcon', 'ar': 'صقر'},
    {'en': 'Hare', 'ar': 'أرنب بري'},
    {'en': 'Suddenly', 'ar': 'فجأة'},
    {'en': 'Whispered', 'ar': 'همس'},
    {'en': 'Carrying', 'ar': 'يحمل'},
    {'en': 'Plastic bag', 'ar': 'حقيبة بلاستيكية'},
    {'en': 'Sky', 'ar': 'سماء'},
    {'en': 'Ground', 'ar': 'الأرض'},
    {'en': 'Caught', 'ar': 'اصطاد / أمسك'},
    {'en': 'Appearance', 'ar': 'مظهر'},
    {'en': 'Description', 'ar': 'وصف'},
    {'en': 'Weight', 'ar': 'وزن'},
    {'en': 'Plant', 'ar': 'نبات / يزرع'},
    {'en': 'Visitor', 'ar': 'زائر'},
    {'en': 'Reply', 'ar': 'يرد / جواب'},
  ];

  final List<Map<String, String>> _opposites = [
    {'en': 'Fair x Unfair', 'ar': 'عادل x غير عادل'},
    {'en': 'Friendly x Unfriendly', 'ar': 'ودود x غير ودود'},
    {'en': 'Polite x Impolite', 'ar': 'مؤدب x غير مؤدب'},
    {'en': 'Fat x Thin', 'ar': 'سمين x نحيف'},
    {'en': 'Tidy x Untidy', 'ar': 'مرتب x فوضوي'},
    {'en': 'Artificial x Natural', 'ar': 'اصطناعي x طبيعي'},
    {'en': 'Remember x Forget', 'ar': 'يتذكر x ينسى'},
    {'en': 'Lazy x Hard-working', 'ar': 'كسول x مجتهد'},
    {'en': 'Helpful x Unhelpful', 'ar': 'متعاون x غير متعاون'},
    {'en': 'Young x Old', 'ar': 'شاب x عجوز'},
    {'en': 'Early x Late', 'ar': 'مبكراً x متأخراً'},
    {'en': 'Happy x Sad', 'ar': 'سعيد x حزين'},
    {'en': 'Big x Small', 'ar': 'كبير x صغير'},
    {'en': 'Hot x Cold', 'ar': 'حار x بارد'},
    {'en': 'Clean x Dirty', 'ar': 'نظيف x متسخ'},
    {'en': 'Beautiful x Ugly', 'ar': 'جميل x قبيح'},
    {'en': 'Safe x Dangerous', 'ar': 'آمن x خطير'},
    {'en': 'Rich x Poor', 'ar': 'غني x فقير'},
    {'en': 'Fast x Slow', 'ar': 'سريع x بطيء'},
    {'en': 'Correct x Incorrect', 'ar': 'صحيح x خاطئ'},
  ];

  final List<Map<String, String>> _definitions = [
    {'en': 'Come home', 'ar': 'العودة للمنزل', 'extra': 'Get back'},
    {'en': 'Try to find', 'ar': 'يحاول أن يجد', 'extra': 'Look for'},
    {'en': 'Answered', 'ar': 'أجاب', 'extra': 'Replied'},
    {'en': 'Six months', 'ar': 'ستة أشهر', 'extra': 'Half the year'},
    {'en': '10.30', 'ar': 'العاشرة والنصف', 'extra': 'Half past ten'},
    {'en': 'Looking happy', 'ar': 'يبدو سعيداً', 'extra': 'Smiling'},
    {'en': 'Very big stone', 'ar': 'حجر كبير جداً', 'extra': 'Rock'},
    {'en': 'Gave', 'ar': 'أعطى / سلّم', 'extra': 'Handed'},
    {'en': 'Talked quietly', 'ar': 'تحدث بهدوء', 'extra': 'Whispered'},
    {'en': 'Woke up', 'ar': 'توقف عن النوم', 'extra': 'Stopped sleeping'},
    {'en': 'Forest', 'ar': 'مكان به أشجار كثيرة', 'extra': 'Many trees'},
    {'en': 'Lunch', 'ar': 'وجبة منتصف النهار', 'extra': 'Midday meal'},
    {'en': 'Mountain', 'ar': 'أرض عالية جداً', 'extra': 'Very high land'},
    {'en': 'Travel', 'ar': 'ذهاب لمكان بعيد', 'extra': 'Go far away'},
    {'en': 'Brother', 'ar': 'ابن الوالدين', 'extra': 'Son of parents'},
    {'en': 'Carry', 'ar': 'يمسك ويحرك الشيء', 'extra': 'Hold and move'},
    {'en': 'See', 'ar': 'يستخدم العين', 'extra': 'Use eyes'},
    {'en': 'Time', 'ar': 'الساعات والدقائق', 'extra': 'Hours & mins'},
    {'en': 'Finish', 'ar': 'يصل للنهاية', 'extra': 'Reach the end'},
  ];

  @override
  void dispose() {
    _tabController.dispose();
    _flutterTts.stop();
    super.dispose();
  }
}