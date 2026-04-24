import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class ShopHomework7 extends StatefulWidget {
  const ShopHomework7({super.key});

  @override
  State<ShopHomework7> createState() => _ShopHomework7State();
}

class _ShopHomework7State extends State<ShopHomework7> {
  final FlutterTts _flutterTts = FlutterTts();

  // مصفوفة البيانات لتمثيل الشبكة 3x3
  final List<Map<String, String>> items = [
    {"name": "Apples", "icon": "🍎"},   // الصف الأول
    {"name": "Oranges", "icon": "🍊"},
    {"name": "Pepsi", "icon": "🥤"},
    {"name": "Bananas", "icon": "🍌"},  // الصف الثاني
    {"name": "Bread", "icon": "🍞"},
    {"name": "Tea", "icon": "🍵"},
    {"name": "Jam", "icon": "🍯"},      // الصف الثالث
    {"name": "Rice", "icon": "🍚"},
    {"name": "Milk", "icon": "🥛"},
  ];

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.4);
  }

  Future<void> _speak(String text) async {
    await _flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      appBar: AppBar(
        title: const Text("At the Shop", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // --- شبكة المنتجات 3x3 ---
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3, // 3 صناديق أفقية
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 0.9,
              ),
              itemCount: items.length,
              itemBuilder: (context, index) {
                return _buildShopItem(items[index]["name"]!, items[index]["icon"]!);
              },
            ),

            const SizedBox(height: 30),

            // --- Shopping List القائمة في الأسفل ---
            _buildShoppingList(),
          ],
        ),
      ),
    );
  }

  Widget _buildShopItem(String name, String icon) {
    return GestureDetector(
      onTap: () => _speak(name),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: Colors.blue.withOpacity(0.3), width: 2),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 5),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(icon, style: const TextStyle(fontSize: 40)),
            const SizedBox(height: 5),
            Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
          ],
        ),
      ),
    );
  }

  Widget _buildShoppingList() {
    final List<String> shoppingItems = [
      "6 apples",
      "5 bananas",
      "some bread",
      "10 eggs",
    ];

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFFEF9E7), // لون ورقي أصفر فاتح
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.orange.shade200, width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.assignment, color: Colors.orange),
              SizedBox(width: 10),
              Text("Shopping List", style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: Colors.brown)),
            ],
          ),
          const Divider(color: Colors.orange, thickness: 1),
          const SizedBox(height: 10),
          ...shoppingItems.map((item) => _buildListRow(item)).toList(),
        ],
      ),
    );
  }

  Widget _buildListRow(String item) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: GestureDetector(
        onTap: () => _speak(item),
        child: Row(
          children: [
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.brown),
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            const SizedBox(width: 15),
            Text(item, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500, color: Colors.brown)),
            const Spacer(),
            const Icon(Icons.volume_up, size: 20, color: Colors.orange),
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