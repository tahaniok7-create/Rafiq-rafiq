import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class Homework5Swim extends StatefulWidget {
  const Homework5Swim({super.key});

  @override
  State<Homework5Swim> createState() => _Homework5SwimState();
}

class _Homework5SwimState extends State<Homework5Swim> {
  final FlutterTts _flutterTts = FlutterTts();
  final Map<String, String> _answers = {};

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() async {
    await _flutterTts.setLanguage("en-US");
    await _flutterTts.setSpeechRate(0.4);
  }

  void _speak(String text) async {
    await _flutterTts.stop();
    await _flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: const Color(0xFFF0F9FF),
        appBar: AppBar(
          title: const Text("Unit 3: I Can Swim! 🏊‍♂️", style: TextStyle(fontWeight: FontWeight.bold)),
          backgroundColor: Colors.blue.shade700,
          foregroundColor: Colors.white,
          bottom: const TabBar(
            indicatorColor: Colors.yellowAccent,
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            tabs: [
              Tab(icon: Icon(Icons.check_circle_outline), text: "Can you? (p.18)"),
              Tab(icon: Icon(Icons.directions_run), text: "Abilities (p.19-20)"),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildPage18(),
            _buildPage19_20(),
          ],
        ),
      ),
    );
  }

  // --- الصفحة الأولى: Can you? (تم تحديث الجدول ليصبح تفاعلياً) ---
  Widget _buildPage18() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionHeader("3.12 A. Read and Answer", Colors.blue.shade800),
          const SizedBox(height: 10),
          const Text("Yes = ✅   No = ❌", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 15),
          _buildCanYouTable(), // الجدول التفاعلي الجديد
          const SizedBox(height: 30),
          _sectionHeader("C. Write", Colors.blue.shade800),
          _buildInteractiveWriting("p18_can", "I can swim and run fast."),
          const SizedBox(height: 10),
          _buildInteractiveWriting("p18_cant", "I can't ride a bicycle."),
        ],
      ),
    );
  }

  Widget _buildCanYouTable() {
    List<Map<String, dynamic>> activities = [
      {"icon": "🦘", "text": "Can you hop?"},
      {"icon": "⚡", "text": "run fast?"},
      {"icon": "🏊", "text": "swim?"},
      {"icon": "🚲", "text": "ride a bicycle?"},
      {"icon": "🧘", "text": "touch your toes?"},
    ];

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.blue.shade100),
      ),
      child: Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(child: Text("Activity", style: TextStyle(fontWeight: FontWeight.bold))),
                Text("You", style: TextStyle(fontWeight: FontWeight.bold)),
                SizedBox(width: 45),
                Text("Friend", style: TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          const Divider(height: 0),
          ...activities.map((act) {
            String youKey = "you_${act['text']}";
            String friendKey = "friend_${act['text']}";

            return ListTile(
              leading: Text(act['icon'], style: const TextStyle(fontSize: 20)),
              title: Text(act['text'], style: const TextStyle(fontSize: 14)),
              trailing: Wrap(
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  _buildStatusDropdown(youKey, (val) {
                    _speak("${act['text']}? ${val == '✅' ? 'Yes, I can' : 'No, I can not'}");
                  }),
                  const SizedBox(width: 20),
                  _buildStatusDropdown(friendKey, (val) {
                    _speak("My friend ${val == '✅' ? 'can' : 'can not'} ${act['text']}");
                  }),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildStatusDropdown(String key, Function(String?) onChanged) {
    return DropdownButtonHideUnderline(
      child: DropdownButton<String>(
        value: _answers[key],
        hint: const Icon(Icons.check_box_outline_blank, size: 22, color: Colors.grey),
        items: ['✅', '❌'].map((String value) {
          return DropdownMenuItem<String>(
            value: value,
            child: Text(value, style: const TextStyle(fontSize: 18)),
          );
        }).toList(),
        onChanged: (newValue) {
          setState(() {
            _answers[key] = newValue!;
          });
          onChanged(newValue);
        },
        iconSize: 0,
      ),
    );
  }

  // --- الصفحة الثانية: Abilities ---
  Widget _buildPage19_20() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionHeader("3.13 B. Read and Write", Colors.teal),
          const SizedBox(height: 10),
          const Center(
            child: Chip(
              label: Text("can't = can not", style: TextStyle(fontWeight: FontWeight.bold)),
              backgroundColor: Colors.tealAccent,
            ),
          ),
          const SizedBox(height: 15),
          _buildAbilityItem("1", "👴", "He", "can not", "touch his toes.", "p19_1"),
          _buildAbilityItem("2", "🚴‍♀️", "She", "can", "ride a bicycle.", "p19_2"),
          _buildAbilityItem("3", "👶", "They", "can not", "walk.", "p19_3"),
          const Divider(height: 40),
          _sectionHeader("3.15 A. Read and Write the Letters", Colors.orange.shade800),
          const SizedBox(height: 15),
          _buildMissingLettersCard("1", "🐟", "A f_sh can sw_m.", "A fish can swim.", "p20_1"),
          _buildMissingLettersCard("2", "🚴", "He can r_de a b_ke.", "He can ride a bike.", "p20_2"),
        ],
      ),
    );
  }

  // --- المكونات المساعدة ---
  Widget _sectionHeader(String title, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(5)),
      child: Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
    );
  }

  Widget _buildAbilityItem(String num, String emoji, String subject, String answer, String suffix, String id) {
    bool isDone = _answers.containsKey(id);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: InkWell(
        onTap: () {
          setState(() => _answers[id] = "done");
          _speak("$subject $answer $suffix");
        },
        child: Row(
          children: [
            Text("$num.", style: const TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(width: 10),
            Text(emoji, style: const TextStyle(fontSize: 30)),
            const SizedBox(width: 15),
            Expanded(
              child: Wrap(
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text("$subject ", style: const TextStyle(fontSize: 16)),
                  Text(isDone ? answer : "________", style: TextStyle(color: isDone ? Colors.red : Colors.grey, fontWeight: FontWeight.bold, fontSize: 16)),
                  Text(" $suffix", style: const TextStyle(fontSize: 16)),
                ],
              ),
            ),
            if (isDone) const Icon(Icons.volume_up, color: Colors.teal, size: 18),
          ],
        ),
      ),
    );
  }

  Widget _buildMissingLettersCard(String num, String emoji, String hint, String full, String id) {
    bool isDone = _answers.containsKey(id);
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: CircleAvatar(backgroundColor: Colors.orange.shade50, child: Text(emoji)),
        title: Text(isDone ? full : hint, style: TextStyle(fontWeight: isDone ? FontWeight.bold : FontWeight.normal, color: isDone ? Colors.orange.shade900 : Colors.black)),
        trailing: Icon(isDone ? Icons.volume_up : Icons.edit, color: isDone ? Colors.orange : Colors.grey),
        onTap: () {
          setState(() => _answers[id] = "done");
          _speak(full);
        },
      ),
    );
  }

  Widget _buildInteractiveWriting(String id, String sentence) {
    bool isRevealed = _answers.containsKey(id);
    return InkWell(
      onTap: () {
        setState(() => _answers[id] = "done");
        _speak(sentence);
      },
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: isRevealed ? Colors.blue.shade50 : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: isRevealed ? Colors.blue : Colors.grey.shade300),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(id.contains("cant") ? "I can't..." : "I can...", style: const TextStyle(color: Colors.grey, fontSize: 12)),
            const SizedBox(height: 5),
            Text(
              isRevealed ? sentence : "Tap to write the answer...",
              style: TextStyle(color: isRevealed ? Colors.blue.shade800 : Colors.grey.shade400, fontWeight: isRevealed ? FontWeight.bold : FontWeight.normal),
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