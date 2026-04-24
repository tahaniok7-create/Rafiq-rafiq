import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class ILikeLesson1 extends StatefulWidget {
  const ILikeLesson1({super.key});

  @override
  State<ILikeLesson1> createState() => _ILikeLesson1State();
}

class _ILikeLesson1State extends State<ILikeLesson1> {
  final FlutterTts _flutterTts = FlutterTts();

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setPitch(1.2); // صوت طفولي ومرح
    _flutterTts.setSpeechRate(0.4);
  }

  Future<void> _speak(String text) async {
    await _flutterTts.speak(text);
  }

  @override
  void dispose() {
    _flutterTts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FBFF),
      appBar: AppBar(
        title: const Text("I like... I don't like...", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.orangeAccent,
        foregroundColor: Colors.white,
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: [
            // 1. شبكة الكلمات (Apples, Dates, Bananas, Cakes)
           Padding(
              padding: const EdgeInsets.all(16.0),
              child: GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                mainAxisSpacing: 10,
                crossAxisSpacing: 15,
                // ✅ هذه القيمة تقلص الارتفاع (كلما زادت القيمة عن 1.0 قل الارتفاع)
                childAspectRatio: 1.5, 
                children: [
                  _buildFoodCard("apples", "🍎", Colors.green.shade100),
                  _buildFoodCard("dates", "🌴", Colors.brown.shade100),
                  _buildFoodCard("bananas", "🍌", Colors.yellow.shade100),
                  _buildFoodCard("cakes", "🧁", Colors.pink.shade100),
                ],
              ),
            ),

            const Divider(thickness: 2, indent: 40, endIndent: 40),

            // 2. قسم الإعجاب وعدم الإعجاب (Smiley Faces)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildExpressionTile("I like apples.", "😊", Colors.green),
                  _buildExpressionTile("I don't like apples.", "☹️", Colors.red),
                ],
              ),
            ),

            // 3. المحادثة التفاعلية (The Dialogue)
            _buildConversationSection(),
            
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  // بطاقة الطعام الكرتونية
  Widget _buildFoodCard(String name, String emoji, Color bgColor) {
    return GestureDetector(
      onTap: () => _speak(name),
      child: Container(
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(25),
          border: Border.all(color: Colors.white, width: 4),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(emoji, style: const TextStyle(fontSize: 60)),
            const SizedBox(height: 5),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15)),
              child: Text(name, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87)),
            ),
          ],
        ),
      ),
    );
  }

  // وجوه التعبير
  Widget _buildExpressionTile(String sentence, String emoji, Color color) {
    return GestureDetector(
      onTap: () => _speak(sentence),
      child: Column(
        children: [
          Text(emoji, style: const TextStyle(fontSize: 70)),
          const SizedBox(height: 10),
          Text(sentence, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: color)),
        ],
      ),
    );
  }

  // قسم المحادثة (أسفل الصفحة)
  Widget _buildConversationSection() {
    return Container(
      margin: const EdgeInsets.all(20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Column(
        children: [
          _buildChatBubble("Do you like dates?", true),
          const SizedBox(height: 15),
          _buildChatBubble("No. I don't like dates. I like bananas.", false),
        ],
      ),
    );
  }

  Widget _buildChatBubble(String text, bool isLeft) {
    return GestureDetector(
      onTap: () => _speak(text),
      child: Align(
        alignment: isLeft ? Alignment.centerLeft : Alignment.centerRight,
        child: Container(
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: isLeft ? Colors.white : Colors.blueAccent,
            borderRadius: BorderRadius.only(
              topLeft: const Radius.circular(20),
              topRight: const Radius.circular(20),
              bottomLeft: isLeft ? Radius.zero : const Radius.circular(20),
              bottomRight: isLeft ? const Radius.circular(20) : Radius.zero,
            ),
            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 5)],
          ),
          child: Text(
            text,
            style: TextStyle(
              color: isLeft ? Colors.black87 : Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}