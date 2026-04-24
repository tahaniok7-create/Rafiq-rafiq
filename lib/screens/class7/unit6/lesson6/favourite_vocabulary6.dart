import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class FavouriteVocabulary6 extends StatefulWidget {
  const FavouriteVocabulary6({super.key});

  @override
  State<FavouriteVocabulary6> createState() => _FavouriteVocabulary6State();
}

class _FavouriteVocabulary6State extends State<FavouriteVocabulary6> {
  final FlutterTts _flutterTts = FlutterTts();
  String? _activeWord;

  // القائمة المحدثة بصيغة الجمل الكاملة
  final Map<String, List<Map<String, String>>> _vocabData = {
    "Colours": [
      {"en": "My favourite colour is Red", "ar": "لوني المفضل هو الأحمر"},
      {"en": "My favourite colour is Blue", "ar": "لوني المفضل هو الأزرق"},
      {"en": "My favourite colour is Green", "ar": "لوني المفضل هو الأخضر"},
      {"en": "My favourite colour is Yellow", "ar": "لوني المفضل هو الأصفر"},
      {"en": "My favourite colour is Orange", "ar": "لوني المفضل هو البرتقالي"},
      {"en": "My favourite colour is Pink", "ar": "لوني المفضل هو الوردي"},
    ],
    "Food": [
      {"en": "My favourite food is Meat", "ar": "طعامي المفضل هو اللحم"},
      {"en": "My favourite food is Rice", "ar": "طعامي المفضل هو الأرز"},
      {"en": "My favourite food is Chicken", "ar": "طعامي المفضل هو الدجاج"},
      {"en": "My favourite food is Fish", "ar": "طعامي المفضل هو السمك"},
      {"en": "My favourite food is Pizza", "ar": "طعامي المفضل هو البيتزا"},
      {"en": "My favourite food is Apple", "ar": "فاكهتي المفضلة هي التفاح"},
    ],
    "Drinks": [
      {"en": "My favourite drink is Pepsi", "ar": "مشروبي المفضل هو البيبسي"},
      {"en": "My favourite drink is Water", "ar": "مشروبي المفضل هو الماء"},
      {"en": "My favourite drink is Milk", "ar": "مشروبي المفضل هو الحليب"},
      {"en": "My favourite drink is Juice", "ar": "مشروبي المفضل هو العصير"},
      {"en": "My favourite drink is Tea", "ar": "مشروبي المفضل هو الشاي"},
    ],
    "Pastimes & Hobbies": [
      {"en": "My favourite pastime is Playing football", "ar": "هوايتي المفضلة لعب كرة القدم"},
      {"en": "My favourite pastime is Swimming", "ar": "هوايتي المفضلة هي السباحة"},
      {"en": "My favourite pastime is Reading", "ar": "هوايتي المفضلة هي القراءة"},
      {"en": "My favourite pastime is Running", "ar": "هوايتي المفضلة هي الجري"},
      {"en": "My favourite pastime is Cooking", "ar": "هوايتي المفضلة هي الطبخ"},
    ],
    "Expressions": [
      {"en": "This is my favourite", "ar": "هذا هو مفضلي"},
      {"en": "I like this", "ar": "أنا أحب هذا"},
      {"en": "It is the best", "ar": "إنه الأفضل"},
      {"en": "Yes, I do", "ar": "نعم، أنا أفعل"},
      {"en": "What is your favourite?", "ar": "ما هو مفضلك؟"},
      {"en": "I don't like it", "ar": "أنا لا أحبه"},
    ]
  };

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setPitch(1.0);
    _flutterTts.setSpeechRate(0.4); // سرعة هادئة لتسهيل الفهم
    _flutterTts.setCompletionHandler(() => setState(() => _activeWord = null));
  }

  Future<void> _speak(String text) async {
    await _flutterTts.stop();
    setState(() => _activeWord = text);
    await _flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),
      appBar: AppBar(
        title: const Text("My Favourite Vocabulary", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.amber.shade800,
        centerTitle: true,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: _vocabData.entries.map((category) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(10, 20, 10, 10),
                child: Text(
                  category.key,
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.amber.shade900),
                ),
              ),
              // استخدمت هنا قائمة عادية بدلاً من Grid لتناسب طول الجمل الجديدة
              ...category.value.map((item) {
                bool isActive = _activeWord == item['en'];
                return _buildFullSentenceCard(item['en']!, item['ar']!, isActive);
              }).toList(),
            ],
          );
        }).toList(),
      ),
    );
  }

  Widget _buildFullSentenceCard(String en, String ar, bool isActive) {
    return GestureDetector(
      onTap: () => _speak(en),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
        decoration: BoxDecoration(
          color: isActive ? Colors.amber.shade100 : Colors.white,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: isActive ? Colors.amber.shade700 : Colors.grey.shade200,
            width: 2,
          ),
          boxShadow: [
            if (isActive) BoxShadow(color: Colors.amber.withOpacity(0.2), blurRadius: 5)
          ],
        ),
        child: Row(
          children: [
            Icon(Icons.volume_up_rounded, color: isActive ? Colors.amber.shade800 : Colors.grey),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    en,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: isActive ? Colors.amber.shade900 : Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    ar,
                    style: TextStyle(fontSize: 14, color: Colors.grey.shade600, fontStyle: FontStyle.italic),
                  ),
                ],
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