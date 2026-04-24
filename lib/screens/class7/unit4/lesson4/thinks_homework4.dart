import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThinksHomework4 extends StatefulWidget {
  const ThinksHomework4({super.key});

  @override
  State<ThinksHomework4> createState() => _ThinksHomework4State();
}

class _ThinksHomework4State extends State<ThinksHomework4> {
  final FlutterTts _flutterTts = FlutterTts();
  List<String> _scoreHistory = [];
  final Set<int> _revealedItems = {};

  final List<Map<String, String>> _items = [
    {"name": "Apples", "emoji": "🍎"},
    {"name": "Dates", "emoji": "🌴"},
    {"name": "Oranges", "emoji": "🍊"},
    {"name": "Milk", "emoji": "🥛"},
    {"name": "Coffee", "emoji": "☕"},
    {"name": "Tea", "emoji": "🍵"},
    {"name": "Eggs", "emoji": "🥚"},
    {"name": "Fish", "emoji": "🐟"},
    {"name": "Rice", "emoji": "🍚"},
    {"name": "Water", "emoji": "💧"},
    {"name": "Pepsi", "emoji": "🥤"},
    {"name": "Bananas", "emoji": "🍌"},
    {"name": "Bread", "emoji": "🍞"},
    {"name": "Cheese", "emoji": "🧀"},
    {"name": "Chicken", "emoji": "🍗"},
  ];

  @override
  void initState() {
    super.initState();
    _initTts();
    _loadHistory();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.5);
  }

  Future<void> _loadHistory() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _scoreHistory = prefs.getStringList('homework4_history') ?? [];
    });
  }

  Future<void> _saveAttempt() async {
    final prefs = await SharedPreferences.getInstance();
    final now = DateTime.now();
    String record = "Learned ${_revealedItems.length}/${_items.length} (${now.day}/${now.month} ${now.hour}:${now.minute})";
    _scoreHistory.insert(0, record);
    await prefs.setStringList('homework4_history', _scoreHistory);
    setState(() {});
  }

  void _handleTap(int index, String name) {
    setState(() {
      _revealedItems.add(index);
    });
    _flutterTts.speak(name);
    if (_revealedItems.length == _items.length) {
      _saveAttempt();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: const Text("Homework 4.15", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.indigo,
        centerTitle: true,
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.history, color: Colors.white),
            onSelected: (val) {},
            itemBuilder: (BuildContext context) {
              if (_scoreHistory.isEmpty) {
                return [
                  const PopupMenuItem<String>(
                    value: "none",
                    child: Text("No records yet 📝"),
                  ),
                ];
              }
              return _scoreHistory.map((String record) {
                return PopupMenuItem<String>(
                  value: record,
                  child: Text(record, style: const TextStyle(fontSize: 13)),
                );
              }).toList();
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 10),
              child: Text(
                "A. Look, say and write.",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.indigo),
              ),
            ),
            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 0.8,
                ),
                itemCount: _items.length,
                itemBuilder: (context, index) {
                  bool isRevealed = _revealedItems.contains(index);
                  return GestureDetector(
                    onTap: () => _handleTap(index, _items[index]['name']!),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(15),
                        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 5)],
                        border: Border.all(color: isRevealed ? Colors.indigo : Colors.transparent, width: 2),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text("${index + 1}", style: const TextStyle(color: Colors.grey, fontSize: 10)),
                          Text(_items[index]['emoji']!, style: const TextStyle(fontSize: 40)),
                          const SizedBox(height: 10),
                          Text(
                            isRevealed ? _items[index]['name']! : "_______",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: isRevealed ? Colors.indigo : Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}