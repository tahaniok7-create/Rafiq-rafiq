import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class GardenVocabulary8 extends StatefulWidget {
  const GardenVocabulary8({super.key});

  @override
  State<GardenVocabulary8> createState() => _GardenVocabulary8State();
}

class _GardenVocabulary8State extends State<GardenVocabulary8> {
  final FlutterTts _flutterTts = FlutterTts();
  String _currentSpokenWord = "";
  String? _activeHighlightId;

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.4);

    _flutterTts.setProgressHandler((String text, int start, int end, String word) {
      setState(() => _currentSpokenWord = word.toLowerCase().replaceAll(RegExp(r'[^\w]'), ''));
    });

    _flutterTts.setCompletionHandler(() {
      setState(() {
        _currentSpokenWord = "";
        _activeHighlightId = null;
      });
    });
  }

  Future<void> _speak(String text, String id) async {
    setState(() => _activeHighlightId = id);
    await _flutterTts.speak(text);
  }

  Widget _buildHighlightableText(String text, String id, {TextStyle? baseStyle}) {
    if (_activeHighlightId != id) return Text(text, style: baseStyle);
    
    final words = text.split(' ');
    return Wrap(
      children: words.map((word) {
        bool isCurrent = _currentSpokenWord == word.toLowerCase().replaceAll(RegExp(r'[^\w]'), '');
        return Text(
          '$word ',
          style: baseStyle?.copyWith(
            color: isCurrent ? Colors.red : baseStyle.color,
            fontWeight: isCurrent ? FontWeight.bold : baseStyle.fontWeight,
            backgroundColor: isCurrent ? Colors.yellow.withOpacity(0.3) : null,
          ),
        );
      }).toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F9F7),
      appBar: AppBar(
        title: const Text('Planning a Garden • الدرس الثامن', 
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.white)),
        backgroundColor: Colors.green[800],
        centerTitle: true,
        elevation: 4,
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(bottom: Radius.circular(20))),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            _buildSectionHeader('Vocabulary & Meanings', 'المفردات ومعانيها الكاملة', Icons.eco),
            _buildFullWordList(),
            const SizedBox(height: 30),
            _buildSectionHeader('Opposites', 'الأضداد المذكورة', Icons.compare_arrows),
            _buildOppositesGrid(),
            const SizedBox(height: 30),
            _buildSectionHeader('Key Terms', 'المصطلحات الرئيسية والتعاريف', Icons.menu_book),
            _buildKeyTerms(),
            const SizedBox(height: 30),
            _buildSectionHeader('Questions', 'أسئلة الفهم والترجمة', Icons.help_center),
            _buildQuestions(),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, String sub, IconData icon) {
    return Column(
      children: [
        Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          Icon(icon, color: Colors.green[800]),
          const SizedBox(width: 10),
          Text(title, style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: Colors.green[900])),
        ]),
        Text(sub, style: const TextStyle(color: Colors.black26, fontSize: 12, fontWeight: FontWeight.bold)),
        const Divider(height: 25, thickness: 1.5, indent: 40, endIndent: 40),
      ],
    );
  }

  Widget _buildFullWordList() {
    final List<Map<String, String>> words = [
      {'w': 'Spade', 'ar': 'مجرفة / مِسحاة', 'def': 'A tool for digging soil with a flat metal blade.', 'defAr': 'أداة للحفر في التربة بشفرة معدنية مسطحة.'},
      {'w': 'Fork', 'ar': 'مِذراة', 'def': 'A tool with long metal points for breaking up soil.', 'defAr': 'أداة ذات رؤوس معدنية طويلة لتفتيت التربة.'},
      {'w': 'Hoe', 'ar': 'مِعزقة', 'def': 'A long-handled tool used to remove weeds.', 'defAr': 'أداة ذات مقبض طويل تستخدم لإزالة الأعشاب الضارة.'},
      {'w': 'Fertilizer', 'ar': 'سماد', 'def': 'Material added to soil to help plants grow.', 'defAr': 'مادة تضاف إلى التربة لمساعدة النباتات على النمو.'},
      {'w': 'Manure', 'ar': 'سماد طبيعي', 'def': 'Natural fertilizer from farm animals.', 'defAr': 'سماد طبيعي من حيوانات المزرعة.'},
      {'w': 'Seeds', 'ar': 'بذور', 'def': 'Small parts of a plant from which new plants grow.', 'defAr': 'أجزاء صغيرة من النبات تنمو منها نباتات جديدة.'},
      {'w': 'Weeds', 'ar': 'أعشاب ضارة', 'def': 'Wild plants that grow where they are not wanted.', 'defAr': 'نباتات برية تنمو في أماكن غير مرغوب فيها.'},
      {'w': 'Hose', 'ar': 'خرطوم مياه', 'def': 'A long plastic tube used to carry water.', 'defAr': 'أنبوب بلاستيكي طويل يستخدم لنقل المياه.'},
      {'w': 'Watering can', 'ar': 'مرشة مياه', 'def': 'A container with a handle and a spout for watering plants.', 'defAr': 'وعاء بمقبض وفوهة لسقي النباتات.'},
    ];

    return Column(
      children: words.map((item) {
        String id = "w_${item['w']}";
        return Card(
          elevation: 2,
          margin: const EdgeInsets.only(bottom: 12),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          child: ListTile(
            contentPadding: const EdgeInsets.all(12),
            onTap: () => _speak("${item['w']}. ${item['def']}", id),
            leading: CircleAvatar(backgroundColor: Colors.green[50], child: const Icon(Icons.volume_up, color: Colors.green)),
            title: Text(item['w']!, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.green)),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item['ar']!, style: const TextStyle(color: Colors.black38, fontSize: 13, fontWeight: FontWeight.bold)),
                const SizedBox(height: 6),
                _buildHighlightableText(item['def']!, id, baseStyle: const TextStyle(fontSize: 13, color: Colors.black87)),
                Text(item['defAr']!, style: const TextStyle(color: Colors.black26, fontSize: 11)),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildOppositesGrid() {
    final List<List<String>> ops = [
      ['Hard', 'Easy', 'صعب × سهل'],
      ['First', 'Last', 'أولاً × أخيراً'],
      ['Artificial', 'Natural', 'اصطناعي × طبيعي'],
      ['Top', 'Bottom', 'أعلى × أسفل'],
      ['Young', 'Old', 'صغير × كبير'],
      ['Hot', 'Cold', 'حار × بارد'],
      ['Give', 'Take', 'يعطي × يأخذ'],
      ['Kill', 'Save', 'يقتل × ينقذ'],
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2, childAspectRatio: 2.2, crossAxisSpacing: 10, mainAxisSpacing: 10),
      itemCount: ops.length,
      itemBuilder: (context, i) {
        String id = "op_$i";
        return Container(
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.green.shade100)),
          child: InkWell(
            onTap: () => _speak("${ops[i][0]} opposite is ${ops[i][1]}", id),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildHighlightableText("${ops[i][0]} × ${ops[i][1]}", id, baseStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                Text(ops[i][2], style: const TextStyle(fontSize: 10, color: Colors.black26, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildKeyTerms() {
    final List<Map<String, String>> terms = [
      {'t': 'Dig', 'ar': 'يحفر', 'd': 'To break up and move soil using a tool.', 'da': 'تفتيت وتحريك التربة باستخدام أداة.'},
      {'t': 'Plant', 'ar': 'يزرع', 'd': 'To put seeds or plants into the ground so they can grow.', 'da': 'وضع البذور أو النباتات في الأرض لتنمو.'},
      {'t': 'Appear', 'ar': 'يظهر', 'd': 'When the young plants start to come out of the soil.', 'da': 'عندما تبدأ النباتات الصغيرة بالخروج من التربة.'},
      {'t': 'Garden', 'ar': 'حديقة', 'd': 'A piece of land used for growing flowers or vegetables.', 'da': 'قطعة أرض تستخدم لزراعة الزهور أو الخضار.'},
      {'t': 'Soil', 'ar': 'التربة', 'd': 'The top layer of the earth in which plants grow.', 'da': 'الطبقة العليا من الأرض التي تنمو فيها النباتات.'},
    ];

    return Column(
      children: terms.map((item) {
        String id = "term_${item['t']}";
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15), border: Border(left: BorderSide(color: Colors.orange.shade400, width: 5))),
          child: InkWell(
            onTap: () => _speak("${item['t']}. ${item['d']}", id),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Text(item['t']!, style: TextStyle(fontWeight: FontWeight.bold, color: Colors.orange[800], fontSize: 17)),
                  Text(item['ar']!, style: const TextStyle(color: Colors.black26, fontWeight: FontWeight.bold)),
                ]),
                const SizedBox(height: 5),
                _buildHighlightableText(item['d']!, id, baseStyle: const TextStyle(fontSize: 13, color: Colors.black87)),
                Text(item['da']!, style: const TextStyle(color: Colors.black26, fontSize: 11)),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildQuestions() {
    final List<Map<String, String>> qs = [
      {'q': 'What do they need first?', 'ar': 'ماذا يحتاجون أولاً؟', 'a': 'They need tools (spade or fork) and fertilizer.', 'aa': 'يحتاجون للأدوات (مجرفة أو مذراة) والسماد.'},
      {'q': 'What are they going to do first?', 'ar': 'ماذا سيفعلون أولاً؟', 'a': 'They are going to read about gardening, then dig the soil.', 'aa': 'سيقرأون عن البستنة، ثم يحفرون التربة.'},
      {'q': 'When should you water the plants?', 'ar': 'متى يجب سقي النباتات؟', 'a': 'In the evening when the sun is not very hot.', 'aa': 'في المساء عندما لا تكون الشمس حارة جداً.'},
    ];

    return Column(
      children: qs.map((item) {
        String id = "q_${item['q']}";
        return Container(
          margin: const EdgeInsets.only(bottom: 15),
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(color: Colors.blue.withOpacity(0.05), borderRadius: BorderRadius.circular(15), border: Border.all(color: Colors.blue.withOpacity(0.1))),
          child: InkWell(
            onTap: () => _speak("${item['q']}. Answer: ${item['a']}", id),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHighlightableText(item['q']!, id, baseStyle: const TextStyle(fontWeight: FontWeight.bold, color: Colors.blue, fontSize: 15)),
                Text(item['ar']!, style: const TextStyle(color: Colors.black26, fontSize: 12, fontWeight: FontWeight.bold)),
                const Divider(height: 20),
                Text(item['a']!, style: const TextStyle(color: Colors.black87, fontWeight: FontWeight.w500)),
                Text(item['aa']!, style: const TextStyle(color: Colors.black26, fontSize: 11)),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}