import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class DoYouVocabulary3 extends StatefulWidget {
  const DoYouVocabulary3({super.key});

  @override
  State<DoYouVocabulary3> createState() => _DoYouVocabulary3State();
}

class _DoYouVocabulary3State extends State<DoYouVocabulary3> {
  final FlutterTts _flutterTts = FlutterTts();

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.4); 
    _flutterTts.setPitch(1.1);
  }

  Future<void> _speak(String text) async {
    await _flutterTts.stop();
    await _flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Unit 4: Vocabulary Lab", 
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black87)),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. قسم أدوات النكرة والقواعد - تم توسيع الشرح البصري
            _buildSectionTitle("1. Grammar Tools (a / an / some)"),
            const SizedBox(height: 15),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildGrammarCircle("a", "b, c, d..."),
                _buildGrammarCircle("an", "a, e, i, o, u"),
                _buildGrammarCircle("some", "Water/Rice"),
              ],
            ),
            
            const SizedBox(height: 35),

            // 2. قسم طريقة الطلب - تم إضافة أمثلة متنوعة (فواكه، سوائل، وجبات)
            _buildSectionTitle("2. How to Request (Politely)"),
            const Text("Tap to hear the sentence:", style: TextStyle(color: Colors.grey, fontSize: 14)),
            const SizedBox(height: 15),
            _buildRequestTile("I'd like a banana, please.", "أرغب بموزة واحدة، من فضلك."),
            _buildRequestTile("Can I have an apple?", "هل يمكنني الحصول على تفاحة؟"),
            _buildRequestTile("I want some milk, please.", "أريد بعض الحليب من فضلك."),
            _buildRequestTile("I'd like an orange juice.", "أريد عصير برتقال."),
            _buildRequestTile("Can I have some chicken?", "هل يمكنني الحصول على بعض الدجاج؟"),

            const SizedBox(height: 35),

            // 3. قسم الكلمات الخاصة - تم إضافة أمثلة إضافية لكل كلمة
            _buildSectionTitle("3. Using (Just & Yet)"),
            const SizedBox(height: 15),
            _buildSpecialWordCard("Just", "فقط", "I just want a cup of tea.", "أنا فقط أريد كوباً من الشاي."),
            _buildSpecialWordCard("Just", "فقط", "He is just a child.", "إنه مجرد طفل."),
            const SizedBox(height: 10),
            _buildSpecialWordCard("Yet", "ليس بعد / حتى الآن", "I am not hungry yet.", "لست جائعاً بعد."),
            _buildSpecialWordCard("Yet", "ليس بعد / حتى الآن", "Is the food ready yet?", "هل الطعام جاهز الآن؟"),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(title, 
      style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF2D3436)));
  }

  Widget _buildGrammarCircle(String tool, String description) {
    return GestureDetector(
      onTap: () => _speak(tool == "some" ? "some is for uncountable" : tool),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: const Color(0xFF7BA8F5).withOpacity(0.1),
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0xFF7BA8F5), width: 2),
            ),
            child: Text(tool, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF7BA8F5))),
          ),
          const SizedBox(height: 8),
          Text(description, style: const TextStyle(fontSize: 12, color: Colors.black54, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  Widget _buildRequestTile(String english, String arabic) {
    return GestureDetector(
      onTap: () => _speak(english),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.green.withOpacity(0.05),
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: Colors.green.withOpacity(0.15)),
        ),
        child: Row(
          children: [
            const CircleAvatar(
              backgroundColor: Colors.green,
              radius: 18,
              child: Icon(Icons.volume_up, color: Colors.white, size: 20),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(english, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Color(0xFF2D3436))),
                  Text(arabic, style: const TextStyle(fontSize: 14, color: Colors.black45)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSpecialWordCard(String word, String trans, String example, String exArabic) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      margin: const EdgeInsets.only(bottom: 5), // تقليل الهامش لتجميع الأمثلة المتشابهة
      decoration: BoxDecoration(
        color: Colors.orange.withOpacity(0.08),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.orange.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(word, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.orange)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(color: Colors.orange.withOpacity(0.2), borderRadius: BorderRadius.circular(10)),
                child: Text(trans, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.orange)),
              ),
            ],
          ),
          Divider(height: 25, thickness: 1, color: Colors.orange.withOpacity(0.2)), 
          GestureDetector(
            onTap: () => _speak(example),
            child: Row(
              children: [
                const Icon(Icons.play_circle_fill, color: Colors.orange, size: 35),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(example, style: const TextStyle(fontSize: 16, fontStyle: FontStyle.italic, fontWeight: FontWeight.w500)),
                      Text(exArabic, style: const TextStyle(fontSize: 13, color: Colors.black54)),
                    ],
                  ),
                ),
              ],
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