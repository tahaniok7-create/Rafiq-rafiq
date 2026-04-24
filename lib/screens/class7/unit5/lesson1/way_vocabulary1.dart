import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class WayVocabulary1 extends StatefulWidget {
  const WayVocabulary1({super.key});

  @override
  State<WayVocabulary1> createState() => _WayVocabulary1State();
}

class _WayVocabulary1State extends State<WayVocabulary1> {
  final FlutterTts _flutterTts = FlutterTts();
  
  // متغير لتخزين الكلمة التي يتم نطقها حالياً لتغيير لونها
  String _activeWord = "";

  final List<String> daysOfWeek = [
    "Saturday", "Sunday", "Monday", "Tuesday", "Wednesday", "Thursday", "Friday"
  ];

  final List<String> monthsGregorian = [
    "January", "February", "March", "April", "May", "June",
    "July", "August", "September", "October", "November", "December"
  ];

  final List<String> monthsHijri = [
    "Muharram", "Safar", "Rabi' al-awwal", "Rabi' al-thani",
    "Jumada al-ula", "Jumada al-akhira", "Rajab", "Sha'ban",
    "Ramadan", "Shawwal", "Dhu al-Qi'dah", "Dhu al-Hijjah"
  ];

  Future<void> _speak(String text) async {
    setState(() => _activeWord = text); // تحديد الكلمة النشطة
    
    await _flutterTts.setLanguage("en-US");
    await _flutterTts.setPitch(1.0);
    await _flutterTts.speak(text);

    // إعادة اللون لطبيعته بعد انتهاء النطق (أو بعد فترة قصيرة)
    Future.delayed(const Duration(milliseconds: 500), () {
      if (mounted) setState(() => _activeWord = "");
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F5F9),
      appBar: AppBar(
        title: const Text("Unit 5: Vocabulary", style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.indigo,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _buildVocabularySection(
              title: "Days of the Week",
              subtitle: "7 Days",
              icon: Icons.calendar_view_week,
              items: daysOfWeek,
              baseColor: Colors.blue,
            ),
            const SizedBox(height: 25),
            _buildVocabularySection(
              title: "Gregorian Months",
              subtitle: "12 Months",
              icon: Icons.calendar_month,
              items: monthsGregorian,
              baseColor: Colors.green,
            ),
            const SizedBox(height: 25),
            _buildVocabularySection(
              title: "Hijri Months",
              subtitle: "12 Months",
              icon: Icons.star_outline_rounded,
              items: monthsHijri,
              baseColor: Colors.orange,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildVocabularySection({
    required String title,
    required String subtitle,
    required IconData icon,
    required List<String> items,
    required Color baseColor,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 5))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: baseColor.withOpacity(0.1), shape: BoxShape.circle),
                child: Icon(icon, color: baseColor),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF1E293B))),
                  Text(subtitle, style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 15),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: items.map((item) {
              // هل هذا الزر هو الذي تم الضغط عليه؟
              bool isActive = _activeWord == item;

              return InkWell(
                onTap: () => _speak(item),
                borderRadius: BorderRadius.circular(15),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  decoration: BoxDecoration(
                    // يتغير اللون إلى لون غامق عند الضغط
                    color: isActive ? baseColor : baseColor.withOpacity(0.05),
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: baseColor.withOpacity(0.2)),
                    boxShadow: isActive ? [BoxShadow(color: baseColor.withOpacity(0.3), blurRadius: 8)] : [],
                  ),
                  child: Text(
                    item,
                    style: TextStyle(
                      // يتغير لون النص إلى الأبيض عند الضغط ليكون واضحاً
                      color: isActive ? Colors.white : baseColor, 
                      fontWeight: FontWeight.w600, 
                      fontSize: 14
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}