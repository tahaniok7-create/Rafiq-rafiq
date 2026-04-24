import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class StreetHomework7 extends StatefulWidget {
  const StreetHomework7({super.key});

  @override
  State<StreetHomework7> createState() => _StreetHomework7State();
}

class _StreetHomework7State extends State<StreetHomework7> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final FlutterTts _flutterTts = FlutterTts();
  String? _currentlySpeakingId;

  // بيانات أيام الأسبوع (Page 66)
  final List<String> _days = ["Saturday", "Sunday", "Monday", "Tuesday", "Wednesday", "Thursday", "Friday"];
  final List<String> _ordinals = ["first", "second", "third", "fourth", "fifth", "sixth", "seventh"];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _initTts();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.4);
    _flutterTts.setCompletionHandler(() {
      setState(() => _currentlySpeakingId = null);
    });
  }

  Future<void> _speak(String id, String text) async {
    await _flutterTts.stop();
    setState(() => _currentlySpeakingId = id);
    await _flutterTts.speak(text);
  }

  @override
  void dispose() {
    _flutterTts.stop(); // توقف النطق عند الخروج من الصفحة
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Street Homework (Unit 7)"),
        backgroundColor: Colors.indigo,
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.orange,
          tabs: const [
            Tab(icon: Icon(Icons.calendar_month), text: "Days"),
            Tab(icon: Icon(Icons.location_on), text: "Actions"),
            Tab(icon: Icon(Icons.home), text: "Residents"),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildDaysTab(),     // صفحة 66
          _buildActionsTab(),  // صفحة 67
          _buildResidentsTab(),// صفحة 68
        ],
      ),
    );
  }

  // --- التبويب الأول: أيام الأسبوع (Page 66) ---
  Widget _buildDaysTab() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _days.length,
      itemBuilder: (context, index) {
        String sentence = "${_days[index]} is the ${_ordinals[index]} day of the week.";
        bool isSpeaking = _currentlySpeakingId == "day$index";
        
        return Card(
          elevation: 2,
          color: isSpeaking ? Colors.yellow.shade50 : Colors.white,
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.indigo,
              child: Text("${index + 1}", style: const TextStyle(color: Colors.white)),
            ),
            title: Text(_days[index], style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text("is the ${_ordinals[index]} day..."),
            trailing: Icon(Icons.volume_up, color: isSpeaking ? Colors.red : Colors.grey),
            onTap: () => _speak("day$index", sentence),
          ),
        );
      },
    );
  }

  // --- التبويب الثاني: تمرين مطابقة الصور (Page 67) ---
  Widget _buildActionsTab() {
    final List<Map<String, String>> exercises = [
      {"id": "a1", "text": "There are two men in front of the restaurant. They are drinking tea.", "ans": "6"},
      {"id": "a2", "text": "There is a boy in the bakery. He is buying bread.", "ans": "3"},
      {"id": "a3", "text": "There is a man in front of the bank. He is sitting on a chair.", "ans": "1"},
      {"id": "a4", "text": "There are two girls in front of the bakery. They are eating apples.", "ans": "4"},
    ];

    return ListView(
      padding: const EdgeInsets.all(16),
      children: exercises.map((item) {
        bool isSpeaking = _currentlySpeakingId == item['id'];
        return Container(
          margin: const EdgeInsets.only(bottom: 15),
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: isSpeaking ? Colors.blue.shade50 : Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: isSpeaking ? Colors.blue : Colors.grey.shade300),
          ),
          child: InkWell(
            onTap: () => _speak(item['id']!, item['text']!),
            child: Row(
              children: [
                Expanded(
                  child: Text(item['text']!, style: const TextStyle(fontSize: 16, height: 1.4)),
                ),
                const SizedBox(width: 10),
                // صندوق الحل التلقائي
                Container(
                  width: 45, height: 45,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: Colors.green,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(item['ans']!, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
                )
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  // --- التبويب الثالث: السكان وأماكن السكن (Page 68) ---
  Widget _buildResidentsTab() {
    final List<Map<String, String>> data = [
      {"name": "Hassan", "loc": "Behind the bakery", "icon": "🏠"},
      {"name": "Amna", "loc": "Flat next to supermarket (2nd floor)", "icon": "🏢"},
      {"name": "Salwa", "loc": "Flat under Amna's", "icon": "🔻"},
      {"name": "Fuad", "loc": "House next to the bookshop", "icon": "📖"},
    ];

    return Column(
      children: [
        const Padding(
          padding: EdgeInsets.all(20),
          child: Text("Where do they live?", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.indigo)),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: data.length,
            itemBuilder: (context, index) {
              var r = data[index];
              String fullSentence = "${r['name']} lives ${r['loc']}.";
              bool isSpeaking = _currentlySpeakingId == "res$index";

              return ListTile(
                leading: Text(r['icon']!, style: const TextStyle(fontSize: 30)),
                title: Text(r['name']!, style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text(r['loc']!, style: TextStyle(color: isSpeaking ? Colors.red : Colors.black54)),
                trailing: const Icon(Icons.play_circle_fill, color: Colors.orange),
                onTap: () => _speak("res$index", fullSentence),
              );
            },
          ),
        ),
        _buildPhonicsFooter(),
      ],
    );
  }

  Widget _buildPhonicsFooter() {
    return Container(
      padding: const EdgeInsets.all(20),
      color: Colors.grey.shade100,
      child: Column(
        children: [
          const Text("Practice Sound Clusters:", style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Wrap(
            spacing: 10,
            children: ["floor", "front", "street", "stairs"].map((word) => ActionChip(
              label: Text(word),
              onPressed: () => _speak(word, word),
              backgroundColor: Colors.white,
            )).toList(),
          )
        ],
      ),
    );
  }
}