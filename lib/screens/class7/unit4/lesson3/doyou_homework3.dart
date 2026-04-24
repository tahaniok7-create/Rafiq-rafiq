import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class DoYouHomework3 extends StatefulWidget {
  const DoYouHomework3({super.key});

  @override
  State<DoYouHomework3> createState() => _DoYouHomework3State();
}

class _DoYouHomework3State extends State<DoYouHomework3> with SingleTickerProviderStateMixin {
  final FlutterTts _flutterTts = FlutterTts();
  late TabController _tabController;

  // حالة الصفحة الأولى
  final Map<String, bool> _matrixStatus = {};
  final List<String> _names = ["Bill", "Tom", "Anne", "Mother"];
  final List<Map<String, dynamic>> _drinks = [
    {"name": "Water", "icon": Icons.water_drop_outlined},
    {"name": "Milk", "icon": Icons.opacity},
    {"name": "Pepsi", "icon": Icons.liquor_rounded},
    {"name": "Tea", "icon": Icons.emoji_food_beverage_outlined},
  ];
  final String _storyText = 
      "Listen carefully. Bill wants a glass of water. Tom wants some milk. "
      "Anne wants a pepsi, she likes it cold. Mother wants a hot cup of tea.";

  // حالة الصفحة الثانية (تخزين المفاتيح التي تم النقر عليها)
  final Map<dynamic, bool> _revealedAnswers = {}; 

