import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class TimeVocabulary5 extends StatefulWidget {
  const TimeVocabulary5({super.key});

  @override
  State<TimeVocabulary5> createState() => _TimeVocabulary5State();
}

class _TimeVocabulary5State extends State<TimeVocabulary5> {
  final FlutterTts flutterTts = FlutterTts();
  final Color primaryColor = const Color(0xFF008080);

  @override
  void initState() {
    super.initState();
    flutterTts.setLanguage("en-US");
    flutterTts.setSpeechRate(0.4);
  }

  Future<void> _speak(String text) async {
    await flutterTts.speak(text);
  }

  final List<Map<String, String>> timeVocab = [
    {"time": "01:00", "word": "One o'clock", "ar": "الواحدة تماماً", "emoji": "🕐"},
    {"time": "02:05", "word": "Five past two", "ar": "الثانية وخمس", "emoji": "🕑"},
    {"time": "03:10", "word": "Ten past three", "ar": "الثالثة وعشر", "emoji": "🕒"},
    {"time": "04:15", "word": "Quarter past four", "ar": "الرابعة والربع", "emoji": "🕓"},
    {"time": "05:20", "word": "Twenty past five", "ar": "الخامسة وثلث", "emoji": "🕔"},
    {"time": "06:25", "word": "Twenty-five past six", "ar": "السادسة و25 د", "emoji": "🕕"},
    {"time": "07:30", "word": "Half past seven", "ar": "السابعة والنصف", "emoji": "🕖"},
    {"time": "08:35", "word": "Twenty-five to nine", "ar": "التاسعة إلا 25 د", "emoji": "🕗"},
    {"time": "09:40", "word": "Twenty to ten", "ar": "العاشرة إلا ثلث", "emoji": "🕘"},
    {"time": "10:45", "word": "Quarter to eleven", "ar": "الحادية عشر إلا ربع", "emoji": "🕙"},
    {"time": "11:50", "word": "Ten to twelve", "ar": "الثانية عشر إلا عشر", "emoji": "🕚"},
    {"time": "12:55", "word": "Five to one", "ar": "الواحدة إلا خمس", "emoji": "🕛"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: const Text("Time Vocabulary", 
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: primaryColor,
        centerTitle: true,
        elevation: 0,
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: primaryColor,
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
            child: const Column(
              children: [
                Text("How to tell the time?", 
                  style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                SizedBox(height: 5),
                Text("تعلم قراءة الوقت (ساعتان في كل صف)", 
                  style: TextStyle(color: Colors.white70, fontSize: 13)),
              ],
            ),
          ),
          
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(12),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, // ساعتان في كل صف
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.95, // التحكم في طول الكارت
              ),
              itemCount: timeVocab.length,
              itemBuilder: (context, index) {
                final item = timeVocab[index];
                return Card(
                  elevation: 3,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  child: InkWell(
                    onTap: () => _speak(item['word']!),
                    borderRadius: BorderRadius.circular(20),
                    child: Padding(
                      padding: const EdgeInsets.all(10),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(item['emoji']!, style: const TextStyle(fontSize: 45)),
                          const SizedBox(height: 8),
                          Text(
                            item['time']!,
                            style: TextStyle(
                              color: primaryColor, 
                              fontWeight: FontWeight.bold, 
                              fontSize: 18
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            item['word']!,
                            textAlign: TextAlign.center,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            item['ar']!,
                            textAlign: TextAlign.center,
                            style: const TextStyle(color: Colors.grey, fontSize: 11),
                          ),
                          const Spacer(),
                          Icon(Icons.volume_up, color: primaryColor.withOpacity(0.6), size: 20),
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