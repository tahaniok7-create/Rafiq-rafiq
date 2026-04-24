import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class LikeHomework5 extends StatefulWidget {
  const LikeHomework5({super.key});

  @override
  State<LikeHomework5> createState() => _LikeHomework5State();
}

class _LikeHomework5State extends State<LikeHomework5> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final FlutterTts _flutterTts = FlutterTts();
  String? _activeText;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _initTts();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setPitch(1.0);
    _flutterTts.setSpeechRate(0.5);
    _flutterTts.setCompletionHandler(() => setState(() => _activeText = null));
  }

  Future<void> _speak(String text) async {
    setState(() => _activeText = text);
    await _flutterTts.stop();
    await _flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Rafiq - Unit 6", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: const Color(0xFF6C5CE7),
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.white,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          tabs: const [
            Tab(text: "Matching & Order"),
            Tab(text: "Grammar Rules"),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildMatchingAndOrderTab(),
          _buildGrammarTab(),
        ],
      ),
    );
  }

  // --- التبويب الأول: التوصيل والترتيب ---
  Widget _buildMatchingAndOrderTab() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        _buildSectionHeader("6.10  A  Read and draw lines."),
        _buildMatchingRow("1", "Ali likes", "playing football."),
        _buildMatchingRow("2", "Salwa likes", "watching TV."),
        _buildMatchingRow("3", "Salwa doesn't like", "shopping."),
        _buildMatchingRow("4", "Fuad doesn't like", "washing the car."),
        const Divider(height: 40),
        _buildSectionHeader("B  Re-order and write."),
        _buildOrderTask("1", "https://cdn-icons-png.flaticon.com/512/5329/5329949.png", ["Ali", "playing football.", "likes"], "Ali likes playing football."),
        _buildOrderTask("2", "https://cdn-icons-png.flaticon.com/512/3075/3075923.png", ["watching TV.", "likes", "Salwa"], "Salwa likes watching TV."),
        _buildOrderTask("3", "https://cdn-icons-png.flaticon.com/512/2319/2319840.png", ["doesn't like", "Fuad", "washing the car."], "Fuad doesn't like washing the car."),
      ],
    );
  }

  // --- التبويب الثاني: قواعد إضافة ing ---
  Widget _buildGrammarTab() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        _buildSectionHeader("6.14  Read and write (Verb + ing)"),
        const SizedBox(height: 10),
        _buildGrammarGroup("Standard Rules", [
          {"q": "play", "a": "playing"},
          {"q": "go", "a": "going"},
          {"q": "watch", "a": "watching"},
          {"q": "listen", "a": "listening"},
        ]),
        _buildGrammarGroup("Drop the 'e'", [
          {"q": "have", "a": "having"},
          {"q": "come", "a": "coming"},
          {"q": "ride", "a": "riding"},
          {"q": "take", "a": "taking"},
        ], note: "Look! hav_e + ing"),
        _buildGrammarGroup("Double the Letter", [
          {"q": "swim", "a": "swimming"},
          {"q": "run", "a": "running"},
          {"q": "shop", "a": "shopping"},
          {"q": "sit", "a": "sitting"},
        ], note: "Look! sit + t + ing"),
      ],
    );
  }

  Widget _buildGrammarGroup(String title, List<Map<String, String>> verbs, {String? note}) {
    return Card(
      elevation: 0,
      color: Colors.grey.shade50,
      margin: const EdgeInsets.only(bottom: 20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15), side: BorderSide(color: Colors.grey.shade200)),
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.blueGrey)),
                if (note != null) Text(note, style: const TextStyle(color: Colors.red, fontSize: 12, fontWeight: FontWeight.bold)),
              ],
            ),
            const Divider(),
            ...verbs.map((v) => ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(v['q']!, style: const TextStyle(fontSize: 16)),
              trailing: Text(v['a']!, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF6C5CE7))),
              onTap: () => _speak("${v['q']} becomes ${v['a']}"),
            )),
          ],
        ),
      ),
    );
  }

  Widget _buildMatchingRow(String num, String part1, String part2) {
    String fullSentence = "$part1 $part2";
    return InkWell(
      onTap: () => _speak(fullSentence),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          children: [
            Text("$num  $part1", style: const TextStyle(fontSize: 15)),
            const Expanded(child: Center(child: Text("......."))),
            Text(part2, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500)),
          ],
        ),
      ),
    );
  }

  Widget _buildOrderTask(String num, String imgUrl, List<String> words, String correct) {
    bool isActive = _activeText == correct;
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(num, style: const TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(width: 10),
              Image.network(imgUrl, width: 40, height: 40, errorBuilder: (c,e,s) => const Icon(Icons.image)),
              const SizedBox(width: 10),
              Expanded(child: Wrap(spacing: 5, children: words.map((w) => Chip(label: Text(w, style: const TextStyle(fontSize: 12)))).toList())),
            ],
          ),
          GestureDetector(
            onTap: () => _speak(correct),
            child: Container(
              margin: const EdgeInsets.only(left: 30),
              padding: const EdgeInsets.only(bottom: 2),
              decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: Colors.blue))),
              child: Text(correct, style: TextStyle(color: isActive ? Colors.blue : Colors.black87, fontWeight: FontWeight.bold)),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Text(title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: Color(0xFF4834D4))),
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    _flutterTts.stop();
    super.dispose();
  }
}