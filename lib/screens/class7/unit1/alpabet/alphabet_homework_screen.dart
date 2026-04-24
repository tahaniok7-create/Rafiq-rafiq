import 'package:flutter/material.dart'; // مكتبة واجهة المستخدم
import 'package:flutter_tts/flutter_tts.dart'; // مكتبة نطق النصوص
import 'dart:math' as math; // مكتبة العمليات الحسابية (تستخدم لحساب زوايا الدائرة)

class AlphabetHomeworkScreen extends StatefulWidget {
  const AlphabetHomeworkScreen({super.key});

  @override
  State<AlphabetHomeworkScreen> createState() => _AlphabetHomeworkScreenState();
}

// استخدام SingleTickerProviderStateMixin لدعم الـ TabController (الألسنة)
class _AlphabetHomeworkScreenState extends State<AlphabetHomeworkScreen> with SingleTickerProviderStateMixin {
  final FlutterTts _tts = FlutterTts(); // تعريف محرك النطق
  late TabController _tabController; // متحكم الألسنة (Match و Look & Say)

  // بيانات الحروف لـ 6 صناديق، كل صندوق يحتوي على 8 حروف موزعة دائرياً
  final List<List<String>> _letterGroups = [
    ['b', 'p', 's', 'd', 'b', 's', 'q', 'd'],
    ['a', 'p', 'c', 'a', 'q', 'o', 'p', 'q'],
    ['o', 'c', 'o', 'k', 'x', 'e', 'c', 'x'],
    ['e', 'k', 'm', 'l', 'k', 'e', 'n', 'l'],
    ['m', 'u', 'n', 'r', 'n', 'm', 'u', 'v'],
    ['r', 'j', 'v', 'i', 'y', 'v', 'r', 'i'],
  ];

  // قائمة المفردات مع أيقوناتها (تستخدم في الصفحة الثانية)
  final List<Map<String, String>> _vocabulary = [
    {"name": "Chair", "icon": "🪑"},
    {"name": "Bag", "icon": "🎒"},
    {"name": "Bicycle", "icon": "🚲"},
    {"name": "Book", "icon": "📖"},
    {"name": "Desk", "icon": "🗄️"},
    {"name": "Bus", "icon": "🚌"},
    {"name": "Car", "icon": "🚗"},
    {"name": "Plane", "icon": "✈️"},
    {"name": "Pen", "icon": "🖊️"},
    {"name": "Pencil", "icon": "✏️"},
    {"name": "Table", "icon": "🪑"},
    {"name": "Eraser", "icon": "🧹"},
    {"name": "Ruler", "icon": "📏"},
    {"name": "Boat", "icon": "⛵"},
    {"name": "Phone", "icon": "📞"},
  ];

