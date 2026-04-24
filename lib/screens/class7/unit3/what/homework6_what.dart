import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'dart:math' as math;

class Homework6What extends StatefulWidget {
  const Homework6What({super.key});

  @override
  State<Homework6What> createState() => _Homework6WhatState();
}

class _Homework6WhatState extends State<Homework6What> {
  final FlutterTts _tts = FlutterTts();

  // بيانات الفقرة B (التوصيل)
  final List<String> _rhymeWords = [
    'sun', 'she', 'ball', 'me', 'look', 
    'run', 'he', 'small', 'we', 'wall', 'book'
  ];
  final Map<int, int> _connections = {};
  int? _firstSelectedIndex;

  // بيانات الفقرة C (إكمال الفراغات)
  final Map<String, List<String>> _fillAnswers = {
    'he': [], 
    'ball': [], 
    'run': [], 
    'look': [], 
  };

  // بيانات الفقرة D (الألوان)
  final Set<String> _revealedColors = {};

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() async {
    await _tts.setLanguage("en-US");
    await _tts.setSpeechRate(0.4);
  }

  void _speak(String text) async {
    await _tts.stop();
    await _tts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Unit 3: Sounds & Colours", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildSectionHeader("B. Match the sounds 🔗"),
            const SizedBox(height: 10),
            _buildCircularMatchBox(), // استخدام النسخة المعدلة هنا
            
            const Divider(height: 40, thickness: 1),

            _buildSectionHeader("C. Fill the rhymes ✍️"),
            _buildFillRhymesSection(),

            const Divider(height: 40, thickness: 1),

            _buildSectionHeader("D. Find the colours 🎨"),
            _buildColorSectionList(),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      color: Colors.indigo.withOpacity(0.05),
      child: Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.indigo)),
    );
  }

  // --- الفقرة B: التوصيل (النسخة المعدلة لضمان وضوح الكلمات) ---
  Widget _buildCircularMatchBox() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 15),
      height: 400,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.indigo.shade100, width: 2),
        borderRadius: BorderRadius.circular(25),
        color: Colors.grey.shade50,
      ),
      child: LayoutBuilder(builder: (context, constraints) {
        // ✅ تقليل نصف القطر لضمان بقاء العناصر داخل حدود الصندوق
        double radius = constraints.maxWidth * 0.32;  
        Offset center = Offset(constraints.maxWidth / 2, constraints.maxHeight / 2);
        
        return Stack(
          children: [
            CustomPaint(
              size: Size(constraints.maxWidth, constraints.maxHeight),
              painter: CircularLinePainter(
                connections: _connections, 
                center: center, 
                radius: radius, 
                totalItems: _rhymeWords.length
              ),
            ),
            ...List.generate(_rhymeWords.length, (i) {
              double angle = (i * (360 / _rhymeWords.length)) * math.pi / 180;
              // ✅ توسيط الكلمات بدقة حول المحيط
              double x = center.dx + radius * math.cos(angle) - 37.5; 
              double y = center.dy + radius * math.sin(angle) - 20;  
              
              bool isConnected = _connections.containsKey(i) || _connections.containsValue(i);
              bool isSelected = _firstSelectedIndex == i;
              
              return Positioned(
                left: x, 
                top: y,
                child: GestureDetector(
                  onTap: () => _handleMatchTap(i),
                  child: Container(
                    width: 75, 
                    height: 40,
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: isSelected ? Colors.orange : (isConnected ? Colors.indigo.shade50 : Colors.white),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: isSelected ? Colors.orange : Colors.indigo.shade200,
                        width: isSelected ? 2 : 1,
                      ),
                      boxShadow: [
                        if (!isConnected && !isSelected)
                          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 4, offset: const Offset(0, 2))
                      ],
                    ),
                    // ✅ FittedBox يمنع اختفاء الحروف عبر تصغير الخط تلقائياً إذا لزم الأمر
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        _rhymeWords[i], 
                        style: TextStyle(
                          fontSize: 15, 
                          fontWeight: FontWeight.bold, 
                          color: isSelected ? Colors.white : Colors.indigo.shade900
                        ),
                      ),
                    ),
                  ),
                ),
              );
            }),
          ],
        );
      }),
    );
  }

  void _handleMatchTap(int index) {
    _speak(_rhymeWords[index]);
    setState(() {
      if (_firstSelectedIndex == null) {
        _firstSelectedIndex = index;
      } else {
        if (_firstSelectedIndex != index) {
          if (_checkRhyme(_rhymeWords[_firstSelectedIndex!], _rhymeWords[index])) {
            _connections[_firstSelectedIndex!] = index;
            _speak("Correct!");
          } else {
            _speak("No, try again");
          }
        }
        _firstSelectedIndex = null;
      }
    });
  }

  bool _checkRhyme(String w1, String w2) {
    final groups = [
      ['sun', 'run'], 
      ['he', 'she', 'me', 'we'], 
      ['ball', 'small', 'wall'], 
      ['look', 'book']
    ];
    for (var g in groups) { if (g.contains(w1) && g.contains(w2)) return true; }
    return false;
  }

  // --- الفقرة C: الفراغات التفاعلية ---
  Widget _buildFillRhymesSection() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          _buildRhymeRow("he", 3, ["she", "we", "me"]),
          _buildRhymeRow("ball", 2, ["small", "wall"]),
          _buildRhymeRow("run", 1, ["sun"]),
          _buildRhymeRow("look", 1, ["book"]),
        ],
      ),
    );
  }

  Widget _buildRhymeRow(String mainWord, int emptySlots, List<String> correctAnswers) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Text("$mainWord:", style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.indigo)),
          const SizedBox(width: 10),
          Expanded(
            child: Wrap(
              spacing: 8,
              children: List.generate(emptySlots, (index) {
                bool isFilled = _fillAnswers[mainWord]!.length > index;
                return GestureDetector(
                  onTap: () {
                    if (!isFilled) {
                      setState(() {
                        _fillAnswers[mainWord]!.add(correctAnswers[index]);
                      });
                      _speak(correctAnswers[index]);
                    }
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: isFilled ? Colors.green.shade50 : Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: isFilled ? Colors.green : Colors.grey.shade300),
                    ),
                    child: Text(
                      isFilled ? _fillAnswers[mainWord]![index] : "_______",
                      style: TextStyle(color: isFilled ? Colors.green.shade800 : Colors.grey, fontWeight: FontWeight.bold),
                    ),
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }

  // --- الفقرة D: الألوان ---
  Widget _buildColorSectionList() {
    final colorsData = [
      {"code": "yredz", "name": "red", "color": Colors.red},
      {"code": "pgreenfo", "name": "green", "color": Colors.green},
      {"code": "cblueh", "name": "blue", "color": Colors.blue},
      {"code": "dbrownl", "name": "brown", "color": Colors.brown},
      {"code": "rnblackt", "name": "black", "color": Colors.black},
      {"code": "iyellowbc", "name": "yellow", "color": Colors.orange},
    ];

    return Column(
      children: colorsData.map((data) {
        String code = data['code'] as String;
        String name = data['name'] as String;
        Color actualColor = data['color'] as Color;
        bool isRevealed = _revealedColors.contains(code);

        return ListTile(
          leading: Icon(Icons.circle, color: isRevealed ? actualColor : Colors.grey.shade300),
          title: Text(code, style: const TextStyle(fontFamily: 'monospace', letterSpacing: 2)),
          trailing: AnimatedContainer(
            duration: const Duration(milliseconds: 400),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color: isRevealed ? actualColor.withOpacity(0.1) : Colors.transparent,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              isRevealed ? name.toUpperCase() : "______",
              style: TextStyle(
                color: isRevealed ? actualColor : Colors.grey,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),
          onTap: () {
            setState(() => _revealedColors.add(code));
            _speak(name);
          },
        );
      }).toList(),
    );
  }
}

class CircularLinePainter extends CustomPainter {
  final Map<int, int> connections;
  final Offset center;
  final double radius;
  final int totalItems;
  CircularLinePainter({required this.connections, required this.center, required this.radius, required this.totalItems});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.green.withOpacity(0.6)
      ..strokeWidth = 3.0
      ..strokeCap = StrokeCap.round;
    connections.forEach((start, end) {
      double a1 = (start * (360 / totalItems)) * math.pi / 180;
      double a2 = (end * (360 / totalItems)) * math.pi / 180;
      canvas.drawLine(
        Offset(center.dx + radius * math.cos(a1), center.dy + radius * math.sin(a1)),
        Offset(center.dx + radius * math.cos(a2), center.dy + radius * math.sin(a2)),
        paint
      );
    });
  }
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}