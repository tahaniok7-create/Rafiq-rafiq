import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class Lesson5Swim extends StatefulWidget {
  const Lesson5Swim({super.key});

  @override
  State<Lesson5Swim> createState() => _Lesson5SwimState();
}

class _Lesson5SwimState extends State<Lesson5Swim> {
  final FlutterTts _flutterTts = FlutterTts();
  String _activeAction = "";

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() async {
    await _flutterTts.setLanguage("en-US");
    await _flutterTts.setSpeechRate(0.4);
  }

  Future<void> _speak(String text) async {
    setState(() => _activeAction = text);
    await _flutterTts.stop();
    await _flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Unit 3: I can swim", 
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text("3.11  3.12    Ask and answer.", 
              style: TextStyle(color: Colors.grey, fontSize: 14)),
            const SizedBox(height: 10),
            const Text("I can swim.", 
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.blueAccent)),
            const SizedBox(height: 30),

            // شبكة الأنشطة (Grid of Activities) المدمجة
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 3,
              mainAxisSpacing: 30,
              crossAxisSpacing: 10,
              childAspectRatio: 0.8,
              children: [
                _buildActionItem("1", "walk", Icons.directions_walk, Colors.orange),
                _buildActionItem("2", "hop", Icons.accessibility_new_rounded, Colors.green),
                _buildActionItem("3", "jump", Icons.airline_stops_rounded, Colors.purple),
                _buildActionItem("4", "ride a bike", Icons.directions_bike, Colors.red),
                _buildActionItem("5", "swim", Icons.pool, Colors.blue),
                _buildActionItem("6", "climb", Icons.landscape_rounded, Colors.brown),
              ],
            ),
            
            const SizedBox(height: 20),
            
            // الحركتان الكبيرتان في الأسفل
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildActionItem("7", "touch my toes", Icons.person, Colors.teal),
                _buildActionItem("8", "run fast", Icons.directions_run, Colors.deepOrange),
              ],
            ),

            const SizedBox(height: 40),
            const Divider(thickness: 1.5),
            const SizedBox(height: 20),

            // قسم السؤال التفاعلي
            _buildInteractionSection(),
          ],
        ),
      ),
    );
  }

  // أداة بناء العنصر التعليمي المدمجة (تدعم الأيقونات والرموز التعبيرية)
  Widget _buildActionItem(String number, String title, IconData icon, Color color) {
    bool isActive = _activeAction == title;

    // منطق اختيار الشكل (إما ولد يفعل الحركة كـ Emoji أو أيقونة عادية)
    Widget getIconWidget() {
      if (title == "hop") return const Text("🏃‍♂️", style: TextStyle(fontSize: 40));
      if (title == "jump") return const Text("🆙", style: TextStyle(fontSize: 40)); 
      if (title == "climb") return const Text("🧗‍♂️", style: TextStyle(fontSize: 40));
      if (title == "touch my toes") return const Text("🧘‍♂️", style: TextStyle(fontSize: 40));
      
      return Icon(icon, size: 45, color: color);
    }

    return GestureDetector(
      onTap: () => _speak(title),
      child: Column(
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: Text(number, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          ),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: isActive ? color.withOpacity(0.2) : Colors.grey[50],
              shape: BoxShape.circle,
              border: Border.all(color: isActive ? color : Colors.transparent, width: 2),
            ),
            child: getIconWidget(),
          ),
          const SizedBox(height: 8),
          Text(title, 
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16, 
              fontWeight: isActive ? FontWeight.bold : FontWeight.w500,
              color: isActive ? color : Colors.black87
            )),
        ],
      ),
    );
  }

  Widget _buildInteractionSection() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircleAvatar(
              radius: 30,
              backgroundColor: Colors.blueGrey,
              child: Icon(Icons.face, size: 40, color: Colors.white),
            ),
            const SizedBox(width: 15),
            GestureDetector(
              onTap: () => _speak("Can you touch your toes?"),
              child: const Text("Can you touch your toes?", 
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.black26),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Column(
            children: [
              _buildResponseText("Yes, I can."),
              const Divider(),
              _buildResponseText("No, I can't."),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildResponseText(String text) {
    return InkWell(
      onTap: () => _speak(text),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 40),
        child: Text(text, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),
      ),
    );
  }

  @override
  void dispose() {
    _flutterTts.stop();
    super.dispose();
  }
}