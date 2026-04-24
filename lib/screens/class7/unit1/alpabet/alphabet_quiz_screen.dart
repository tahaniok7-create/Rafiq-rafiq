import 'package:flutter/material.dart'; // استيراد مكتبة واجهة المستخدم
import 'package:flutter_tts/flutter_tts.dart'; // استيراد مكتبة نطق النصوص
import 'dart:math'; // استيراد مكتبة العمليات العسابية (للعشوائية)
import 'package:shared_preferences/shared_preferences.dart'; // استيراد مكتبة تخزين البيانات البسيطة

class AlphabetQuizScreen extends StatefulWidget {
  const AlphabetQuizScreen({super.key});

  @override
  State<AlphabetQuizScreen> createState() => _AlphabetQuizScreenState();
}

class _AlphabetQuizScreenState extends State<AlphabetQuizScreen> {
  final FlutterTts _tts = FlutterTts(); // إنشاء كائن محرك النطق
  final List<String> _allLetters = [ // قائمة بجميع الحروف الأبجدية
    'a', 'b', 'c', 'd', 'e', 'f', 'g', 'h', 'i', 'j', 'k', 'l', 'm', 'n', 'o',
    'p', 'q', 'r', 's', 't', 'u', 'v', 'w', 'x', 'y', 'z'
  ];
  
  late List<String> _quizPool; // مجموعة الحروف التي سيتم اختيارها في الاختبار الحالي
  late String _targetLetter; // الحرف المطلوب من الطفل إيجاده حالياً
  late List<String> _options; // الخيارات الأربعة المعروضة على الشاشة
  
  int _correctCount = 0; // عداد الإجابات الصحيحة
  int _wrongCount = 0; // عداد الإجابات الخاطئة
  int _currentQuestionIndex = 0; // مؤشر رقم السؤال الحالي
  final int _maxQuestions = 15; // إجمالي عدد الأسئلة في الاختبار الواحد
  List<String> _scoreHistory = []; // قائمة لتخزين سجل النتائج السابقة

  @override
  void initState() {
    super.initState();
    _prepareQuizPool(); // تجهيز مجموعة حروف عشوائية للاختبار
    _initTts(); // تشغيل إعدادات الصوت
    _generateQuestion(); // إنشاء السؤال الأول
    _loadScoreHistory(); // تحميل السجل من ذاكرة الجهاز
  }

  // دالة لتحميل سجل النتائج من ذاكرة SharedPreferences
  Future<void> _loadScoreHistory() async {
    final prefs = await SharedPreferences.getInstance(); // فتح ملف التخزين
    setState(() {
      _scoreHistory = prefs.getStringList('alphabet_history') ?? []; // جلب القائمة أو قائمة فارغة إذا لم توجد
    });
  }

  // دالة لحفظ النتيجة النهائية في السجل التاريخي
  Future<void> _saveScoreToHistory() async {
    final prefs = await SharedPreferences.getInstance();
    // إنشاء سطر نصي يحتوي على النتيجة والوقت الحالي
    String timestamp = "${DateTime.now().day}/${DateTime.now().month} ${DateTime.now().hour}:${DateTime.now().minute}";
    String newRecord = "Score: $_correctCount/$_maxQuestions ($timestamp)";
    
    _scoreHistory.insert(0, newRecord); // إضافة النتيجة الجديدة في بداية القائمة
    if (_scoreHistory.length > 10) _scoreHistory = _scoreHistory.sublist(0, 10); // الاحتفاظ بآخر 10 نتائج فقط
    
    await prefs.setStringList('alphabet_history', _scoreHistory); // حفظ القائمة المحدثة في الجهاز
    setState(() {}); // تحديث الواجهة
  }