  // تخزين التوصيلات لكل صندوق (الربط بين مؤشر الحرف الأول ومؤشر الحرف الثاني)
  final List<Map<int, int>> _connections = List.generate(6, (_) => {});
  int? _firstSelectedIndex; // تخزين مؤشر الحرف الأول الذي تم الضغط عليه
  int? _activeBoxIndex; // تخزين رقم الصندوق النشط حالياً
  String _selectedVocab = ""; // الكلمة المختارة في قسم المفردات

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this); // إعداد الألسنة ليكون عددهم 2
    _initTts(); // تهيئة محرك النطق
    
    // نطق ترحيبي عند فتح الصفحة
    Future.delayed(const Duration(milliseconds: 500), () {
      _speak("Unit 1 Homework. One point ten: Look and say.");
    });
  }

  // ضبط إعدادات الصوت
  void _initTts() async {
    await _tts.setLanguage("en-US"); // اللغة الإنجليزية
    await _tts.setSpeechRate(0.4); // السرعة
    await _tts.setPitch(1.0); // النبرة
  }

  // دالة النطق العام
  void _speak(String text) async {
    await _tts.stop(); // إيقاف أي صوت حالي
    await _tts.speak(text); // نطق النص الجديد
  }

  @override
  Widget build(BuildContext context) {
    const Color primaryBlue = Color(0xFF0D47A1);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const BackButton(color: Colors.black),
        title: GestureDetector(
          onTap: () => _speak("Unit 1 Homework"),
          child: const Text("Unit 1 - Homework", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        ),
        // شريط الألسنة العلوي
        bottom: TabBar(
          controller: _tabController,
          labelColor: primaryBlue,
          unselectedLabelColor: Colors.grey,
          indicatorColor: primaryBlue,
          indicatorWeight: 3,
          tabs: const [
            Tab(text: "1.2 Match"), // التبويب الأول
            Tab(text: "1.10 Look & Say"), // التبويب الثاني
          ],
        ),
      ),
      // عرض المحتوى بناءً على التبويب المختار
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildMatchPage(primaryBlue), // صفحة التوصيل
          _buildLookAndSayPage(primaryBlue), // صفحة المفردات
        ],
      ),
    );
  }

  // بناء صفحة التوصيل (1.2 Match)
  Widget _buildMatchPage(Color color) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: InkWell(
            onTap: () => _speak("One point two, Match the letters"),
            child: const Text("1.2 Match the letters.", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blueGrey)),
          ),
        ),
        Expanded(
          child: GridView.builder(
            padding: const EdgeInsets.all(10),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2, // صندوقين في كل سطر
              childAspectRatio: 0.95,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
            ),
            itemCount: 6,
            itemBuilder: (context, index) => _buildLetterBox(index), // بناء كل صندوق حروف
          ),
        ),
        _buildClearButton(), // زر إعادة الضبط
      ],
    );
  }

  // بناء صفحة المفردات (1.10 Look & Say)
  Widget _buildLookAndSayPage(Color color) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(12.0),
          child: InkWell(
            onTap: () => _speak("One point ten, Look and say"),
            child: const Text("1.10 Look and say.", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          ),
        ),
        Expanded(
          child: GridView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3, // 3 أعمدة للمفردات
              mainAxisSpacing: 15,
              crossAxisSpacing: 15,
              childAspectRatio: 0.95,
            ),
            itemCount: _vocabulary.length,
            itemBuilder: (context, index) {
              String name = _vocabulary[index]['name']!;
              bool isSelected = _selectedVocab == name; // فحص هل الكلمة مختارة؟
              return GestureDetector(
                onTap: () {
                  setState(() => _selectedVocab = name); // تحديث الحالة للتلوين
                  _speak(name); // نطق اسم العنصر
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  decoration: BoxDecoration(
                    // ignore: deprecated_member_use
                    color: isSelected ? color.withOpacity(0.05) : Colors.grey.shade50,
                    border: Border.all(color: isSelected ? color : Colors.grey.shade300, width: 2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(_vocabulary[index]['icon']!, style: const TextStyle(fontSize: 35)),
                      const SizedBox(height: 4),
                      Text(name, 
                        style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: isSelected ? color : Colors.black87),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  // رسم صندوق الحروف (الدائرة التي تحتوي حروفاً)
  Widget _buildLetterBox(int boxIndex) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black45, width: 1.0),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Stack(
        children: [
          // رقم الصندوق في الزاوية
          Positioned(top: 2, left: 4, child: Text("${boxIndex + 1}", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12))),
          LayoutBuilder(builder: (context, constraints) {
            double radius = constraints.maxWidth * 0.35; // حساب نصف قطر الدائرة
            Offset center = Offset(constraints.maxWidth / 2, constraints.maxHeight / 2); // نقطة المنتصف

            return Stack(
              children: [
                // رسم الخطوط الواصلة بين الحروف
                CustomPaint(
                  size: Size(constraints.maxWidth, constraints.maxHeight),
                  painter: LinePainter(
                    connections: _connections[boxIndex],
                    center: center,
                    radius: radius,
                    getColor: _getPairColor,
                  ),
                ),
                // توزيع 8 حروف بشكل دائري
                ...List.generate(8, (i) {
                  double angle = (i * 45) * math.pi / 180; // حساب زاوية كل حرف
                  double x = center.dx + radius * math.cos(angle) - 13; // موقع X
                  double y = center.dy + radius * math.sin(angle) - 13; // موقع Y

                  bool isConnected = _connections[boxIndex].containsKey(i); // هل الحرف موصل؟
                  bool isSelected = _firstSelectedIndex == i && _activeBoxIndex == boxIndex; // هل تم الضغط عليه حالياً؟

                  return Positioned(
                    left: x, top: y,
                    child: GestureDetector(
                      onTapDown: (_) => _handleTap(boxIndex, i), // معالجة اللمس
                      child: Container(
                        width: 26, height: 26,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          // ignore: deprecated_member_use
                          color: isConnected ? _getPairColor(i).withOpacity(0.15) : (isSelected ? Colors.orange.shade50 : Colors.white),
                        ),
                        child: Text(_letterGroups[boxIndex][i], 
                          style: TextStyle(
                            fontSize: 18, 
                            fontWeight: FontWeight.bold,
                            color: isConnected ? _getPairColor(i) : (isSelected ? Colors.orange : Colors.black),
                          )),
                      ),
                    ),
                  );
                }),
              ],
            );
          }),
        ],
      ),
    );
  }

  // توليد ألوان مختلفة للتوصيلات
  Color _getPairColor(int index) {
    List<Color> colors = [Colors.red, Colors.blue, Colors.green, Colors.orange, Colors.purple, Colors.teal, Colors.pink, Colors.brown];
    return colors[index % colors.length];
  }

  // منطق معالجة الضغط على الحروف (الحل والتوصيل)
  void _handleTap(int boxIndex, int letterIndex) {
    String letter = _letterGroups[boxIndex][letterIndex];
    _speak(letter); // نطق الحرف
    setState(() {
      // إذا ضغط المستخدم في صندوق جديد، نصفر الاختيار السابق
      if (_activeBoxIndex != boxIndex) {
        _firstSelectedIndex = letterIndex;
        _activeBoxIndex = boxIndex;
      } else {
        // إذا ضغط على حرفين مختلفين في نفس الصندوق
        if (_firstSelectedIndex != null && _firstSelectedIndex != letterIndex) {
          // إذا كان الحرفان متطابقين
          if (_letterGroups[boxIndex][_firstSelectedIndex!] == letter) {
            _connections[boxIndex][_firstSelectedIndex!] = letterIndex;
            _connections[boxIndex][letterIndex] = _firstSelectedIndex!;
            _speak("Match: $letter"); // نطق "تطابق"
          }
          _firstSelectedIndex = null; // إعادة تعيين الاختيار
        } else {
          _firstSelectedIndex = letterIndex; // اختيار الحرف الأول
        }
      }
    });
  }

  // زر مسح كافة الواجبات
  Widget _buildClearButton() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: ElevatedButton.icon(
        onPressed: () => setState(() { for (var map in _connections) { map.clear(); } }),
        icon: const Icon(Icons.refresh),
        label: const Text("Reset Homework"),
        style: ElevatedButton.styleFrom(backgroundColor: Colors.orange, shape: const StadiumBorder()),
      ),
    );
  }
}

// كلاس خاص لرسم الخطوط بين النقاط في الدائرة
class LinePainter extends CustomPainter {
  final Map<int, int> connections;
  final Offset center;
  final double radius;
  final Color Function(int) getColor;

  LinePainter({required this.connections, required this.center, required this.radius, required this.getColor});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..strokeWidth = 2.0..style = PaintingStyle.stroke..strokeCap = StrokeCap.round;
    Set<int> drawn = {}; // لمنع رسم الخط مرتين لنفس الزوج
    connections.forEach((start, end) {
      if (!drawn.contains(start)) {
        paint.color = getColor(start);
        double angleStart = (start * 45) * math.pi / 180;
        double angleEnd = (end * 45) * math.pi / 180;
        Offset p1 = Offset(center.dx + radius * math.cos(angleStart), center.dy + radius * math.sin(angleStart));
        Offset p2 = Offset(center.dx + radius * math.cos(angleEnd), center.dy + radius * math.sin(angleEnd));
        canvas.drawLine(p1, p2, paint); // رسم الخط بين النقطتين
        drawn.addAll([start, end]);
      }
    });
  }
  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}