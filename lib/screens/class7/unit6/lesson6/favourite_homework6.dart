import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class FavouriteHomework6 extends StatefulWidget {
  const FavouriteHomework6({super.key});

  @override
  State<FavouriteHomework6> createState() => _FavouriteHomework6State();
}

class _FavouriteHomework6State extends State<FavouriteHomework6> {
  final FlutterTts _flutterTts = FlutterTts();

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setPitch(1.0);
    _flutterTts.setSpeechRate(0.4);
  }

  Future<void> _speak(String text) async {
    await _flutterTts.stop();
    await _flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F2F5),
      appBar: AppBar(
        title: const Text("Homework: My Favourite", 
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.indigo,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            // القسم الأول: استخراج مفضلات توم (صفحة 54)
            _buildSectionCard(
              title: "B. Find Tom's favourite . . .",
              content: Column(
                children: [
                  _buildQuestionRow("Colour", "Red"),
                  _buildQuestionRow("Food", "Chicken"),
                  _buildQuestionRow("Drink", "Pepsi"),
                  _buildQuestionRow("Pastime", "Playing football"),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // القسم الثاني: إكمال الجمل (صفحة 55)
            _buildSectionCard(
              title: "A. Read and write about Tom",
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildCompleteSentence(
                    "1. Tom likes blue, green and yellow, but his favourite colour is ",
                    "red.",
                    Icons.palette,
                  ),
                  const Divider(),
                  _buildCompleteSentence(
                    "2. He likes meat and rice, but his favourite food is ",
                    "chicken.",
                    Icons.restaurant,
                  ),
                  const Divider(),
                  _buildCompleteSentence(
                    "3. He likes many drinks, but his favourite drink is ",
                    "Pepsi.",
                    Icons.local_drink,
                  ),
                  const Divider(),
                  _buildCompleteSentence(
                    "4. He doesn't like swimming, his favourite pastime is ",
                    "playing football.",
                    Icons.sports_soccer,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // تذييل الصفحة بالارقام
            const Text("Pages 54 - 55", 
              style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // تصميم حاوية القسم
  Widget _buildSectionCard({required String title, required Widget content}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.indigo.withOpacity(0.2), width: 2),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.indigo)),
          const SizedBox(height: 15),
          content,
        ],
      ),
    );
  }

  // بناء صف السؤال والجواب (للقسم الأول)
  Widget _buildQuestionRow(String label, String answer) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: InkWell(
        onTap: () => _speak("$label. The answer is $answer"),
        child: Row(
          children: [
            Text("$label: ", style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
            const SizedBox(width: 10),
            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: const BoxDecoration(
                  border: Border(bottom: BorderSide(color: Colors.blueAccent, width: 1.5)),
                ),
                child: Text(answer, 
                  style: const TextStyle(fontSize: 17, color: Colors.blue, fontWeight: FontWeight.bold, fontStyle: FontStyle.italic)),
              ),
            ),
            const Icon(Icons.volume_up, color: Colors.grey, size: 20),
          ],
        ),
      ),
    );
  }

  // بناء الجملة المكتملة (للقسم الثاني)
  Widget _buildCompleteSentence(String text, String answer, IconData icon) {
    return InkWell(
      onTap: () => _speak(text + answer),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, size: 18, color: Colors.orange),
                const SizedBox(width: 8),
                const Text("Read & Listen", style: TextStyle(fontSize: 12, color: Colors.grey)),
              ],
            ),
            const SizedBox(height: 5),
            RichText(
              text: TextSpan(
                style: const TextStyle(fontSize: 16, color: Colors.black87, height: 1.5),
                children: [
                  TextSpan(text: text),
                  TextSpan(
                    text: answer,
                    style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold, decoration: TextDecoration.underline),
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