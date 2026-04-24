import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class FirstLesson2 extends StatefulWidget {
  const FirstLesson2({super.key});

  @override
  State<FirstLesson2> createState() => _FirstLesson2State();
}

class _FirstLesson2State extends State<FirstLesson2> {
  final FlutterTts _flutterTts = FlutterTts();
  String? _highlightedWord;

  final List<Map<String, String>> _ordinalNumbers = [
    {"word": "First", "short": "1st"},
    {"word": "Second", "short": "2nd"},
    {"word": "Third", "short": "3rd"},
    {"word": "Fourth", "short": "4th"},
    {"word": "Fifth", "short": "5th"},
    {"word": "Sixth", "short": "6th"},
    {"word": "Seventh", "short": "7th"},
  ];

  @override
  void dispose() {
    _flutterTts.stop();
    super.dispose();
  }

  // دالة النطق العامة عند النقر
  Future<void> _speak(String text, {bool highlight = false}) async {
    await _flutterTts.stop(); // إيقاف أي نطق سابق
    if (highlight) setState(() => _highlightedWord = text);
    
    await _flutterTts.setLanguage("en-US");
    await _flutterTts.setSpeechRate(0.4); // سرعة هادئة للتعلم
    await _flutterTts.speak(text);
    
    if (highlight) {
      Future.delayed(const Duration(seconds: 1), () {
        if (mounted) setState(() => _highlightedWord = null);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      appBar: AppBar(
        title: const Text("Lesson: First, second..."),
        backgroundColor: const Color(0xFF0984E3),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "First, second, third, fourth . . .",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF2D3436)),
            ),
            const SizedBox(height: 20),

            // نطق فقرة الشرح عند النقر
            GestureDetector(
              onTap: () => _speak("This is a block of flats. It has got six floors."),
              child: _buildInstructionCard("This is a block of flats.\nIt has got six floors."),
            ),
            const SizedBox(height: 20),

            // رسم المبنى - ينطق الطابق عند النقر عليه
            _buildBuildingGraphic(),
            
            const SizedBox(height: 25),

            const Text("Ordinal Numbers:", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            
            // شبكة الأرقام الترتيبية
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 2.8,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemCount: _ordinalNumbers.length,
              itemBuilder: (context, index) {
                final item = _ordinalNumbers[index];
                bool isSelected = _highlightedWord == item['word'];
                
                return GestureDetector(
                  onTap: () => _speak(item['word']!, highlight: true),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    decoration: BoxDecoration(
                      color: isSelected ? Colors.amber.shade200 : Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: isSelected ? Colors.amber.shade700 : Colors.grey.shade300, width: 2),
                      boxShadow: [if(isSelected) BoxShadow(color: Colors.amber.withOpacity(0.4), blurRadius: 8)],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(item['word']!, style: TextStyle(fontSize: 17, fontWeight: isSelected ? FontWeight.bold : FontWeight.w500)),
                        const SizedBox(width: 8),
                        Text(item['short']!, style: const TextStyle(color: Colors.blueGrey, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                );
              },
            ),
            
            const SizedBox(height: 25),
            
            // ملاحظة Look! تنطق عند النقر
            GestureDetector(
              onTap: () => _speak("Look! five becomes fifth"),
              child: Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50, 
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.blue.shade100)
                ),
                child: const Row(
                  children: [
                    Icon(Icons.lightbulb_outline, color: Colors.orange, size: 28),
                    SizedBox(width: 12),
                    Text("Look!  five -> fifth", style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: Colors.blue)),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildInstructionCard(String text) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border(left: BorderSide(color: Colors.blue.shade700, width: 6)),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
      ),
      child: Stack(
        children: [
          Text(text, style: const TextStyle(fontSize: 18, height: 1.5, color: Color(0xFF2D3436))),
          const Positioned(right: 0, bottom: 0, child: Icon(Icons.volume_up, size: 20, color: Colors.grey)),
        ],
      ),
    );
  }

  Widget _buildBuildingGraphic() {
    return Center(
      child: Column(
        children: [
          ...List.generate(6, (index) {
            int floorNum = 6 - index;
            String textToSpeak = floorNum == 1 ? "First floor" : "$floorNum floor";
            String label = floorNum == 1 ? "1st (First)" : "${floorNum}th";
            
            return GestureDetector(
              onTap: () => _speak(textToSpeak),
              child: Container(
                width: 220,
                margin: const EdgeInsets.only(bottom: 3),
                padding: const EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(label, textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.blueGrey)),
              ),
            );
          }),
          GestureDetector(
            onTap: () => _speak("Ground Floor"),
            child: Container(
              width: 240,
              padding: const EdgeInsets.all(12),
              decoration: const BoxDecoration(
                color: Color(0xFF636E72),
                borderRadius: BorderRadius.vertical(bottom: Radius.circular(8)),
              ),
              child: const Text("Ground Floor", textAlign: TextAlign.center, style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
    );
  }
}