  final List<Map<String, String>> _grammarItems = [
    {"word": "date", "ans": "a"}, {"word": "apple", "ans": "an"},
    {"word": "coffee", "ans": "some"}, {"word": "bread", "ans": "some"},
    {"word": "tea", "ans": "some"}, {"word": "banana", "ans": "a"},
    {"word": "orange", "ans": "an"}, {"word": "milk", "ans": "some"},
    {"word": "lamb", "ans": "some"}, {"word": "cheese", "ans": "some"},
    {"word": "egg", "ans": "an"}, {"word": "rice", "ans": "some"},
    {"word": "juice", "ans": "some"}, {"word": "chicken", "ans": "some"},
    {"word": "water", "ans": "some"},
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _initTts();
    for (var name in _names) {
      for (var drink in _drinks) {
        _matrixStatus["${name}_${drink['name']}"] = false;
      }
    }
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.4);
    _flutterTts.setPitch(1.2);
  }

  Future<void> _speak(String text) async {
    await _flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Unit 4: Homework 📝", 
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black87)),
        backgroundColor: Colors.white,
        elevation: 0,
        bottom: TabBar(
          controller: _tabController,
          labelColor: const Color(0xFF7BA8F5),
          indicatorColor: const Color(0xFF7BA8F5),
          tabs: const [
            Tab(text: "A: Listen and Do"),
            Tab(text: "B: Grammar"),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildListenAndDoTab(),
          _buildGrammarTab(),
        ],
      ),
    );
  }

  // --- الصفحة الأولى ---
  Widget _buildListenAndDoTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("A   Listen and do.", 
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              IconButton(
                onPressed: () => _speak(_storyText), 
                icon: const Icon(Icons.record_voice_over, color: Color(0xFF7BA8F5), size: 30)
              ),
            ],
          ),
          const Text("Click the speaker to hear the story.\nYes = ✔", 
            style: TextStyle(fontSize: 16, color: Colors.black54)),
          const SizedBox(height: 30),
          Row(
            children: [
              const SizedBox(width: 80),
              ..._drinks.map((d) => Expanded(
                child: Column(children: [
                  Icon(d['icon'], color: Colors.blueGrey), 
                  Text(d['name'], style: const TextStyle(fontSize: 10))
                ])
              )),
            ],
          ),
          const Divider(thickness: 2),
          ..._names.map((name) => Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              children: [
                SizedBox(width: 80, child: Text(name, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold))),
                ..._drinks.map((drink) {
                  String key = "${name}_${drink['name']}";
                  return Expanded(
                    child: GestureDetector(
                      onTap: () {
                        setState(() => _matrixStatus[key] = !(_matrixStatus[key] ?? false));
                        if (_matrixStatus[key]!) _speak("$name wants ${drink['name']}");
                      },
                      child: Container(
                        height: 40,
                        decoration: BoxDecoration(border: Border(bottom: BorderSide(color: Colors.grey.shade300))),
                        child: (_matrixStatus[key] ?? false) 
                          ? const Center(child: Text("✔", style: TextStyle(fontSize: 20, color: Colors.green))) 
                          : null,
                      ),
                    ),
                  );
                }),
              ],
            ),
          )),
          const SizedBox(height: 40),
          const Text("B   Ask and answer.", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          _buildInstructionBox("Does Bill want a glass of milk?", "Yes, he does. / No, he doesn't."),
        ],
      ),
    );
  }

  Widget _buildInstructionBox(String question, String answer) {
    return Container(
      padding: const EdgeInsets.all(15),
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.blue.withOpacity(0.05),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: const Color(0xFF7BA8F5).withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: () => _speak(question),
            child: Text(question, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold))
          ),
          const Divider(),
          GestureDetector(
            onTap: () => _speak(answer),
            child: Text(answer, style: const TextStyle(fontSize: 16, color: Colors.blueAccent, fontWeight: FontWeight.w500))
          ),
        ],
      ),
    );
  }

  // --- الصفحة الثانية ---
  Widget _buildGrammarTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("B   Write.", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const Text("What do you want?\nWrite a, an or some.", style: TextStyle(fontSize: 18, color: Colors.black54)),
          const SizedBox(height: 20),
          
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2, childAspectRatio: 3.5, crossAxisSpacing: 20,
            ),
            itemCount: _grammarItems.length,
            itemBuilder: (context, index) {
              bool isShown = _revealedAnswers[index] ?? false;
              return GestureDetector(
                onTap: () {
                  setState(() => _revealedAnswers[index] = true);
                  _speak("${_grammarItems[index]['ans']} ${_grammarItems[index]['word']}");
                },
                child: Container(
                  decoration: BoxDecoration(border: Border(bottom: BorderSide(color: Colors.grey.shade300))),
                  child: Row(
                    children: [
                      Text(isShown ? _grammarItems[index]['ans']! : "_______", 
                        style: TextStyle(
                          color: isShown ? Colors.blue.shade700 : Colors.grey.shade400, 
                          fontWeight: FontWeight.bold, fontSize: 18)),
                      const SizedBox(width: 10),
                      Text(_grammarItems[index]['word']!, style: const TextStyle(fontSize: 18)),
                    ],
                  ),
                ),
              );
            },
          ),

          const SizedBox(height: 40),
          const Text("C   Write the letters. Say the words.", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          _buildLetterPart("1", [
            {"full": "water", "suffix": "er"}, {"full": "ruler", "suffix": "er"},
            {"full": "rubber", "suffix": "er"}, {"full": "number", "suffix": "er"},
            {"full": "father", "suffix": "er"}, {"full": "mother", "suffix": "er"},
            {"full": "sister", "suffix": "er"}, {"full": "brother", "suffix": "er"},
          ]),
          const SizedBox(height: 25),
          _buildLetterPart("2", [
            {"full": "apple", "suffix": "le"}, {"full": "bottle", "suffix": "le"},
            {"full": "table", "suffix": "le"},
          ]),
        ],
      ),
    );
  }

  Widget _buildLetterPart(String num, List<Map<String, String>> wordData) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("$num   ", style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        Expanded(
          child: Wrap(
            spacing: 15, runSpacing: 15,
            children: wordData.map((data) {
              String fullWord = data['full']!;
              String suffix = data['suffix']!;
              String mainPart = fullWord.substring(0, fullWord.length - suffix.length);
              bool isRevealed = _revealedAnswers[fullWord] ?? false;

              return GestureDetector(
                onTap: () {
                  setState(() => _revealedAnswers[fullWord] = true);
                  _speak(fullWord);
                },
                child: Container(
                  padding: const EdgeInsets.only(bottom: 2),
                  decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: Colors.black12))),
                  child: RichText(
                    text: TextSpan(
                      style: const TextStyle(fontSize: 19, color: Colors.black),
                      children: [
                        TextSpan(text: mainPart),
                        TextSpan(
                          text: isRevealed ? suffix : "_" * suffix.length,
                          style: TextStyle(
                            color: isRevealed ? Colors.blue.shade700 : Colors.grey.shade400,
                            fontWeight: isRevealed ? FontWeight.bold : FontWeight.normal,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        )
      ],
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    _flutterTts.stop();
    super.dispose();
  }
}