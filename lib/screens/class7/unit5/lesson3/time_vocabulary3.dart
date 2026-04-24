import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class TimeVocabulary3 extends StatefulWidget {
  const TimeVocabulary3({super.key});

  @override
  State<TimeVocabulary3> createState() => _TimeVocabulary3State();
}

class _TimeVocabulary3State extends State<TimeVocabulary3> {
  final FlutterTts _flutterTts = FlutterTts();

  Future<void> _speak(String text) async {
    await _flutterTts.setLanguage("en-US");
    await _flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F4F8),
      appBar: AppBar(
        title: const Text("Unit 5: Vocabulary Lab"),
        backgroundColor: Colors.orangeAccent,
        elevation: 0,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- القسم الأول: حروف الجر ---
            _buildHeader("1. Prepositions of Time", Icons.access_time_filled),
            const SizedBox(height: 15),
            _buildPrepositionCard("IN", "Months & Years", "في", "in January / in 2026", Colors.blue),
            _buildPrepositionCard("ON", "Days & Dates", "على/في", "on Sunday / on my birthday", Colors.green),
            _buildPrepositionCard("AT", "Specific Times", "في تمام", "at 7 o'clock / at night", Colors.redAccent),

            const SizedBox(height: 35),

            // --- القسم الثاني: قراءة الساعة ---
            _buildHeader("2. Telling the Time", Icons.watch_later),
            const SizedBox(height: 15),
            _buildClockSection(),
            
            const SizedBox(height: 30),
            const Center(child: Text("Tap on any card to hear the pronunciation", style: TextStyle(color: Colors.grey, fontSize: 12))),
          ],
        ),
      ),
    );
  }

  // مكوّن العنوان
  Widget _buildHeader(String title, IconData icon) {
    return Row(
      children: [
        Icon(icon, color: Colors.orange, size: 28),
        const SizedBox(width: 10),
        Text(title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: Color(0xFF2D3436))),
      ],
    );
  }

  // مكوّن بطاقة حروف الجر
  Widget _buildPrepositionCard(String prep, String usage, String translation, String example, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        elevation: 2,
        child: InkWell(
          onTap: () => _speak("$prep. $usage. For example $example"),
          borderRadius: BorderRadius.circular(20),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(color: color.withOpacity(0.1), shape: BoxShape.circle),
                  child: Text(prep, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 18)),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(usage, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                          const SizedBox(width: 8),
                          Text("($translation)", style: TextStyle(color: Colors.grey.shade400, fontSize: 13)),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(example, style: TextStyle(color: Colors.grey.shade600, fontSize: 14, fontStyle: FontStyle.italic)),
                    ],
                  ),
                ),
                Icon(Icons.volume_up, color: color.withOpacity(0.5), size: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // مكوّن قسم الساعات
  Widget _buildClockSection() {
    return Column(
      children: [
        _buildTimeCard("07:00", "It's seven o'clock", "إنها السابعة تماماً", Colors.indigo),
        _buildTimeCard("07:15", "It's quarter past seven", "إنها السابعة والربع", Colors.teal),
        _buildTimeCard("07:30", "It's half past seven", "إنها السابعة والنصف", Colors.amber),
        _buildTimeCard("07:45", "It's quarter to eight", "إنها الثامنة إلا ربع", Colors.deepOrange),
      ],
    );
  }

  // مكوّن بطاقة الوقت
  Widget _buildTimeCard(String timeNum, String english, String arabic, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        leading: Text(timeNum, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 18)),
        title: Text(english, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        subtitle: Text(arabic, style: TextStyle(color: Colors.grey.shade400, fontSize: 13)), // ترجمة باهتة
        trailing: const Icon(Icons.play_circle_fill, color: Colors.orangeAccent),
        onTap: () => _speak(english),
      ),
    );
  }

  @override
  void dispose() {
    _flutterTts.stop();
    super.dispose();
  }
}