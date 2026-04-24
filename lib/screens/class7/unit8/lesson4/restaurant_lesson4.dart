import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class RestaurantLesson4 extends StatefulWidget {
  const RestaurantLesson4({super.key});

  @override
  State<RestaurantLesson4> createState() => _RestaurantLesson4State();
}

class _RestaurantLesson4State extends State<RestaurantLesson4> {
  final FlutterTts _flutterTts = FlutterTts();
  
  final String _fullText = "Yesterday Saleh, Ahmed and Fuad were hungry. They went to a restaurant. Saleh had a cheese sandwich and a Pepsi. Ahmed had a chicken sandwich, an apple and 7-up.";
  
  List<String> _words = [];
  int? _currentWordIndex;
  bool _isPlaying = false;

  @override
  void initState() {
    super.initState();
    _words = _fullText.split(" ");
    _initTts();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.4);
    _flutterTts.setPitch(1.0);

    _flutterTts.setProgressHandler((String text, int start, int end, String word) {
      setState(() {
        _currentWordIndex = _words.indexWhere((element) => 
          element.replaceAll(RegExp(r'[.,]'), '') == word.replaceAll(RegExp(r'[.,]'), ''));
      });
    });

    _flutterTts.setCompletionHandler(() {
      setState(() {
        _isPlaying = false;
        _currentWordIndex = null;
      });
    });
  }

  Future<void> _speak() async {
    setState(() => _isPlaying = true);
    await _flutterTts.speak(_fullText);
  }

  Future<void> _stop() async {
    await _flutterTts.stop();
    setState(() {
      _isPlaying = false;
      _currentWordIndex = null;
    });
  }

  @override
  void dispose() {
    _flutterTts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        // تعديل العنوان ليكون بارزاً واحترافياً
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.restaurant_menu, color: Colors.white, size: 26),
            const SizedBox(width: 12),
            Text(
              "AT THE RESTAURANT",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w900, // خط عريض جداً
                letterSpacing: 1.2,           // تباعد الحروف
                fontSize: 18,
                shadows: [
                  Shadow(color: Colors.black.withOpacity(0.3), blurRadius: 4, offset: const Offset(0, 2))
                ]
              ),
            ),
          ],
        ),
        centerTitle: true,
        backgroundColor: Colors.orange.shade800,
        elevation: 5,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: 180,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.orange.shade100,
                borderRadius: const BorderRadius.vertical(bottom: Radius.circular(30)),
              ),
              child: const Center(child: Text("👨‍🍳 🥪 🥤", style: TextStyle(fontSize: 70))),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  GestureDetector(
                    onTap: _isPlaying ? _stop : _speak,
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: _isPlaying ? Colors.orange : Colors.transparent, 
                          width: 2
                        ),
                        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 10)],
                      ),
                      child: Wrap(
                        spacing: 6,
                        runSpacing: 10,
                        children: List.generate(_words.length, (index) {
                          return Text(
                            _words[index],
                            style: TextStyle(
                              fontSize: 21,
                              fontWeight: _currentWordIndex == index ? FontWeight.bold : FontWeight.normal,
                              color: _currentWordIndex == index ? Colors.red : Colors.black87,
                              backgroundColor: _currentWordIndex == index ? Colors.yellow.shade200 : Colors.transparent,
                            ),
                          );
                        }),
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
                  
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _controlButton(
                        _isPlaying ? Icons.pause_circle_filled : Icons.play_circle_filled, 
                        _isPlaying ? "Listening..." : "Play Story", 
                        _isPlaying ? Colors.orange : Colors.green, 
                        _isPlaying ? _stop : _speak
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 30),
                  // ملخص سريع باستخدام الإيموجي لزيادة الفهم
                  const Divider(),
                  const SizedBox(height: 10),
                  _buildSummaryRow("Saleh had:", "Cheese sandwich & Pepsi 🥪🥤"),
                  _buildSummaryRow("Ahmed had:", "Chicken sandwich, Apple & 7-up 🥪🍎🥤"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryRow(String name, String food) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("$name ", style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.indigo)),
          Expanded(child: Text(food, style: const TextStyle(color: Colors.black54))),
        ],
      ),
    );
  }

  Widget _controlButton(IconData icon, String label, Color color, VoidCallback onPressed) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, size: 28),
      label: Text(label, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 35, vertical: 15),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        elevation: 4,
      ),
    );
  }
}