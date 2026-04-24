import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class BobWantVocabulary5 extends StatefulWidget {
  const BobWantVocabulary5({super.key});

  @override
  State<BobWantVocabulary5> createState() => _BobWantVocabulary5State();
}

class _BobWantVocabulary5State extends State<BobWantVocabulary5> {
  final FlutterTts _flutterTts = FlutterTts();

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.4);
    _flutterTts.setPitch(1.0);
  }

  Future<void> _speak(String text) async {
    await _flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Vocabulary - Unit 4",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontFamily: 'Arial'),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionHeader("A. Things to Eat & Drink"),
            _buildClassicGrid([
              {"w": "Cakes", "e": "🍰"},
              {"w": "Oranges", "e": "🍊"},
              {"w": "Bread", "e": "🍞"},
              {"w": "Cheese", "e": "🧀"},
              {"w": "Meat", "e": "🥩"},
              {"w": "Juice", "e": "🧃"},
              {"w": "Tea", "e": "☕"},
              {"w": "Coffee", "e": "🍵"},
            ]),
            const SizedBox(height: 30),
            
            _buildSectionHeader("B. School & Objects"),
            _buildClassicGrid([
              {"w": "Camera", "e": "📷"},
              {"w": "Desk", "e": "📑"},
              {"w": "Chair", "e": "🪑"},
              {"w": "Pen", "e": "🖊️"},
              {"w": "Pencil", "e": "✏️"},
              {"w": "Bag", "e": "🎒"},
              {"w": "Door", "e": "🚪"},
              {"w": "Bicycle", "e": "🚲"},
            ]),
            const SizedBox(height: 30),

            _buildSectionHeader("C. Animals & Colors"),
            _buildClassicGrid([
              {"w": "Cat", "e": "🐱"},
              {"w": "Camel", "e": "🐪"},
              {"w": "Bird", "e": "🐦"},
              {"w": "Brown", "e": "🟫"},
            ]),
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 20),
              child: Divider(thickness: 2, color: Colors.black12),
            ),
            const Center(
              child: Text("Can you say these words? 🗣️", 
                style: TextStyle(fontSize: 18, fontStyle: FontStyle.italic, color: Colors.grey)),
            ),
          ],
        ),
      ),
    );
  }

  // رأس القسم بنفس نمط الكتاب (أسود عريض)
  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.w900,
          color: Colors.black,
          fontFamily: 'Arial',
        ),
      ),
    );
  }

  // شبكة عرض الكلمات بنمط الكتاب المدرسي (مربعات محددة بخطوط بسيطة)
  Widget _buildClassicGrid(List<Map<String, String>> items) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 1.5,
        mainAxisSpacing: 15,
        crossAxisSpacing: 15,
      ),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        return GestureDetector(
          onTap: () => _speak(item['w']!),
          child: Container(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.black, width: 1.5), // تحديد تماماً مثل الكتاب
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                Expanded(
                  flex: 2,
                  child: Center(
                    child: Text(item['e']!, style: const TextStyle(fontSize: 40)),
                  ),
                ),
                const VerticalDivider(color: Colors.black, thickness: 1.5, width: 0),
                Expanded(
                  flex: 3,
                  child: Center(
                    child: Text(
                      item['w']!,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Courier', // نمط خط يشبه الكتابة اليدوية أو المطبوعة القديمة
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}