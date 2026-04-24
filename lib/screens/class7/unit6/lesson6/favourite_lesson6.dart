import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class FavouriteLesson6 extends StatefulWidget {
  const FavouriteLesson6({super.key});

  @override
  State<FavouriteLesson6> createState() => _FavouriteLesson6State();
}

class _FavouriteLesson6State extends State<FavouriteLesson6> {
  final FlutterTts _flutterTts = FlutterTts();
  String? _currentlyReading; // لتحديد الجملة التي يتم قراءتها حالياً لتلوينها

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setPitch(1.0);
    _flutterTts.setSpeechRate(0.4); // سرعة هادئة تناسب الطلاب

    _flutterTts.setCompletionHandler(() {
      setState(() {
        _currentlyReading = null; // إعادة اللون الطبيعي بعد انتهاء النطق
      });
    });
  }

  Future<void> _speak(String text) async {
    await _flutterTts.stop(); // إيقاف أي نطق سابق
    setState(() {
      _currentlyReading = text;
    });
    await _flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 1. خلفية ملونة للصفحة بالكامل (لون بنفسجي فاتح جداً هادئ)
      backgroundColor: const Color(0xFFF3E5F5), 
      appBar: AppBar(
        title: const Text("My Favourite", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20), // مسافة خارجية للإطار
        child: Container(
          // 2. إطار حدودي حول المحتوى
          decoration: BoxDecoration(
            color: Colors.white, // لون خلفية المحتوى الداخلي
            borderRadius: BorderRadius.circular(20), // زوايا مستديرة ناعمة
            border: Border.all(
              color: Colors.deepPurple.shade200, // لون الإطار
              width: 2.5, // سُمك الإطار
            ),
            boxShadow: [
              // ظل خفيف لإعطاء عمق للإطار
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 25), // مسافة داخلية للمحتوى
          child: Column(
            children: [
              // الصورة التوضيحية (آن وتوم)
              Image.network(
                'https://api.flutter.dev/static-assets/posts/flutter-logo.png', // استبدلها بصورة آن وتوم المحلية
                height: 130,
                errorBuilder: (context, error, stackTrace) => const Icon(Icons.people, size: 80, color: Colors.orange),
              ),
              const SizedBox(height: 30),

              // الحوار الأول: الألوان
              _buildDialogueBlock([
                _line("Anne:", "Tom, what colours do you like?"),
                _line("Tom:", "I like red, blue, green, yellow and . . ."),
                _line("Anne:", "What's your favourite colour?"),
                _line("Tom:", "My favourite colour? Red. Yes, red."),
              ]),

              const SizedBox(height: 25),
              const Divider(color: Colors.black12, height: 1), // خط فاصل ناعم
              const SizedBox(height: 25),

              // الحوار الثاني: الطعام
              _buildDialogueBlock([
                _line("Anne:", "What's your favourite food?"),
                _line("Tom:", "I like meat, rice, chicken and . . ."),
                _line("Anne:", "Yes, but what's your favourite food?"),
                _line("Tom:", "Chicken."),
              ]),

              const SizedBox(height: 25),
              const Divider(color: Colors.black12, height: 1), // خط فاصل ناعم
              const SizedBox(height: 25),

              // الحوار الثالث: المشروبات والهوايات
              _buildDialogueBlock([
                _line("Anne:", "What's your favourite drink?"),
                _line("Tom:", "Pepsi."),
                const SizedBox(height: 15),
                _line("Anne:", "What's your favourite pastime?"),
                _line("Tom:", "Well, I don't like swimming and I don't like . . ."),
                _line("Anne:", "What do you like? What's your favourite?"),
                _line("Tom:", "Playing football."),
              ]),
              
              const SizedBox(height: 40),
              const Text("41", style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
            ],
          ),
        ),
      ),
    );
  }

  // بناء كتلة الحوار
  Widget _buildDialogueBlock(List<Widget> lines) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: lines,
    );
  }

  // بناء سطر الحوار الفردي
  Widget _line(String speaker, String text) {
    bool isReading = _currentlyReading == text;
    
    return GestureDetector(
      onTap: () => _speak(text),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 5),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 60,
              child: Text(
                speaker,
                style: TextStyle(
                  fontSize: 18, 
                  fontWeight: isReading ? FontWeight.bold : FontWeight.w500, 
                  color: isReading ? Colors.deepPurple : Colors.black87
                ),
              ),
            ),
            Expanded(
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                decoration: BoxDecoration(
                  // لون تظليل الجملة عند القراءة (بنفسجي فاتح)
                  color: isReading ? Colors.deepPurple.withOpacity(0.1) : Colors.transparent,
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Text(
                  text,
                  style: TextStyle(
                    fontSize: 18,
                    height: 1.4,
                    // جعل النص عريضاً وملوناً بالبنفسجي عند القراءة
                    fontWeight: isReading ? FontWeight.bold : FontWeight.normal,
                    color: isReading ? Colors.deepPurple : Colors.black87,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _flutterTts.stop();
    super.dispose();
  }
}