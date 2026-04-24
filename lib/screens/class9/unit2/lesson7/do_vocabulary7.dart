import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class DoVocabulary7 extends StatefulWidget {
  const DoVocabulary7({super.key});

  @override
  State<DoVocabulary7> createState() => _DoVocabulary7State();
}

class _DoVocabulary7State extends State<DoVocabulary7> {
  final FlutterTts flutterTts = FlutterTts();

  Future<void> _speak(String text) async {
    await flutterTts.setLanguage("en-US");
    await flutterTts.setPitch(1.0);
    await flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: const Text("Polite Requests Rule", 
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: const Color(0xFFE91E63),
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. التعريف والغرض
            _buildSectionTitle("1. Definition & Purpose / التعريف والغرض"),
            _buildInfoCard(
              "تُستخدم هذه القاعدة لتحويل 'الأمر' (Imperative) إلى 'طلب' (Request). بدلاً من قول 'افعل كذا'، نستخدم هذه الصيغة لنجعل الشخص الآخر يشعر بالتقدير والاختيار.",
              Icons.info_outline,
            ),

            const SizedBox(height: 20),

            // 2. الصيغة القواعدية
            _buildSectionTitle("2. The Formula / الصيغة القواعدية"),
            _buildFormulaCard(),

            const SizedBox(height: 20),

            // 3. درجات الأدب
            _buildSectionTitle("3. Levels of Politeness / درجات الأدب"),
            _buildClickableExample("Can you...?", "ودية/غير رسمية للأصدقاء والأقارب", "Can you lend me your pen, please?"),
            _buildClickableExample("Could you...?", "رسمية وأكثر تأدباً للغرباء والمعلمين", "Could you tell me the time, please?"),
            _buildClickableExample("Would you mind...?", "الأكثر أدباً (تستخدم مع Verb + ing)", "Would you mind opening the door?"),

            const SizedBox(height: 20),

            // 4. الاستجابة
            _buildSectionTitle("4. Responding / كيفية الاستجابة"),
            _buildResponseSection(),

            const SizedBox(height: 20),

            // 5. أمثلة مقارنة
            _buildSectionTitle("5. Examples / أمثلة مقارنة"),
            _buildComparisonTable(),
            
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Text(
        title,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF2D3436)),
      ),
    );
  }

  Widget _buildInfoCard(String text, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.pink.shade50),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10)],
      ),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFFE91E63)),
          const SizedBox(width: 15),
          Expanded(child: Text(text, style: const TextStyle(fontSize: 14, height: 1.5))),
        ],
      ),
    );
  }

  Widget _buildFormulaCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Color(0xFFE91E63), Color(0xFFAD1457)]),
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Column(
        children: [
          Text(
            "Can/Could + Subject + Verb (Base) + please?",
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold, letterSpacing: 1.1),
          ),
          Divider(color: Colors.white30, height: 25),
          Text(
            "• Modal: Can / Could\n• Subject: you\n• Verb: مصدر مجرد (بدون إضافات)\n• End: please?",
            style: TextStyle(color: Colors.white70, fontSize: 13, height: 1.8),
          ),
        ],
      ),
    );
  }

  Widget _buildClickableExample(String title, String desc, String english) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: ListTile(
        onTap: () => _speak(english),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFFE91E63))),
        subtitle: Text(desc, style: const TextStyle(fontSize: 12)),
        trailing: const Icon(Icons.volume_up, color: Colors.grey),
      ),
    );
  }

  Widget _buildResponseSection() {
    return Column(
      children: [
        _buildResponseCard("Accepting (القبول)", "Sure / Of course / No problem", Colors.green),
        const SizedBox(height: 10),
        _buildResponseCard("Refusing (الرفض المهذب)", "I'm sorry, I can't. I'm busy.", Colors.orange),
      ],
    );
  }

  Widget _buildResponseCard(String title, String text, Color color) {
    return InkWell(
      onTap: () => _speak(text),
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: TextStyle(fontWeight: FontWeight.bold, color: color)),
                Text(text, style: const TextStyle(fontSize: 15)),
              ],
            ),
            Icon(Icons.volume_up, color: color, size: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildComparisonTable() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        children: [
          _buildTableRows("Imperative (أمر)", "Polite Request (طلب)", isHeader: true),
          _buildTableRows("Wash the dishes!", "Can you wash the dishes, please?"),
          _buildTableRows("Give me water!", "Could you give me some water, please?"),
          _buildTableRows("Tidy the room!", "Can you tidy the room, please?"),
        ],
      ),
    );
  }

  Widget _buildTableRows(String col1, String col2, {bool isHeader = false}) {
    return InkWell(
      onTap: isHeader ? null : () => _speak(col2),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: Colors.grey.shade100)),
          color: isHeader ? Colors.grey.shade50 : Colors.transparent,
        ),
        child: Row(
          children: [
            Expanded(child: Text(col1, style: TextStyle(fontWeight: isHeader ? FontWeight.bold : FontWeight.normal, fontSize: 12, color: isHeader ? Colors.black : Colors.red))),
            const Icon(Icons.arrow_forward, size: 12, color: Colors.grey),
            Expanded(child: Text(col2, textAlign: TextAlign.right, style: TextStyle(fontWeight: isHeader ? FontWeight.bold : FontWeight.normal, fontSize: 12, color: isHeader ? Colors.black : Colors.blue))),
          ],
        ),
      ),
    );
  }
}