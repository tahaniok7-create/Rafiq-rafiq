import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class WereYouHomework3 extends StatefulWidget {
  const WereYouHomework3({super.key});

  @override
  State<WereYouHomework3> createState() => _WereYouHomework3State();
}

class _WereYouHomework3State extends State<WereYouHomework3> {
  final FlutterTts flutterTts = FlutterTts();

  // مصفوفة البيانات (الأفعال وتصريفاتها الذكية)
  final List<Map<String, String>> activities = [
    {'q': 'phone a friend', 'v_pos': 'phoned a friend', 'v_neg': 'did not phone a friend'},
    {'q': 'go shopping', 'v_pos': 'went shopping', 'v_neg': 'did not go shopping'},
    {'q': 'help your mother or father', 'v_pos': 'helped his/her parents', 'v_neg': 'did not help his/her parents'},
    {'q': 'play football', 'v_pos': 'played football', 'v_neg': 'did not play football'},
    {'q': 'do your homework', 'v_pos': 'did his/her homework', 'v_neg': 'did not do his/her homework'},
    {'q': 'read a book', 'v_pos': 'read a book', 'v_neg': 'did not read a book'},
    {'q': 'drive to the beach', 'v_pos': 'drove to the beach', 'v_neg': 'did not drive to the beach'},
    {'q': 'go to a restaurant', 'v_pos': 'went to a restaurant', 'v_neg': 'did not go to a restaurant'},
    {'q': 'pray at the mosque', 'v_pos': 'prayed at the mosque', 'v_neg': 'did not pray at the mosque'},
  ];

  // مصفوفات تخزين الإجابات
  List<String> studentAnswers = List.generate(9, (_) => ''); // عمود You
  List<String> friendAnswers = List.generate(9, (_) => '');  // عمود Your Friend

  // نصوص المخرجات الذكية
  String generatedOutputPos = "Yesterday I ...";
  String generatedOutputNeg = "Yesterday I did not ...";
  String outputFriend = "My friend ...";

  @override
  void initState() {
    super.initState();
    initTts();
  }

  void initTts() async {
    await flutterTts.setLanguage("en-US");
    await flutterTts.setSpeechRate(0.5);
  }

  Future _speak(String text) async {
    await flutterTts.stop();
    await flutterTts.speak(text);
  }

  // تحديث النصوص الذكية بناءً على الاختيارات
  void updateGeneratedText() {
    setState(() {
      // 1. معالجة جمل "I" (المثبتة والمنفية)
      List<String> posParts = [];
      List<String> negParts = [];
      for (int i = 0; i < activities.length; i++) {
        if (studentAnswers[i] == 'Yes') posParts.add(activities[i]['v_pos']!.replaceAll("his/her", "my"));
        if (studentAnswers[i] == 'No') negParts.add(activities[i]['v_neg']!.replaceAll("his/her", "my"));
      }
      generatedOutputPos = posParts.isEmpty ? "Yesterday I ..." : "Yesterday I ${posParts.join(', ')}.";
      generatedOutputNeg = negParts.isEmpty ? "Yesterday I did not ..." : "Yesterday I ${negParts.join(', ')}.";

      // 2. معالجة جملة "My friend"
      List<String> friendParts = [];
      for (int i = 0; i < activities.length; i++) {
        if (friendAnswers[i] == 'Yes') friendParts.add(activities[i]['v_pos']!);
        if (friendAnswers[i] == 'No') friendParts.add(activities[i]['v_neg']!);
      }
      outputFriend = friendParts.isEmpty ? "My friend ..." : "My friend ${friendParts.join(' and ')}.";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Unit 8 - Homework 3", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.blueAccent,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Center(child: Text("Unit 8", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.blue))),
              const SizedBox(height: 10),
              const Text("8.2 Ask and answer.", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 15),

              // جدول الأسئلة التفاعلي
              const Row(
                children: [
                  Expanded(flex: 3, child: Text("Activity", style: TextStyle(fontWeight: FontWeight.bold))),
                  Expanded(child: Center(child: Text("You", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue)))),
                  Expanded(child: Center(child: Text("Friend", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.orange)))),
                ],
              ),
              const Divider(thickness: 2),

              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: activities.length,
                separatorBuilder: (context, index) => const Divider(),
                itemBuilder: (context, index) {
                  return Row(
                    children: [
                      Expanded(
                        flex: 3,
                        child: InkWell(
                          onTap: () => _speak("Did you ${activities[index]['q']}?"),
                          child: Text(activities[index]['q']!, style: const TextStyle(fontSize: 15)),
                        ),
                      ),
                      // قائمة الطالب (You)
                      _buildDropdown(studentAnswers, index, Colors.blue, (val) {
                        studentAnswers[index] = val!;
                        updateGeneratedText();
                      }),
                      // قائمة الصديق (Friend)
                      _buildDropdown(friendAnswers, index, Colors.orange, (val) {
                        friendAnswers[index] = val!;
                        updateGeneratedText();
                      }),
                    ],
                  );
                },
              ),

              const SizedBox(height: 30),
              const Text("B Write.", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 5),
              const Text("Click on the boxes to listen to the sentences.", style: TextStyle(fontSize: 12, color: Colors.grey)),
              const SizedBox(height: 15),

              // صناديق النتائج القابلة للنطق
              _buildResultBox("Yesterday I (Confirmed)", generatedOutputPos, Colors.blue.shade50, Colors.blue.shade900),
              _buildResultBox("Yesterday I did not", generatedOutputNeg, Colors.red.shade50, Colors.red.shade900),
              _buildResultBox("About my friend", outputFriend, Colors.orange.shade50, Colors.orange.shade900),
            ],
          ),
        ),
      ),
    );
  }

  // ويجت القائمة المنسدلة
  Widget _buildDropdown(List<String> list, int index, Color color, Function(String?) onChange) {
    return Expanded(
      child: Center(
        child: Container(
          height: 35,
          padding: const EdgeInsets.symmetric(horizontal: 4),
          decoration: BoxDecoration(
            border: Border.all(color: color.withOpacity(0.5)),
            borderRadius: BorderRadius.circular(8),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: list[index] == '' ? null : list[index],
              hint: const Text("??", style: TextStyle(fontSize: 12)),
              icon: Icon(Icons.arrow_drop_down, color: color, size: 20),
              items: ['Yes', 'No'].map((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value == 'Yes' ? '✔' : '✘', style: TextStyle(color: color, fontWeight: FontWeight.bold)),
                );
              }).toList(),
              onChanged: onChange,
            ),
          ),
        ),
      ),
    );
  }

  // ويجت صندوق النتائج الذكي مع النطق
  Widget _buildResultBox(String title, String content, Color bgColor, Color textColor) {
    bool isReady = !content.contains("...");
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Colors.black54)),
        InkWell(
          onTap: isReady ? () => _speak(content) : null,
          child: Container(
            margin: const EdgeInsets.only(top: 5, bottom: 15),
            padding: const EdgeInsets.all(12),
            width: double.infinity,
            decoration: BoxDecoration(
              color: bgColor, 
              borderRadius: BorderRadius.circular(10), 
              border: Border.all(color: textColor.withOpacity(0.2)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    content, 
                    style: TextStyle(fontSize: 15, color: textColor, fontStyle: FontStyle.italic),
                  ),
                ),
                if (isReady)
                  Icon(Icons.volume_up_rounded, color: textColor.withOpacity(0.6), size: 20),
              ],
            ),
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    flutterTts.stop();
    super.dispose();
  }
}