  // دالة لمسح سجل النتائج بالكامل
  Future<void> _clearHistory() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('alphabet_history'); // حذف القيمة من الذاكرة
    setState(() => _scoreHistory = []); // تصفير القائمة في الواجهة
  }

  // دالة لاختيار 15 حرفاً عشوائياً للاختبار الحالي
  void _prepareQuizPool() {
    _quizPool = List.from(_allLetters)..shuffle(); // نسخ القائمة وبعثرتها عشوائياً
    _quizPool = _quizPool.sublist(0, _maxQuestions); // أخذ أول 15 حرفاً منها فقط
  }

  // ضبط إعدادات النطق
  void _initTts() async {
    await _tts.setLanguage("en-US"); // ضبط اللغة للإنجليزية
    await _tts.setSpeechRate(0.4); // ضبط السرعة لتكون هادئة ومناسبة للتعلم
    _speakQuestion(); // نطق السؤال الأول
  }

  // إنشاء السؤال (الحرف المطلوب + 3 خيارات خاطئة)
  void _generateQuestion() {
    _targetLetter = _quizPool[_currentQuestionIndex]; // تحديد الحرف المستهدف من القائمة الجاهزة
    _options = [_targetLetter]; // وضع الحرف الصحيح أولاً في الخيارات
    while (_options.length < 4) { // ملء بقية الخيارات الـ 3 بحروف عشوائية غير مكررة
      String randomLetter = _allLetters[Random().nextInt(_allLetters.length)];
      if (!_options.contains(randomLetter)) _options.add(randomLetter);
    }
    _options.shuffle(); // بعثرة الخيارات لكي لا يكون الحرف الصحيح في نفس المكان دائماً
  }

  // نطق السؤال بصوت الذكاء الاصطناعي
  void _speakQuestion() async {
    await _tts.stop(); // إيقاف أي صوت سابق
    await _tts.speak("Can you find the letter... $_targetLetter?"); // نطق "هل يمكنك إيجاد الحرف كذا؟"
  }

  // فحص إجابة المستخدم
  void _checkAnswer(String selected) async {
    if (selected == _targetLetter) { // إذا كانت الإجابة صحيحة
      setState(() => _correctCount++); // زيادة عداد الصحيح
      await _tts.speak("Excellent!"); // نطق تشجيعي
      if (_currentQuestionIndex < _maxQuestions - 1) { // إذا لم ينتهِ الاختبار
        setState(() {
          _currentQuestionIndex++; // الانتقال للسؤال التالي
          _generateQuestion(); // توليد سؤال جديد
        });
        _speakQuestion(); // نطق السؤال الجديد
      } else {
        await _saveScoreToHistory(); // حفظ النتيجة النهائية
        _showFinalResult(); // إظهار نافذة النهاية
      }
    } else { // إذا كانت الإجابة خاطئة
      setState(() => _wrongCount++); // زيادة عداد الخطأ
      await _tts.speak("No, this is $selected"); // نطق تصحيحي يخبره بالحرف الذي ضغط عليه
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration( // تصميم خلفية متدرجة (Gradient)
          gradient: LinearGradient(
            colors: [Color(0xFFF8FBFF), Color(0xFFE3EEFF)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              _buildHeader(), // بناء الجزء العلوي (شريط التقدم)
              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    children: [
                      const SizedBox(height: 10),
                      Row( // عرض عدادات الصحيح والخاطئ (Chips)
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _statChip(Icons.check_circle, Colors.green, "$_correctCount"),
                          const SizedBox(width: 20),
                          _statChip(Icons.error, Colors.redAccent, "$_wrongCount"),
                        ],
                      ),
                      const SizedBox(height: 40),
                      _buildVolumeButton(), // زر إعادة نطق السؤال
                      const SizedBox(height: 15),
                      const Text("Listen & Choose", 
                        style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: Colors.blueGrey)),
                      const SizedBox(height: 30),
                      _buildOptionsGrid(), // شبكة الخيارات الأربعة
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // بناء الهيدر الذي يحتوي على زر الرجوع والتقدم والسجل
  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(15.0),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const BackButton(), // زر العودة
              Text("Question ${_currentQuestionIndex + 1}/$_maxQuestions", 
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.blueGrey)),
              
              // القائمة المنسدلة لعرض سجل الدرجات
              PopupMenuButton<String>(
                icon: const Icon(Icons.history, color: Colors.blueAccent, size: 28),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                onSelected: (value) {
                  if (value == 'clear') _clearHistory(); // تنفيذ مسح السجل
                },
                itemBuilder: (BuildContext context) {
                  if (_scoreHistory.isEmpty) { // إذا كان السجل فارغاً
                    return [
                      const PopupMenuItem(enabled: false, child: Text("No history yet 📭")),
                    ];
                  }
                  return [
                    const PopupMenuItem(
                      enabled: false,
                      child: Text("Recent Scores 🏆", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue)),
                    ),
                    ..._scoreHistory.map((score) => PopupMenuItem( // تحويل قائمة الدرجات لصفوف في المنيو
                      enabled: false,
                      child: Row(
                        children: [
                          const Icon(Icons.star, color: Colors.amber, size: 14),
                          const SizedBox(width: 8),
                          Text(score, style: const TextStyle(fontSize: 12)),
                        ],
                      ),
                    )),
                    const PopupMenuDivider(),
                    const PopupMenuItem(
                      value: 'clear',
                      child: Row(
                        children: [
                          Icon(Icons.delete_forever, color: Colors.red, size: 18),
                          SizedBox(width: 8),
                          Text("Clear History", style: TextStyle(color: Colors.red)),
                        ],
                      ),
                    ),
                  ];
                },
              ),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect( // شريط تقدم (Progress Bar) يوضح كم تبقى من الأسئلة
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: (_currentQuestionIndex + 1) / _maxQuestions, // حساب النسبة المئوية للتقدم
              minHeight: 10,
              backgroundColor: Colors.white,
              color: Colors.orangeAccent,
            ),
          ),
        ],
      ),
    );
  }

  // زر الصوت الكبير في المنتصف
  Widget _buildVolumeButton() {
    return GestureDetector(
      onTap: _speakQuestion, // نطق السؤال عند الضغط عليه
      child: Container(
        padding: const EdgeInsets.all(25),
        decoration: BoxDecoration(
          color: Colors.blueAccent,
          shape: BoxShape.circle,
          // ignore: deprecated_member_use
          boxShadow: [BoxShadow(color: Colors.blueAccent.withOpacity(0.3), blurRadius: 20, spreadRadius: 2)],
        ),
        child: const Icon(Icons.volume_up_rounded, size: 60, color: Colors.white),
      ),
    );
  }

  // بناء شبكة الخيارات (2 في كل سطر)
  Widget _buildOptionsGrid() {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2, childAspectRatio: 2, crossAxisSpacing: 15, mainAxisSpacing: 15,
      ),
      itemCount: _options.length,
      itemBuilder: (context, index) => _buildLetterBtn(_options[index]),
    );
  }

  // بناء زر الحرف الفردي
  Widget _buildLetterBtn(String letter) {
    return InkWell(
      onTap: () => _checkAnswer(letter), // فحص الإجابة عند اللمس
      borderRadius: BorderRadius.circular(20),
      child: Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          // ignore: deprecated_member_use
          boxShadow: [BoxShadow(color: Colors.blue.withOpacity(0.05), blurRadius: 8)],
          border: Border.all(color: Colors.white, width: 2),
        ),
        child: Text(letter, style: const TextStyle(fontSize: 45, fontWeight: FontWeight.w900, color: Color(0xFF2D3436))),
      ),
    );
  }

  // بناء "كبسولة" العدادات (الصحيح والخاطئ)
  Widget _statChip(IconData icon, Color color, String val) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        // ignore: deprecated_member_use
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 5)],
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 18),
          const SizedBox(width: 6),
          Text(val, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: color)),
        ],
      ),
    );
  }

  // نافذة النتيجة النهائية وخيار اللعب مرة أخرى
  void _showFinalResult() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text("Amazing! 🎉", textAlign: TextAlign.center),
        content: const Text("Great job! Your score is saved in the history menu.", textAlign: TextAlign.center),
        actions: [
          Center(
            child: ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                setState(() { // إعادة تصفير كل شيء لبدء اختبار جديد
                  _correctCount = 0;
                  _wrongCount = 0;
                  _currentQuestionIndex = 0;
                  _prepareQuizPool();
                  _generateQuestion();
                });
                _speakQuestion();
              },
              child: const Text("Play Again"),
            ),
          )
        ],
      ),
    );
  }
}