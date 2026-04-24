import 'package:flutter/material.dart';

class SubjectsScreen extends StatelessWidget {
  final String unitTitle;
  final Color themeColor;

  const SubjectsScreen({super.key, required this.unitTitle, required this.themeColor});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> sections = [
      {"name": "Grammar", "icon": Icons.architecture, "color": Colors.blue},
      {"name": "Vocabulary", "icon": Icons.translate, "color": Colors.orange},
      {"name": "Reading", "icon": Icons.chrome_reader_mode, "color": Colors.green},
      {"name": "Listening", "icon": Icons.record_voice_over, "color": Colors.red},
    ];

    return Scaffold(
      appBar: AppBar(title: Text(unitTitle), backgroundColor: themeColor),
      body: GridView.builder(
        padding: const EdgeInsets.all(20),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, crossAxisSpacing: 15, mainAxisSpacing: 15,
        ),
        itemCount: sections.length,
        itemBuilder: (context, index) {
          return Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow:const [
                BoxShadow(color: Colors.black12, blurRadius: 10)],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(sections[index]['icon'], size: 50, color: sections[index]['color']),
                const SizedBox(height: 10),
                Text(sections[index]['name'], style: const TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
          );
        },
      ),
    );
  }
}