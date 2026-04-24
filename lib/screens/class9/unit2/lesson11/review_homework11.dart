import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class ReviewHomework11 extends StatefulWidget {
  const ReviewHomework11({super.key});

  @override
  State<ReviewHomework11> createState() => _ReviewHomework11State();
}

class _ReviewHomework11State extends State<ReviewHomework11> {
  final FlutterTts _flutterTts = FlutterTts();
  
  // خريطة لتتبع حالة ظهور الإجابة لكل سؤال
  final Map<String, bool> _revealedAnswers = {};

  @override
  void initState() {
    super.initState();
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.4);
  }

  Future<void> _speak(String text) async {
    await _flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA), // خلفية هادئة واحترافية
      appBar: AppBar(
        title: const Text("Unit 2 Review & Homework", 
            style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 18)),
        backgroundColor: Colors.white,
        elevation: 0.5,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // WB Page 34 - Section D: Definitions
            _buildSectionTitle("WB Page 34 - Definitions (Section D)"),
            _buildExerciseItem("1", "A sick person in hospital.", "A patient"),
            _buildExerciseItem("2", "You plant seeds in this.", "Soil"),
            _buildExerciseItem("3", "They kill plants.", "Pests"),
            _buildExerciseItem("4", "A very large stone.", "A rock"),
            _buildExerciseItem("5", "To speak very quietly.", "To whisper"),
            _buildExerciseItem("6", "Forks, spades and hoes are garden ...", "tools"),
            _buildExerciseItem("7", "This animal has a trunk.", "An elephant"),
            _buildExerciseItem("8", "This animal has a mane.", "A lion"),
            _buildExerciseItem("9", "Two things you can use to water a garden.", "A hose, a watering-can"),
            _buildExerciseItem("10", "Bowls, cups and glasses are ...", "crockery"),

            const Padding(
              padding: EdgeInsets.symmetric(vertical: 20),
              child: Divider(height: 1, thickness: 1.2, color: Color(0xFFE0E0E0)),
            ),

            // WB Page 33 - Section A, B, C
            _buildSectionTitle("WB Page 33 - Language (A, B, C)"),
            _buildSubTitle("A. Write the nouns:"),
            _buildVocabularyGrid([
              {"q": "appear", "a": "appearance"},
              {"q": "describe", "a": "description"},
              {"q": "water", "a": "water"},
              {"q": "plant", "a": "plant"},
              {"q": "visit", "a": "visitor"},
              {"q": "weigh", "a": "weight"},
            ]),

            const SizedBox(height: 25),
            _buildSubTitle("B. Past Tense forms:"),
            _buildVocabularyGrid([
              {"q": "bite", "a": "bit"},
              {"q": "reply", "a": "replied"},
              {"q": "shake", "a": "shook"},
              {"q": "answer", "a": "answered"},
            ]),

            const SizedBox(height: 25),
            _buildSubTitle("C. Opposites:"),
            _buildVocabularyGrid([
              {"q": "fair", "a": "unfair"},
              {"q": "friendly", "a": "unfriendly"},
              {"q": "polite", "a": "impolite"},
              {"q": "fat", "a": "thin"},
              {"q": "tidy", "a": "untidy"},
              {"q": "artificial", "a": "natural"},
              {"q": "remember", "a": "forget"},
              {"q": "lazy", "a": "hard-working"},
              {"q": "helpful", "a": "unhelpful"},
              {"q": "young", "a": "old"},
            ]),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16, top: 8),
      child: Row(
        children: [
          Container(width: 4, height: 24, color: Colors.blueAccent),
          const SizedBox(width: 10),
          Text(
            title,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF2D3142)),
          ),
        ],
      ),
    );
  }

  Widget _buildSubTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12, left: 4),
      child: Text(
        title,
        style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.blueGrey.shade700),
      ),
    );
  }

  Widget _buildExerciseItem(String num, String question, String answer) {
    bool isRevealed = _revealedAnswers[num] ?? false;

    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        decoration: BoxDecoration(
          color: isRevealed ? Colors.blueAccent.withOpacity(0.02) : Colors.white,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: isRevealed ? Colors.blueAccent : Colors.transparent,
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(15),
            onTap: () {
              setState(() {
                _revealedAnswers[num] = !isRevealed;
              });
              if (!isRevealed) {
                _speak("$question The answer is $answer");
              }
            },
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("$num.", style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.blueAccent)),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(question, 
                          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500, color: Color(0xFF4F5D75))),
                      ),
                    ],
                  ),
                  AnimatedSize(
                    duration: const Duration(milliseconds: 250),
                    child: SizedBox(
                      width: double.infinity,
                      child: isRevealed 
                        ? Padding(
                            padding: const EdgeInsets.only(top: 12),
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                              decoration: BoxDecoration(
                                color: Colors.green.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text("Answer: $answer", 
                                style: const TextStyle(fontSize: 15, color: Colors.green, fontWeight: FontWeight.bold)),
                            ),
                          )
                        : const Padding(
                            padding: EdgeInsets.only(top: 12),
                            child: Row(
                              children: [
                                Icon(Icons.touch_app, size: 16, color: Colors.grey),
                                SizedBox(width: 4),
                                Text("Tap to reveal", style: TextStyle(fontSize: 13, color: Colors.grey, fontStyle: FontStyle.italic)),
                              ],
                            ),
                          ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildVocabularyGrid(List<Map<String, String>> items) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 2.5,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemCount: items.length,
      itemBuilder: (context, index) {
        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 8, offset: const Offset(0, 2)),
            ],
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: () => _speak("${items[index]['q']} ... ${items[index]['a']}"),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(items[index]['q']!, 
                      style: const TextStyle(fontSize: 11, color: Colors.blueGrey, fontWeight: FontWeight.w400), textAlign: TextAlign.center),
                    const SizedBox(height: 4),
                    Text(items[index]['a']!, 
                      style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Colors.blueAccent), textAlign: TextAlign.center),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    _flutterTts.stop();
    super.dispose();
  }
}