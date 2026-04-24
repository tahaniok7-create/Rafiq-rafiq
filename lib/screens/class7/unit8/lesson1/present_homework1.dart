import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class PresentHomework1 extends StatefulWidget {
  const PresentHomework1({super.key});

  @override
  State<PresentHomework1> createState() => _PresentHomework1State();
}

class _PresentHomework1State extends State<PresentHomework1> {
  final FlutterTts _flutterTts = FlutterTts();
  
  // حفظ قيم المدخلات والنتائج
  final Map<int, TextEditingController> _controllers = {};
  final Map<int, bool?> _results = {}; 

  // البيانات المطابقة للصورة
  final List<Map<String, dynamic>> regularVerbs = [
    {"id": 4, "infinitive": "walk", "answer": "walked"},
    {"id": 5, "infinitive": "visit", "answer": "visited"},
    {"id": 6, "infinitive": "live", "answer": "lived"},
    {"id": 7, "infinitive": "watch", "answer": "watched"},
  ];

  final List<Map<String, dynamic>> irregularVerbs = [
    {"id": 8, "infinitive": "hear", "answer": "heard"},
    {"id": 9, "infinitive": "come", "answer": "came"},
    {"id": 10, "infinitive": "do/does", "answer": "did"},
    {"id": 11, "infinitive": "have/has", "answer": "had"},
    {"id": 12, "infinitive": "drive", "answer": "drove"},
    {"id": 13, "infinitive": "buy", "answer": "bought"},
    {"id": 14, "infinitive": "see", "answer": "saw"},
    {"id": 15, "infinitive": "run", "answer": "ran"},
    {"id": 16, "infinitive": "am/is", "answer": "was"},
    {"id": 17, "infinitive": "read", "answer": "read"},
  ];

  @override
  void initState() {
    super.initState();
    _initTts();
    // تهيئة المتحكمات لجميع الأفعال
    for (var v in [...regularVerbs, ...irregularVerbs]) {
      _controllers[v['id']] = TextEditingController();
    }
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.4);
  }

  Future<void> _speak(String text) async {
    await _flutterTts.stop();
    await _flutterTts.speak(text);
  }

  void _checkAnswers() {
    setState(() {
      for (var v in [...regularVerbs, ...irregularVerbs]) {
        String input = _controllers[v['id']]!.text.trim().toLowerCase();
        _results[v['id']] = (input == v['answer'].toString().toLowerCase());
      }
    });
  }

  @override
  void dispose() {
    _flutterTts.stop(); // توقف النطق فور الخروج من الصفحة
    for (var controller in _controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Unit 8.8 - Homework", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // رأس الصفحة A
            const Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("A", style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.indigo)),
                SizedBox(width: 15),
                Expanded(
                  child: Text("Write the words.", 
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF1E293B))),
                ),
              ],
            ),
            const SizedBox(height: 30),
            
            // عناوين الأعمدة
            const Padding(
              padding: EdgeInsets.only(left: 100, bottom: 15),
              child: Row(
                children: [
                  Expanded(child: Text("Infinitive", style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16, color: Colors.grey))),
                  Expanded(child: Text("Past tense", style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16, color: Colors.grey))),
                ],
              ),
            ),

            _buildSectionHeader("Regular verbs"),
            _buildStaticRow(1, "play", "played"),
            _buildStaticRow(2, "phone", "phoned"),
            _buildStaticRow(3, "hop", "hopped"),
            ...regularVerbs.map((v) => _buildInputRow(v)).toList(),

            const SizedBox(height: 40),
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.blue.withOpacity(0.05),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.blue.withOpacity(0.1)),
              ),
              child: const Row(
                children: [
                  Icon(Icons.info_outline_rounded, color: Colors.blue),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text("Look at page 53 of your Pupil's Book.", 
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.blueGrey)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            _buildSectionHeader("Irregular verbs"),
            ...irregularVerbs.map((v) => _buildInputRow(v)).toList(),

            const SizedBox(height: 40),
            
            // زر التحقق من الإجابات
            SizedBox(
              width: double.infinity,
              height: 60,
              child: ElevatedButton(
                onPressed: _checkAnswers,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF4F46E5),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                  elevation: 5,
                  shadowColor: Colors.indigo.withOpacity(0.4),
                ),
                child: const Text("Check My Answers", 
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
              ),
            ),
            const SizedBox(height: 60),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Text(title, 
        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: Color(0xFF0F172A))),
    );
  }

  Widget _buildStaticRow(int id, String inf, String past) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          SizedBox(width: 35, child: Text("$id", style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.grey))),
          Expanded(
            child: InkWell(
              onTap: () => _speak(inf),
              child: Text(inf, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),
            ),
          ),
          Expanded(
            child: Text(past, 
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, decoration: TextDecoration.underline, color: Colors.indigo)),
          ),
        ],
      ),
    );
  }

  Widget _buildInputRow(Map<String, dynamic> verb) {
    int id = verb['id'];
    bool? isCorrect = _results[id];
    String correctAnswer = verb['answer'];

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: 35, child: Padding(
            padding: const EdgeInsets.only(top: 15),
            child: Text("$id", style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.grey)),
          )),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 15),
              child: InkWell(
                onTap: () => _speak(verb['infinitive']),
                child: Text(verb['infinitive'], style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),
              ),
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(
                  controller: _controllers[id],
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                  decoration: InputDecoration(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                    hintText: "........... ",
                    filled: true,
                    fillColor: const Color(0xFFF1F5F9),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                    suffixIcon: isCorrect == null 
                        ? null 
                        : Icon(isCorrect ? Icons.check_circle_rounded : Icons.cancel_rounded, 
                               color: isCorrect ? Colors.green : Colors.red, size: 24),
                  ),
                ),
                // إظهار الإجابة الصحيحة إذا أخطأ الطالب
                if (isCorrect == false)
                  Padding(
                    padding: const EdgeInsets.only(left: 8, top: 6),
                    child: Text(
                      "Correct: $correctAnswer",
                      style: const TextStyle(
                        color: Colors.green,
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}