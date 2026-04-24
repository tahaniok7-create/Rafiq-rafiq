import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class TimeHomework5 extends StatefulWidget {
  const TimeHomework5({super.key});

  @override
  State<TimeHomework5> createState() => _TimeHomework5State();
}

class _TimeHomework5State extends State<TimeHomework5> {
  final FlutterTts flutterTts = FlutterTts();
  final Color primaryColor = const Color(0xFF008080);

  // متغيرات لتخزين القيم المختارة أو المكتوبة
  String? selectedTime1, selectedTime2, selectedTime3, selectedTime4, selectedTime5;
  final Map<int, TextEditingController> _customControllers = {
    1: TextEditingController(),
    2: TextEditingController(),
    3: TextEditingController(),
    4: TextEditingController(),
    5: TextEditingController(),
  };

  @override
  void initState() {
    super.initState();
    flutterTts.setLanguage("en-US");
    flutterTts.setSpeechRate(0.4);
  }

  @override
  void dispose() {
    for (var controller in _customControllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  Future<void> _speak(String text) async {
    await flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Time Homework - WB Page 22",
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: primaryColor,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionHeader("A. Write the times", "أ. اكتب الأوقات (ساعتان في كل صف)"),
            const SizedBox(height: 15),
            _buildClockSolutionGrid(), 

            const SizedBox(height: 35),
            const Divider(thickness: 2),

            _buildSectionHeader("B. Answer these questions", "ب. أجب على الأسئلة التالية"),
            const SizedBox(height: 20),
            
            _buildDropdownWithCustomInput(
              1, "1. What time is it now?", "كم الساعة الآن؟", 
              ["It is nine o'clock", "It is half past ten", "It is a quarter past two", "It is five past eleven"],
              selectedTime1, (val) => setState(() => selectedTime1 = val)
            ),
            
            _buildDropdownWithCustomInput(
              2, "2. What time did you get to school this morning?", "متى وصلت إلى المدرسة هذا الصباح؟", 
              ["At seven o'clock", "At half past seven", "At a quarter to eight", "At ten past seven"],
              selectedTime2, (val) => setState(() => selectedTime2 = val)
            ),

            _buildDropdownWithCustomInput(
              3, "3. What time will you get home?", "متى ستعود إلى المنزل؟", 
              ["At one o'clock", "At half past one", "At two o'clock", "At a quarter past two"],
              selectedTime3, (val) => setState(() => selectedTime3 = val)
            ),

            _buildDropdownWithCustomInput(
              4, "4. What were you doing at half past nine last night?", "ماذا كنت تفعل في الساعة التاسعة والنصف ليلة أمس؟", 
              ["I was sleeping", "I was doing my homework", "I was watching TV", "I was reading a book"],
              selectedTime4, (val) => setState(() => selectedTime4 = val)
            ),

            _buildDropdownWithCustomInput(
              5, "5. How long does it take to get to school?", "كم يستغرق الطريق للوصول للمدرسة؟", 
              ["Ten minutes", "Twenty minutes", "Half an hour", "Fifteen minutes"],
              selectedTime5, (val) => setState(() => selectedTime5 = val)
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  // --- دوال الجزء الأول (بدون تغيير) ---
  Widget _buildSectionHeader(String eng, String arb) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(eng, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.black87)),
        Text(arb, style: TextStyle(fontSize: 16, color: Colors.teal.shade700)),
      ],
    );
  }

  Widget _buildClockSolutionGrid() {
    final List<Map<String, String>> clockAnswers = [
      {"emoji": "🕙", "en": "1. Quarter past ten", "ar": "10:15"},
      {"emoji": "🕟", "en": "2. Half past four", "ar": "4:30"},
      {"emoji": "🕜", "en": "3. Quarter to two", "ar": "1:45"},
      {"emoji": "🕕", "en": "4. Twenty past six", "ar": "6:20"},
      {"emoji": "🕒", "en": "5. Five to four", "ar": "3:55"},
      {"emoji": "🕗", "en": "6. Twenty-five past eight", "ar": "8:25"},
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 1.3,
      ),
      itemCount: clockAnswers.length,
      itemBuilder: (context, index) {
        final item = clockAnswers[index];
        return Card(
          elevation: 3,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          child: InkWell(
            onTap: () => _speak(item['en']!),
            borderRadius: BorderRadius.circular(15),
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(item['emoji']!, style: const TextStyle(fontSize: 50)),
                  const SizedBox(height: 10),
                  Text(item['en']!, textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                  const SizedBox(height: 5),
                  Text(item['ar']!, style: const TextStyle(fontSize: 12, color: Colors.blueGrey)),
                  const Spacer(),
                  const Icon(Icons.volume_up, color: Colors.teal, size: 20),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  // --- دوال الجزء الثاني المحدثة ---
  Widget _buildDropdownWithCustomInput(int id, String eng, String arb, List<String> options, String? currentVal, Function(String?) onChange) {
    bool isCustom = currentVal == "Custom";

    return Padding(
      padding: const EdgeInsets.only(bottom: 25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InkWell(
            onTap: () => _speak(eng),
            child: Text(eng, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          ),
          Text(arb, style: TextStyle(color: Colors.grey.shade600, fontSize: 14)),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.teal.withOpacity(0.3), width: 1.5),
              color: Colors.teal.withOpacity(0.02),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: isCustom ? "Custom" : currentVal,
                hint: const Text("Select or write answer"),
                isExpanded: true,
                items: [
                  ...options.map((String value) => DropdownMenuItem(value: value, child: Text(value))),
                  const DropdownMenuItem(value: "Custom", child: Text("✎ Write your own answer...", style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold))),
                ],
                onChanged: (newValue) {
                  onChange(newValue);
                  if (newValue != null && newValue != "Custom") _speak(newValue);
                },
              ),
            ),
          ),
          if (isCustom) ...[
            const SizedBox(height: 10),
            TextField(
              controller: _customControllers[id],
              decoration: InputDecoration(
                hintText: "Type your answer here...",
                prefixIcon: const Icon(Icons.edit, size: 20),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              ),
              onSubmitted: (text) => _speak(text),
            ),
          ],
        ],
      ),
    );
  }
}