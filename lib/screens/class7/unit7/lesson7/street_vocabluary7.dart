import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class StreetVocabulary7 extends StatefulWidget {
  const StreetVocabulary7({super.key});

  @override
  State<StreetVocabulary7> createState() => _StreetVocabulary7State();
}

class _StreetVocabulary7State extends State<StreetVocabulary7> {
  final FlutterTts _flutterTts = FlutterTts();
  String? _currentlySpeakingId;
  int? _start, _end;

  // بيانات المفردات المطورة بناءً على درس الشارع والواجبات
  final List<Map<String, dynamic>> _vocabData = [
    {
      "category": "Street Places",
      "items": [
        {"id": "v1", "en": "The post office is in front of the bank.", "ar": "مكتب البريد أمام البنك."},
        {"id": "v2", "en": "I am buying bread at the bakery.", "ar": "أنا أشتري الخبز من المخبز."},
        {"id": "v3", "en": "The supermarket is next to the bookshop.", "ar": "السوبر ماركت بجانب مكتبة الكتب."},
      ]
    },
    {
      "category": "Days & Order",
      "items": [
        {"id": "v4", "en": "Saturday is the first day of the week.", "ar": "السبت هو اليوم الأول من الأسبوع."},
        {"id": "v5", "en": "Sunday is the second day of the week.", "ar": "الأحد هو اليوم الثاني من الأسبوع."},
      ]
    },
    {
      "category": "Giving Directions",
      "items": [
        {"id": "v6", "en": "Where can I buy orange juice?", "ar": "أين يمكنني شراء عصير البرتقال؟"},
        {"id": "v7", "en": "It is over there, on the first floor.", "ar": "إنه هناك، في الطابق الأول."},
      ]
    }
  ];

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.4);
    _flutterTts.setProgressHandler((text, start, end, word) {
      setState(() { _start = start; _end = end; });
    });
    _flutterTts.setCompletionHandler(() {
      setState(() { _currentlySpeakingId = null; _start = null; _end = null; });
    });
  }

  Future<void> _speak(String id, String text) async {
    if (_currentlySpeakingId == id) {
      await _flutterTts.stop();
      setState(() => _currentlySpeakingId = null);
    } else {
      await _flutterTts.stop();
      setState(() => _currentlySpeakingId = id);
      await _flutterTts.speak(text);
    }
  }

  @override
  void dispose() {
    _flutterTts.stop();
    super.dispose();
  }

  Widget _buildHighlightedText(String id, String text) {
    if (_currentlySpeakingId != id || _start == null || _end == null) {
      return Text(text, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500));
    }
    return RichText(
      text: TextSpan(
        style: const TextStyle(fontSize: 18, color: Colors.black, fontWeight: FontWeight.w500),
        children: [
          TextSpan(text: text.substring(0, _start)),
          TextSpan(
            text: text.substring(_start!, _end!),
            style: const TextStyle(color: Colors.red, backgroundColor: Colors.yellowAccent, fontWeight: FontWeight.bold),
          ),
          TextSpan(text: text.substring(_end!)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      appBar: AppBar(
        title: const Text("Street Mastery Vocabulary"),
        backgroundColor: Colors.indigo,
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(15),
        itemCount: _vocabData.length,
        itemBuilder: (context, index) {
          final category = _vocabData[index];
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 5),
                child: Text(category['category'], style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.indigo)),
              ),
              ...category['items'].map<Widget>((item) {
                bool isSpeaking = _currentlySpeakingId == item['id'];
                return Card(
                  elevation: isSpeaking ? 4 : 1,
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(15),
                    leading: CircleAvatar(
                      backgroundColor: isSpeaking ? Colors.orange : Colors.indigo.shade50,
                      child: Icon(Icons.record_voice_over, color: isSpeaking ? Colors.white : Colors.indigo),
                    ),
                    title: _buildHighlightedText(item['id'], item['en']),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Text(
                        item['ar'],
                        style: TextStyle(color: Colors.grey.shade400, fontSize: 14, fontStyle: FontStyle.italic),
                      ),
                    ),
                    onTap: () => _speak(item['id'], item['en']),
                  ),
                );
              }).toList(),
            ],
          );
        },
      ),
    );
  }
}