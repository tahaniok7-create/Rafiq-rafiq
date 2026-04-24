import 'package:flutter/material.dart';

class GreetingHomeworkScreen extends StatefulWidget {
  const GreetingHomeworkScreen({super.key});

  @override
  State<GreetingHomeworkScreen> createState() => _GreetingHomeworkScreenState();
}

class _GreetingHomeworkScreenState extends State<GreetingHomeworkScreen> {
  final Map<String, bool> score = {};
  
  final Map<String, String> choices = {
    'Good Morning': '🌅',
    'Good Night': '🌙',
    'Hello': '👋',
    'Goodbye': '🏃‍♂️',
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF9C4), // خلفية صفراء فاتحة للأطفال
      appBar: AppBar(
        title: const Text("Play & Learn! 🧩", 
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 25)),
        backgroundColor: Colors.orangeAccent,
        centerTitle: true,
        elevation: 10,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),
            const Text(
              "Drag the word to the picture! 🎈",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.deepOrange),
            ),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                // عمود الكلمات (Draggables)
                Column(
                  children: choices.keys.map((element) {
                    return Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Draggable<String>(
                        data: element,
                        feedback: _buildEmojiCard(element, Colors.orange.withValues(alpha: 0.1)),
                        childWhenDragging: _buildEmojiCard(element, Colors.grey),
                        child: score[element] == true 
                            ? const SizedBox(height: 70, width: 130) // تختفي الكلمة عند الحل
                            : _buildEmojiCard(element, Colors.orangeAccent),
                      ),
                    );
                  }).toList(),
                ),

                // عمود الأهداف (DragTargets) - تم تحديثه هنا ✅
                Column(
                  children: choices.keys.map((element) {
                    return Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: DragTarget<String>(
                        // التحديث الجديد: استخدام onWillAcceptWithDetails
                        onWillAcceptWithDetails: (details) => details.data == element,
                        // التحديث الجديد: استخدام onAcceptWithDetails
                        onAcceptWithDetails: (details) {
                          setState(() {
                            score[element] = true;
                          });
                          _showWowDialog();
                        },
                        builder: (context, candidateData, rejectedData) {
                          if (score[element] == true) {
                            return _buildSuccessBox(choices[element]!);
                          } else {
                            return _buildTargetBox(choices[element]!);
                          }
                        },
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
            
            if (score.length == choices.length)
              Padding(
                padding: const EdgeInsets.only(top: 40),
                child: Column(
                  children: [
                    const Text("YOU ARE A STAR! ⭐", style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Colors.green)),
                    const SizedBox(height: 10),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.green, padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15)),
                      onPressed: () => setState(() => score.clear()),
                      child: const Text("Play Again 🔄", style: TextStyle(fontSize: 20, color: Colors.white)),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  // تصميم كرت الكلمة
  Widget _buildEmojiCard(String text, Color color) {
    return Material(
      elevation: 5,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        height: 70,
        width: 140,
        alignment: Alignment.center,
        decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(20)),
        child: Text(text, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
      ),
    );
  }

  // تصميم صندوق الهدف
  Widget _buildTargetBox(String emoji) {
    return Container(
      height: 80,
      width: 80,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.orangeAccent, width: 3),
      ),
      child: Text(emoji, style: const TextStyle(fontSize: 40)),
    );
  }

  // تصميم صندوق النجاح
  Widget _buildSuccessBox(String emoji) {
    return Container(
      height: 80,
      width: 80,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.greenAccent,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.green, width: 3),
      ),
      child: const Icon(Icons.star, color: Colors.orange, size: 50),
    );
  }

  void _showWowDialog() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Amazing! 🍭", textAlign: TextAlign.center, style: TextStyle(fontSize: 20)),
        backgroundColor: Colors.pinkAccent,
        duration: Duration(milliseconds: 500),
      ),
    );
  }
}