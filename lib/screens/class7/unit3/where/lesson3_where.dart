import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class Lesson3Where extends StatefulWidget {
  const Lesson3Where({super.key});

  @override
  State<Lesson3Where> createState() => _Lesson3WhereState();
}

class _Lesson3WhereState extends State<Lesson3Where> {
  final FlutterTts _flutterTts = FlutterTts();
  bool _isTtsInitializing = true;

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() async {
    await _flutterTts.setLanguage("en-US");
    await _flutterTts.setSpeechRate(0.4);
    if (mounted) {
      setState(() => _isTtsInitializing = false);
    }
  }

  Future<void> _speak(String text) async {
    if (!mounted) return;
    await _flutterTts.stop();
    // إزالة الإيموجي قبل النطق
    String cleanText = text.replaceAll(RegExp(r'[^\w\s?]'), '').trim();
    await _flutterTts.speak(cleanText);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      // تم إلغاء الـ AppBar أو جعله شفافاً ليعطي مساحة أكبر للخريطة
      appBar: AppBar(
        title: const Text("Unit 3: Where are you from? 🌍", 
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
        backgroundColor: Colors.white.withOpacity(0.8),
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      extendBodyBehindAppBar: true, // الخريطة ستمتد خلف شريط العنوان
      body: _isTtsInitializing 
          ? const Center(child: CircularProgressIndicator()) 
          : LayoutBuilder(
              builder: (context, constraints) {
                double w = constraints.maxWidth;
                double h = constraints.maxHeight;

                return Stack(
                  children: [
                    // --- الخريطة ممتدة على كامل الشاشة ---
                    Positioned.fill(
                      child: Image.asset(
                        'assets/image/arabian_map.jpg', 
                        fit: BoxFit.cover, // لتغطية الشاشة بالكامل (Cover)
                        alignment: Alignment.center,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            color: Colors.blue[50],
                            child: const Center(child: Text("🗺️ الخريطة غير موجودة")),
                          );
                        },
                      ),
                    ),
                    
                    // طبقة شفافة بسيطة لتحسين رؤية النصوص
                    Positioned.fill(
                      child: Container(color: Colors.white.withOpacity(0.1)),
                    ),

                    // --- توزيع العناصر (تم تعديل النسب لتناسب ملء الشاشة) ---
                    
                    // مصر 🇪🇬
                    _buildMapLabel(top: h * 0.25, left: w * 0.05, label: "Cairo", isCity: true, emoji: "🏙️"),
                    _buildMapLabel(top: h * 0.32, left: w * 0.08, label: "EGYPT", isCity: false, emoji: "🇪🇬"),

                    // الأردن 🇯🇴
                    _buildMapLabel(top: h * 0.18, left: w * 0.25, label: "Amman", isCity: true, emoji: "🏙️"),
                    _buildMapLabel(top: h * 0.24, left: w * 0.22, label: "JORDAN", isCity: false, emoji: "🇯🇴"),

                    // العراق 🇮🇶
                    _buildMapLabel(top: h * 0.10, left: w * 0.45, label: "Baghdad", isCity: true, emoji: "🕌"),
                    _buildMapLabel(top: h * 0.16, left: w * 0.48, label: "IRAQ", isCity: false, emoji: "🇮🇶"),

                    // السعودية 🇸🇦
                    _buildMapLabel(top: h * 0.45, left: w * 0.40, label: "SAUDI ARABIA", isCity: false, emoji: "🇸🇦"),

                    // اليمن 🇾🇪
                    _buildMapLabel(top: h * 0.75, left: w * 0.42, label: "Sana'a", isCity: true, emoji: "🏛️"),
                    _buildMapLabel(top: h * 0.81, left: w * 0.45, label: "YEMEN", isCity: false, emoji: "🇾🇪"),

                    // عمان 🇴🇲
                    _buildMapLabel(top: h * 0.65, left: w * 0.82, label: "OMAN", isCity: false, emoji: "🇴🇲"),

                    // صندوق الأسئلة (في الأسفل)
                    Positioned(
                      bottom: 40,
                      left: w * 0.05,
                      child: _buildQuestionBox(),
                    ),
                  ],
                );
              },
            ),
    );
  }

  Widget _buildMapLabel({required double top, required double left, required String label, bool isCity = false, required String emoji}) {
    return Positioned(
      top: top,
      left: left,
      child: GestureDetector(
        onTap: () => _speak(label),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.9),
            borderRadius: BorderRadius.circular(8),
            boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 3)],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(emoji, style: const TextStyle(fontSize: 14)),
              const SizedBox(width: 5),
              Text(
                label,
                style: TextStyle(
                  fontSize: isCity ? 12 : 14, 
                  fontWeight: FontWeight.bold, 
                  color: Colors.black,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildQuestionBox() {
    return Container(
      width: 180,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.9),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.blueAccent, width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildQuestionText("👤 What's your name?"),
          const Divider(),
          _buildQuestionText("🎂 How old are you?"),
          const Divider(),
          _buildQuestionText("🌍 Where are you from?"),
        ],
      ),
    );
  }

  Widget _buildQuestionText(String text) {
    return InkWell(
      onTap: () => _speak(text),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Text(
          text, 
          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Colors.blue),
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