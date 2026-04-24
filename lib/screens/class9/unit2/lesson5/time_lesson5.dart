import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'dart:math';

class TimeLesson5 extends StatefulWidget {
  const TimeLesson5({super.key});

  @override
  State<TimeLesson5> createState() => _TimeLesson5State();
}

class _TimeLesson5State extends State<TimeLesson5> {
  final FlutterTts flutterTts = FlutterTts();
  final Color primaryColor = const Color(0xFF008080);
  final Color clockColor = const Color(0xFFFFC1CC);

  @override
  void initState() {
    super.initState();
    flutterTts.setLanguage("en-US");
    flutterTts.setSpeechRate(0.4);
  }

  Future<void> _speak(String text) async {
    await flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Telling the Time", 
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: primaryColor,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            // 1. الجزء العلوي: الساعة التعليمية الكبيرة
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(flex: 2, child: _buildMainEducationalClock()),
                Expanded(
                  flex: 1,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildSideInfo("There are sixty seconds in a minute."),
                      const SizedBox(height: 10),
                      _buildSideInfo("There are sixty minutes in an hour."),
                      const SizedBox(height: 10),
                      _buildSideInfo("There are thirty minutes in half an hour."),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),
            _buildYellowQuestionBox("How many minutes are there in a quarter hour?"),

            const SizedBox(height: 30),
            const Text("Read these two ways of telling the time:",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            
            const SizedBox(height: 15),

            // 2. الساعات الأربع التعليمية (مع نطق الكلمات عند النقر)
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildClockItem(1, 22, "Twenty-two minutes past one", "One twenty-two"),
                  _buildClockItem(12, 45, "A quarter to one", "Twelve forty-five"),
                  _buildClockItem(12, 30, "Half past twelve", "Twelve thirty"),
                  _buildClockItem(12, 15, "A quarter past twelve", "Twelve fifteen"),
                ],
              ),
            ),

            const SizedBox(height: 30),
            const Text("Say these times in two ways:",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 15),

            // 3. شبكة الساعات الثمانية (تنطق عند النقر)
            _buildEightClocksGrid(),

            const SizedBox(height: 30),
            _buildQuestionBox("What time does school finish?", "متى تنتهي المدرسة؟"),
            
            const SizedBox(height: 20),
            const Text("Answers & Translations:", 
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.teal)),
            const Divider(),
            
            // 4. قائمة الإجابات بالكلمات مع الترجمة والنطق
            _buildTranslatedTimeList(),
          ],
        ),
      ),
    );
  }

  // بناء قائمة الإجابات بالكلمات الإنجليزية فقط
  Widget _buildTranslatedTimeList() {
    final List<Map<String, String>> timeAnswers = [
      {"en": "1. It is twelve minutes to six", "ar": "إنها الثانية عشرة دقيقة قبل السادسة (السادسة إلا ثلث و5 دقائق)"},
      {"en": "2. It is half past three", "ar": "إنها الثالثة والنصف"},
      {"en": "3. It is four minutes past eight", "ar": "إنها ثمان وأربع دقائق"},
      {"en": "4. It is twenty-five minutes past one", "ar": "إنها الواحدة وخمس وعشرون دقيقة"},
      {"en": "5. It is nine minutes to twelve", "ar": "إنها تسع دقائق قبل الثانية عشرة"},
      {"en": "6. It is sixteen minutes past nine", "ar": "إنها التاسعة وست عشرة دقيقة"},
      {"en": "7. It is a quarter to eight", "ar": "إنها الثامنة إلا ربع"},
      {"en": "8. It is a quarter past four", "ar": "إنها الرابعة والربع"},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: timeAnswers.map((item) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 6.0),
        child: InkWell(
          onTap: () => _speak(item['en']!),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(item['en']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Colors.black87)),
              Text(item['ar']!, style: TextStyle(color: Colors.grey.shade700, fontSize: 12)),
              const SizedBox(height: 4),
            ],
          ),
        ),
      )).toList(),
    );
  }

  Widget _buildEightClocksGrid() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildSimpleClockItem(5, 48, "5:48", "Twelve minutes to six"),
            _buildSimpleClockItem(3, 30, "3:30", "Half past three"),
            _buildSimpleClockItem(8, 4, "8:04", "Four minutes past eight"),
            _buildSimpleClockItem(1, 25, "1:25", "Twenty-five minutes past one"),
          ],
        ),
        const SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildSimpleClockItem(11, 51, "11:51", "Nine minutes to twelve"),
            _buildSimpleClockItem(9, 16, "9:16", "Sixteen minutes past nine"),
            _buildSimpleClockItem(7, 45, "7:45", "A quarter to eight"),
            _buildSimpleClockItem(4, 15, "4:15", "A quarter past four"),
          ],
        ),
      ],
    );
  }

  Widget _buildMainEducationalClock() {
    return SizedBox(
      height: 280,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 180, height: 180,
            decoration: BoxDecoration(
              color: clockColor.withOpacity(0.3),
              shape: BoxShape.circle,
              border: Border.all(color: Colors.pink.shade200, width: 4),
            ),
            child: Stack(
              children: [
                CustomPaint(size: const Size(180, 180), painter: ClockFacePainter()),
                const Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Text("TO", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.red)),
                      VerticalDivider(indent: 40, endIndent: 40, thickness: 2),
                      Text("PAST", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          _positionText("five", 1, 105), _positionText("ten", 2, 105),
          _positionText("quarter", 3, 105), _positionText("twenty", 4, 105),
          _positionText("twenty-five", 5, 115), _positionText("half", 6, 105),
          _positionText("twenty-five", 7, 115), _positionText("twenty", 8, 105),
          _positionText("quarter", 9, 105), _positionText("ten", 10, 105),
          _positionText("five", 11, 105),
        ],
      ),
    );
  }

  Widget _buildSideInfo(String text) {
    return InkWell(
      onTap: () => _speak(text),
      child: Text(text, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w500)),
    );
  }

  Widget _buildYellowQuestionBox(String text) {
    return InkWell(
      onTap: () => _speak(text),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(color: Colors.yellow.shade200, borderRadius: BorderRadius.circular(10), border: Border.all(color: Colors.orange)),
        child: Text(text, textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
      ),
    );
  }

  Widget _buildClockItem(int h, int m, String w1, String w2) {
    return InkWell(
      onTap: () => _speak(w1),
      child: Container(
        width: 110,
        margin: const EdgeInsets.symmetric(horizontal: 5),
        child: Column(
          children: [
            CustomPaint(size: const Size(65, 65), painter: AnalogClockPainter(h, m, clockColor)),
            const SizedBox(height: 8),
            Text(w1, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold), textAlign: TextAlign.center),
            Text(w2, style: const TextStyle(fontSize: 10, color: Colors.blueGrey), textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }

  Widget _buildSimpleClockItem(int h, int m, String digital, String spokenTime) {
    return InkWell(
      onTap: () => _speak(spokenTime),
      child: Column(
        children: [
          CustomPaint(size: const Size(60, 60), painter: AnalogClockPainter(h, m, clockColor)),
          const SizedBox(height: 4),
          Text(digital, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
        ],
      ),
    );
  }

  Widget _positionText(String text, int hour, double distance) {
    double angle = (hour * 30 - 90) * (pi / 180);
    return Transform.translate(
      offset: Offset(cos(angle) * distance, sin(angle) * distance),
      child: Text(text, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.teal)),
    );
  }

  Widget _buildQuestionBox(String eng, String arb) {
    return InkWell(
      onTap: () => _speak(eng),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(color: Colors.orange.shade50, borderRadius: BorderRadius.circular(15), border: Border.all(color: Colors.orange)),
        child: Column(children: [Text(eng, style: const TextStyle(fontWeight: FontWeight.bold)), Text(arb)]),
      ),
    );
  }
}

class ClockFacePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final textPainter = TextPainter(textDirection: TextDirection.ltr);
    for (int i = 1; i <= 12; i++) {
      double angle = (i * 30 - 90) * (pi / 180);
      textPainter.text = TextSpan(text: '$i', style: const TextStyle(color: Colors.black, fontSize: 12, fontWeight: FontWeight.bold));
      textPainter.layout();
      double x = size.width / 2 + cos(angle) * (size.width / 2 - 15) - textPainter.width / 2;
      double y = size.height / 2 + sin(angle) * (size.height / 2 - 15) - textPainter.height / 2;
      textPainter.paint(canvas, Offset(x, y));
    }
  }
  @override bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class AnalogClockPainter extends CustomPainter {
  final int hour; final int minute; final Color color;
  AnalogClockPainter(this.hour, this.minute, this.color);
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;
    canvas.drawCircle(center, radius, Paint()..color = color);
    canvas.drawCircle(center, radius, Paint()..color = Colors.black..style = PaintingStyle.stroke..strokeWidth = 1);
    double hAngle = (hour * 30 + minute * 0.5 - 90) * (pi / 180);
    canvas.drawLine(center, Offset(center.dx + cos(hAngle) * radius * 0.5, center.dy + sin(hAngle) * radius * 0.5), Paint()..strokeWidth = 3);
    double mAngle = (minute * 6 - 90) * (pi / 180);
    canvas.drawLine(center, Offset(center.dx + cos(mAngle) * radius * 0.8, center.dy + sin(mAngle) * radius * 0.8), Paint()..strokeWidth = 2);
  }
  @override bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}