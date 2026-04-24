import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class HomeworkObjectsScreen extends StatefulWidget {
  const HomeworkObjectsScreen({super.key});

  @override
  State<HomeworkObjectsScreen> createState() => _HomeworkObjectsScreenState();
}

class _HomeworkObjectsScreenState extends State<HomeworkObjectsScreen> {
  final FlutterTts _tts = FlutterTts();
  String _currentlySpeaking = ""; 
  final Map<int, String> _selectedAnswers = {};

  final List<Map<String, dynamic>> _questions = [
    {"id": 1, "image": "📖", "options": ["a bus", "a book"], "correct": "a book"},
    {"id": 2, "image": "🚗", "options": ["a car", "a chair"], "correct": "a car"},
    {"id": 3, "image": "🖊️", "options": ["a plane", "a pen"], "correct": "a pen"},
    {"id": 4, "image": "📏", "options": ["a rubber", "a ruler"], "correct": "a ruler"},
    {"id": 5, "image": "🎒", "options": ["a boy", "a bag"], "correct": "a bag"},
    {"id": 6, "image": "📷", "options": ["a camera", "a cake"], "correct": "a camera"},
    {"id": 7, "image": "⛵", "options": ["a boat", "a ball"], "correct": "a boat"},
    {"id": 8, "image": "🗄️", "options": ["a book", "a desk"], "correct": "a desk"},
  ];

  void _speak(String text) async {
    setState(() => _currentlySpeaking = text);
    await _tts.setLanguage("en-US");
    await _tts.setSpeechRate(0.4);
    await _tts.speak(text);
    
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) setState(() => _currentlySpeaking = "");
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F9),
      appBar: AppBar(
        toolbarHeight: 45, // تقليل ارتفاع الشريط العلوي لتوفير مساحة
        title: GestureDetector(
          onTap: () => _speak("Look, read and do"),
          child: Text(
            "2.9 A Look, read and do.",
            style: TextStyle(
              color: _currentlySpeaking == "Look, read and do" ? Colors.red : Colors.black,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 5),
            child: GestureDetector(
              onTap: () => _speak("Choose the correct word"),
              child: Text(
                "Choose the correct word:",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: _currentlySpeaking == "Choose the correct word" ? Colors.red : Colors.blueGrey,
                ),
              ),
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              physics: const NeverScrollableScrollPhysics(), // منع التمرير لضمان ظهورها كصفحة واحدة
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 1.6, // نسبة عرض إلى ارتفاع تجعل البطاقات عرضية وموفرة للمساحة
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
              ),
              itemCount: _questions.length,
              itemBuilder: (context, index) => _buildHomeworkCard(_questions[index]),
            ),
          ),
          // زر الإنهاء بشكل نحيف أسفل الصفحة
          if (_selectedAnswers.length == _questions.length)
            Padding(
              padding: const EdgeInsets.fromLTRB(15, 0, 15, 10),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  minimumSize: const Size(double.infinity, 40),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                onPressed: () => _speak("Well done! You finished your homework"),
                child: const Text("Finish Homework ✔", style: TextStyle(color: Colors.white, fontSize: 14)),
              ),
            )
        ],
      ),
    );
  }

  Widget _buildHomeworkCard(Map<String, dynamic> q) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade200, width: 1.5),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row( // تغيير من Column إلى Row لوضع الأيقونة بجانب الكلمات
        children: [
          // القسم الأيسر: رقم السؤال والأيقونة
          Expanded(
            flex: 2,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("${q['id']}", style: const TextStyle(fontSize: 10, color: Colors.grey)),
                Text(q['image'], style: const TextStyle(fontSize: 55)), // أيقونة كبيرة جداً
              ],
            ),
          ),
          // القسم الأيمن: الخيارات
          Expanded(
            flex: 3,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: q['options'].map<Widget>((option) {
                bool isSelected = _selectedAnswers[q['id']] == option;
                bool isCorrect = option == q['correct'];
                bool isSpeaking = _currentlySpeaking == option;

                return InkWell(
                  onTap: () {
                    _speak(option);
                    setState(() => _selectedAnswers[q['id']] = option);
                  },
                  child: Container(
                    width: double.infinity,
                    margin: const EdgeInsets.symmetric(vertical: 2, horizontal: 4),
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: isSpeaking ? Colors.yellow.withValues(alpha: 0.1) : Colors.transparent,
                      border: Border.all(
                        color: isSelected ? (isCorrect ? Colors.green : Colors.red) : Colors.grey.shade100,
                      ),
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            option,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                              color: isSpeaking ? Colors.red : (isSelected ? (isCorrect ? Colors.green : Colors.red) : Colors.black87),
                            ),
                          ),
                        ),
                        if (isSelected)
                          Icon(
                            isCorrect ? Icons.check : Icons.close,
                            color: isCorrect ? Colors.green : Colors.red,
                            size: 14,
                          ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}