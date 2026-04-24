import 'package:flutter/material.dart'; // استيراد مكتبة عناصر واجهة المستخدم (UI)
import 'package:flutter_tts/flutter_tts.dart'; // استيراد مكتبة تحويل النص إلى كلام (Text-to-Speech)

class AlphabetLessonScreen extends StatefulWidget {
  const AlphabetLessonScreen({super.key});

  @override
  State<AlphabetLessonScreen> createState() => _AlphabetLessonScreenState();
}

class _AlphabetLessonScreenState extends State<AlphabetLessonScreen> {
  final FlutterTts _tts = FlutterTts(); // إنشاء كائن (Instance) من مكتبة النطق للتحكم في الصوت
  String? _selectedLetter; // متغير لتخزين الحرف الذي يختاره المستخدم حالياً (للتحكم في التلوين)

  // قائمة تحتوي على الحروف الأبجدية (كبيرة وصغيرة) كعناصر نصية
  final List<String> _alphabet = [
    'Aa', 'Bb', 'Cc', 'Dd', 'Ee', 'Ff', 'Gg', 'Hh', 'Ii', 'Jj', 'Kk', 'Ll', 'Mm',
    'Nn', 'Oo', 'Pp', 'Qq', 'Rr', 'Ss', 'Tt', 'Uu', 'Vv', 'Ww', 'Xx', 'Yy', 'Zz'
  ];

  @override
  void initState() {
    super.initState();
    _initTts(); // استدعاء دالة إعداد الصوت عند بدء تشغيل الصفحة
  }

  // دالة لضبط إعدادات محرك الصوت
  void _initTts() async {
    await _tts.setLanguage("en-US"); // ضبط اللغة إلى الإنجليزية الأمريكية
    await _tts.setSpeechRate(0.4); // ضبط سرعة النطق (0.4 تعتبر سرعة بطيئة وهادئة للتعلم)
    await _tts.setPitch(1.0); // ضبط طبقة الصوت (1.0 هو المستوى الطبيعي)
    
    // نطق ترحيبي بعد فتح الصفحة بـ 300 مللي ثانية للتأكد من جاهزية المحرك
    Future.delayed(const Duration(milliseconds: 300), () {
      _speak("Unit One. Learn the letters. The alphabet");
    });
  }

  // دالة النطق: تأخذ أي نص وتقوم بنطقه فوراً
  void _speak(String text) async {
    await _tts.stop(); // إيقاف أي نطق سابق لتجنب تداخل الأصوات
    await _tts.speak(text); // البدء بنطق النص الجديد
  }

  @override
  void dispose() {
    _tts.stop(); // إيقاف محرك الصوت عند إغلاق الصفحة لمنع استنزاف الذاكرة
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDFBF7), // لون خلفية الصفحة (أبيض كريمي)
      appBar: AppBar(
        backgroundColor: Colors.transparent, // جعل شريط التطبيق شفافاً
        elevation: 0, // إزالة الظل من شريط التطبيق
        leading: const BackButton(color: Colors.black), // زر الرجوع للخلف باللون الأسود
      ),
      body: SingleChildScrollView(
        // جعل المحتوى قابلاً للتمرير إذا زاد عن حجم الشاشة
        padding: const EdgeInsets.symmetric(horizontal: 24), // حواف جانبية للمحتوى
        child: Column(
          children: [
            _buildHeader(), // استدعاء ويدجت رأس الصفحة (العناوين)
            const SizedBox(height: 40), // مسافة فارغة
            
            // Wrap: ويدجت تضع العناصر بجانب بعضها وتنتقل لسطر جديد تلقائياً
            Wrap(
              spacing: 25, // المسافة الأفقية بين الحروف
              runSpacing: 35, // المسافة الرأسية بين السطور
              alignment: WrapAlignment.center, // توسيط الحروف في الشاشة
              children: _alphabet.map((char) => _buildLetterItem(char)).toList(), // تحويل قائمة الحروف إلى عناصر واجهة
            ),
            const SizedBox(height: 50), // مسافة فارغة في نهاية الصفحة
          ],
        ),
      ),
    );
  }

  // ويدجت بناء العناوين العلوية
  Widget _buildHeader() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween, // توزيع العناوين على الأطراف
          children: [
            GestureDetector(
              onTapDown: (_) => _speak("Unit One"), // النطق بمجرد لمس النص
              child: const Text("Unit One", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),
            GestureDetector(
              onTapDown: (_) => _speak("Learn the letters"),
              child: const Text("Learn the letters.", style: TextStyle(fontSize: 16, decoration: TextDecoration.underline)),
            ),
          ],
        ),
        const SizedBox(height: 15),
        GestureDetector(
          onTapDown: (_) => _speak("The alphabet"),
          child: const Text("The alphabet", style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
        ),
      ],
    );
  }

  // ويدجت بناء الحرف الفردي (مثلاً Aa)
  Widget _buildLetterItem(String pair) {
    bool isSelected = _selectedLetter == pair; // فحص: هل هذا الحرف هو المختار حالياً؟

    return GestureDetector(
      // تم استخدام onTapDown لاستجابة صوتية أسرع بمجرد اللمس (بدون انتظار رفع الإصبع)
      onTapDown: (_) {
        setState(() {
          _selectedLetter = pair; // تحديث الحالة لتغيير لون الحرف المختار
        });
        _speak(pair[0]); // نطق الحرف الأول فقط (الحرف الكبير)
      },
      child: RichText(
        // استخدام RichText لتنسيق الحرف الكبير بلون والصغير بلون آخر في نفس السطر
        text: TextSpan(
          children: [
            TextSpan(
              text: "${pair[0]} ", // الحرف الكبير
              style: TextStyle(
                fontSize: 45,
                fontWeight: FontWeight.bold,
                // تغيير اللون إذا كان مختاراً إلى البرتقالي، وإلا أحمر غامق
                color: isSelected ? Colors.orange : const Color(0xFFB71C1C),
              ),
            ),
            TextSpan(
              text: pair[1], // الحرف الصغير
              style: TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.w500,
                // تغيير اللون إذا كان مختاراً إلى البرتقالي، وإلا أزرق غامق
                color: isSelected ? Colors.orange : const Color(0xFF0D47A1),
              ),
            ),
          ],
        ),
      ),
    );
  }
}