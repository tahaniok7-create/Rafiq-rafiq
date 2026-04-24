import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class TimeHomework3 extends StatefulWidget {
  const TimeHomework3({super.key});

  @override
  State<TimeHomework3> createState() => _TimeHomework3State();
}

class _TimeHomework3State extends State<TimeHomework3> {
  final FlutterTts flutterTts = FlutterTts();
  final Set<String> _revealedWords = {};
  final Set<int> _revealedCrosswordRows = {}; 

  Future<void> _speak(String text) async {
    await flutterTts.setLanguage("en-US");
    await flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: const Color(0xFFF8FAFC),
        appBar: AppBar(
          title: const Text("Unit 5 Homework"),
          backgroundColor: const Color(0xFF5F8ACF),
          bottom: const TabBar(
            indicatorColor: Colors.white,
            tabs: [
              Tab(icon: Icon(Icons.looks_one), text: "Page 37"),
              Tab(icon: Icon(Icons.looks_two), text: "Page 40"),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildPage37(),
            _buildPage40(),
          ],
        ),
      ),
    );
  }

  // --- محتوى الصفحة 37 ---
  Widget _buildPage37() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionHeader("Count and write (Singular & Plural)"),
          _buildPaperContainer([
            _buildCountRow("🚗", "a car", "3", "cars"),
            _buildCountRow("🧽", "a rubber", "5", "rubbers"),
            _buildCountRow("☕", "a cup", "4", "cups"),
            _buildCountRow("🍊", "an orange", "6", "oranges"),
            _buildCountRow("🍎", "an apple", "2", "apples"),
            _buildCountRow("🍼", "a bottle", "7", "bottles"),
          ]),
          const SizedBox(height: 20),
          _buildSectionHeader("Part 2: es endings"),
          _buildPaperContainer([
            _buildCountRow("⌚", "a watch", "4", "watches"),
            _buildCountRow("📦", "a box", "3", "boxes"),
            _buildCountRow("🥛", "a glass", "3", "glasses"),
            _buildCountRow("🚌", "a bus", "2", "buses"),
          ]),
          const SizedBox(height: 20),
          _buildSectionHeader("Look! (Irregular Plurals)"),
          _buildPaperContainer([
            _buildCountRow("👨", "a man", "2", "men"),
            _buildCountRow("🧕", "a woman", "3", "women"),
            _buildCountRow("🐟", "a fish", "4", "fish"),
          ]),
        ],
      ),
    );
  }

  // --- محتوى الصفحة 40 ---
  Widget _buildPage40() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionHeader("A. Write the letters. Say the words."),
          _buildPaperContainer([
            const Text("Tap to see missing letters (th):", style: TextStyle(fontStyle: FontStyle.italic, color: Colors.grey)),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _buildClickableWord("the", "the"), _buildClickableWord("this", "th_is"),
                _buildClickableWord("that", "th_at"), _buildClickableWord("they", "th_ey"),
                _buildClickableWord("their", "th_eir"), _buildClickableWord("father", "fa_th_er"),
                _buildClickableWord("mother", "mo_th_er"), _buildClickableWord("brother", "bro_th_er"),
                _buildClickableWord("thanks", "th_anks"), _buildClickableWord("thing", "th_ing"),
                _buildClickableWord("thirsty", "th_irsty"), _buildClickableWord("thursday", "th_ursday"),
                _buildClickableWord("three", "th_ree"), _buildClickableWord("teeth", "tee_th_"),
              ],
            ),
          ]),
          const SizedBox(height: 25),
          
          _buildSectionHeader("B. Look and write (A word tree)"),
          _buildPaperContainer([
            const Text("Tap numbers to reveal words:", style: TextStyle(fontStyle: FontStyle.italic, color: Colors.grey)),
            const SizedBox(height: 20),
            
            // شبكة الكلمات المتقاطعة
            _buildCrosswordRow(1, "☕", "CUP OF TEA"),
            _buildCrosswordRow(2, "🏫", "SCHOOL"),
            _buildCrosswordRow(3, "🍳", "COOKING"),
            _buildCrosswordRow(4, "🔢", "TWELVE"),
            _buildCrosswordRow(5, "🍼", "BOTTLE"),
            _buildCrosswordRow(6, "🗓️", "SUNDAY"),
            
            // ✅ السهم المطلوب: يبدأ من تحت المربع الثالث في الكلمة السادسة
            const SizedBox(height: 10),
            Row(
              children: [
                const SizedBox(width: 60), // موازنة مع أرقام الكلمات
                const SizedBox(width: 64), // تخطي أول حرفين (S, U) للوصول للحرف الثالث (N)
                Column(
                  children: [
                    const Icon(Icons.arrow_upward_rounded, color: Colors.blue, size: 30),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(color: Colors.blue, borderRadius: BorderRadius.circular(5)),
                      child: const Text("CLOUDS", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12)),
                    ),
                  ],
                ),
              ],
            ),
          ]),
          
          const SizedBox(height: 25),
          _buildSectionHeader("C. What's the time, please?"),
          _buildPaperContainer([
            _buildTimeQuestion(),
          ]),
        ],
      ),
    );
  }

  // --- مكونات تصميم الشبكة (Crossword) ---
  Widget _buildCrosswordRow(int number, String emoji, String word) {
    bool isRevealed = _revealedCrosswordRows.contains(number);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2), // تقليل المسافة الرأسية لتبدو الشبكة متصلة
      child: Row(
        children: [
          SizedBox(
            width: 60,
            child: Text("$number. $emoji", style: const TextStyle(fontSize: 16)),
          ),
          GestureDetector(
            onTap: () {
              setState(() => _revealedCrosswordRows.add(number));
              _speak(word);
            },
            child: Row(
              children: List.generate(word.length, (index) {
                if (word[index] == " ") return const SizedBox(width: 10);
                return Container(
                  width: 30,
                  height: 30,
                  margin: const EdgeInsets.all(1),
                  decoration: BoxDecoration(
                    color: isRevealed ? Colors.white : Colors.grey[200],
                    border: Border.all(color: isRevealed ? Colors.blue : Colors.grey[400]!),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Center(
                    child: Text(
                      isRevealed ? word[index] : "",
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                    ),
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }

  // --- المكونات المساعدة الأخرى ---

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.indigo)),
    );
  }

  Widget _buildPaperContainer(List<Widget> children) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: children),
    );
  }

  Widget _buildCountRow(String emoji, String singular, String count, String plural) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Text(emoji, style: const TextStyle(fontSize: 22)),
          const SizedBox(width: 15),
          Expanded(child: InkWell(onTap: () => _speak(singular), child: Text(singular, style: const TextStyle(fontSize: 15)))),
          const Icon(Icons.arrow_forward_rounded, size: 14, color: Colors.grey),
          const SizedBox(width: 10),
          Expanded(child: InkWell(onTap: () => _speak("$count $plural"), child: Text("$count $plural", style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.blue)))),
        ],
      ),
    );
  }

  Widget _buildClickableWord(String fullWord, String displayTemplate) {
    bool isRevealed = _revealedWords.contains(fullWord);
    return InkWell(
      onTap: () { setState(() => _revealedWords.add(fullWord)); _speak(fullWord); },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(color: isRevealed ? Colors.green[50] : Colors.blue[50], borderRadius: BorderRadius.circular(8)),
        child: Text(isRevealed ? fullWord : displayTemplate, style: TextStyle(fontSize: 15, color: isRevealed ? Colors.green[800] : Colors.blue[800])),
      ),
    );
  }

  Widget _buildTimeQuestion() {
    return Column(
      children: [
        const Text("What's the time, please?", style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        const Icon(Icons.access_time, size: 40, color: Colors.orange),
        const SizedBox(height: 10),
        TextField(
          textAlign: TextAlign.center,
          decoration: InputDecoration(hintText: "It's ...", filled: true, fillColor: Colors.grey[100], border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none)),
        ),
      ],
    );
  }
}