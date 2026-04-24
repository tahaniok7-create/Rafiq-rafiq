import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class LikeVocabulary5 extends StatefulWidget {
  const LikeVocabulary5({super.key});

  @override
  State<LikeVocabulary5> createState() => _LikeVocabulary5State();
}

class _LikeVocabulary5State extends State<LikeVocabulary5> {
  final FlutterTts _flutterTts = FlutterTts();
  String _searchQuery = "";

  // قائمة الـ 30 مفردة وجملة المستوحاة من الدرس
  final List<Map<String, String>> _vocabularyList = [
    // --- Hobbies & Actions ---
    {"word": "Playing football", "translation": "لعب كرة القدم", "icon": "⚽"},
    {"word": "Watching TV", "translation": "مشاهدة التلفاز", "icon": "📺"},
    {"word": "Shopping", "translation": "التسوق", "icon": "🛍️"},
    {"word": "Washing the car", "translation": "غسل السيارة", "icon": "🚗"},
    {"word": "Swimming", "translation": "السباحة", "icon": "🏊"},
    {"word": "Running", "translation": "الجري", "icon": "🏃"},
    {"word": "Cooking", "translation": "الطبخ", "icon": "🍳"},
    {"word": "Reading", "translation": "القراءة", "icon": "📚"},
    {"word": "Listening to music", "translation": "الاستماع للموسيقى", "icon": "🎧"},
    {"word": "Painting", "translation": "الرسم", "icon": "🎨"},
    {"word": "Taking photos", "translation": "التقاط الصور", "icon": "📸"},
    {"word": "Riding a bike", "translation": "ركوب الدراجة", "icon": "🚲"},
    {"word": "Help at home", "translation": "المساعدة في المنزل", "icon": "🏠"},
    {"word": "Sleeping", "translation": "النوم", "icon": "😴"},
    {"word": "Eating", "translation": "الأكل", "icon": "🍎"},
    
    // --- Sentences & Grammar Context ---
    {"word": "I like", "translation": "أنا أحب", "icon": "👍"},
    {"word": "I don't like", "translation": "أنا لا أحب", "icon": "👎"},
    {"word": "She likes", "translation": "هي تحب", "icon": "👩‍🦰"},
    {"word": "He doesn't like", "translation": "هو لا يحب", "icon": "👨"},
    {"word": "What do you like?", "translation": "ماذا تحب؟", "icon": "❓"},
    {"word": "Enjoying time", "translation": "الاستمتاع بالوقت", "icon": "😊"},
    {"word": "My hobby", "translation": "هوايتي", "icon": "⭐"},
    {"word": "Every day", "translation": "كل يوم", "icon": "📅"},
    {"word": "At the weekend", "translation": "في عطلة نهاية الأسبوع", "icon": "🎈"},
    {"word": "With my friends", "translation": "مع أصدقائي", "icon": "👫"},
    
    // --- Verb + ing variations ---
    {"word": "Coming", "translation": "القادم / المجيء", "icon": "🏃‍♂️"},
    {"word": "Having fun", "translation": "الحصول على المتعة", "icon": "🎉"},
    {"word": "Sitting", "translation": "الجلوس", "icon": "🪑"},
    {"word": "Doing homework", "translation": "حل الواجب", "icon": "📝"},
    {"word": "Helping mum", "translation": "مساعدة الأم", "icon": "💖"},
  ];

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.5);
  }

  Future<void> _speak(String text) async {
    await _flutterTts.stop();
    await _flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    // تصفية القائمة بناءً على البحث
    final filteredList = _vocabularyList
        .where((item) =>
            item['word']!.toLowerCase().contains(_searchQuery.toLowerCase()) ||
            item['translation']!.contains(_searchQuery))
        .toList();

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("Vocabulary - Unit 6", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: const Color(0xFF6C5CE7),
        elevation: 0,
      ),
      body: Column(
        children: [
          // شريط البحث
          Container(
            padding: const EdgeInsets.all(15),
            color: const Color(0xFF6C5CE7),
            child: TextField(
              onChanged: (value) => setState(() => _searchQuery = value),
              decoration: InputDecoration(
                hintText: "Search word or meaning...",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
              ),
            ),
          ),
          
          // عرض الكلمات
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(10),
              itemCount: filteredList.length,
              itemBuilder: (context, index) {
                final item = filteredList[index];
                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  elevation: 2,
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    leading: Text(item['icon']!, style: const TextStyle(fontSize: 30)),
                    title: Text(
                      item['word']!,
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF4834D4)),
                    ),
                    subtitle: Text(
                      item['translation']!,
                      style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                    ),
                    trailing: const Icon(Icons.volume_up, color: Color(0xFF6C5CE7)),
                    onTap: () => _speak(item['word']!),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _flutterTts.stop();
    super.dispose();
  }
}