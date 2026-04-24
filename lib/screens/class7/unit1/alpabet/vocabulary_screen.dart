import 'package:flutter/material.dart'; // مكتبة واجهة المستخدم الأساسية من جوجل
import 'package:flutter_tts/flutter_tts.dart'; // مكتبة تحويل النص إلى كلام مسموع

class VocabularyScreen extends StatefulWidget {
  final String category; // متغير لاستقبال نوع التصنيف (Numbers أو Alphabet)
  final Color themeColor; // متغير لاستقبال اللون الأساسي للشاشة

  // المشيد (Constructor) لاستلام البيانات عند التنقل لهذه الشاشة
  const VocabularyScreen({super.key, required this.category, required this.themeColor});

  @override
  State<VocabularyScreen> createState() => _VocabularyScreenState();
}

class _VocabularyScreenState extends State<VocabularyScreen> {
  final FlutterTts flutterTts = FlutterTts(); // إنشاء كائن محرك النطق

  // قاعدة بيانات الحروف: خريطة (Map) تربط كل حرف بقائمة من الكلمات والرموز التعبيرية
  final Map<String, List<Map<String, String>>> alphabetData = {
    "A": [{"word": "Apple", "e": "🍎"}, {"word": "Ant", "e": "🐜"}, {"word": "Airplane", "e": "✈️"}, {"word": "Alligator", "e": "🐊"}, {"word": "Axe", "e": "🪓"}],
    "B": [{"word": "Ball", "e": "⚽"}, {"word": "Bear", "e": "🐻"}, {"word": "Banana", "e": "🍌"}, {"word": "Bee", "e": "🐝"}, {"word": "Bus", "e": "🚌"}],
    "C": [{"word": "Cat", "e": "🐱"}, {"word": "Car", "e": "🚗"}, {"word": "Cake", "e": "🍰"}, {"word": "Camel", "e": "🐫"}, {"word": "Cup", "e": "☕"}],
    "D": [{"word": "Dog", "e": "🐶"}, {"word": "Duck", "e": "🦆"}, {"word": "Dolphin", "e": "🐬"}, {"word": "Door", "e": "🚪"}, {"word": "Drum", "e": "🥁"}],
    "E": [{"word": "Egg", "e": "🥚"}, {"word": "Elephant", "e": "🐘"}, {"word": "Eagle", "e": "🦅"}, {"word": "Ear", "e": "👂"}, {"word": "Earth", "e": "🌍"}],
    "F": [{"word": "Fish", "e": "🐟"}, {"word": "Frog", "e": "🐸"}, {"word": "Flower", "e": "🌸"}, {"word": "Fire", "e": "🔥"}, {"word": "Fox", "e": "🦊"}],
    "G": [{"word": "Goat", "e": "🐐"}, {"word": "Giraffe", "e": "🦒"}, {"word": "Grapes", "e": "🍇"}, {"word": "Guitar", "e": "🎸"}, {"word": "Glass", "e": "🥛"}],
    "H": [{"word": "Horse", "e": "🐎"}, {"word": "Hen", "e": "🐔"}, {"word": "Hat", "e": "🎩"}, {"word": "Hammer", "e": "🔨"}, {"word": "House", "e": "🏠"}],
    "I": [{"word": "Ice Cream", "e": "🍦"}, {"word": "Iguana", "e": "🦎"}, {"word": "Ink", "e": "✒️"}, {"word": "Iron", "e": "🔌"}, {"word": "Island", "e": "🏝️"}],
    "J": [{"word": "Jam", "e": "🍓"}, {"word": "Jellyfish", "e": "🪼"}, {"word": "Jet", "e": "🛩️"}, {"word": "Juice", "e": "🥤"}, {"word": "Jar", "e": "🫙"}],
    "K": [{"word": "Kite", "e": "🪁"}, {"word": "Kangaroo", "e": "🦘"}, {"word": "Key", "e": "🔑"}, {"word": "King", "e": "👑"}, {"word": "Kiwi", "e": "🥝"}],
    "L": [{"word": "Lion", "e": "🦁"}, {"word": "Lamp", "e": "💡"}, {"word": "Leaf", "e": "🍃"}, {"word": "Lemon", "e": "🍋"}, {"word": "Ladder", "e": "🪜"}],
    "M": [{"word": "Monkey", "e": "🐒"}, {"word": "Moon", "e": "🌙"}, {"word": "Mouse", "e": "🐭"}, {"word": "Milk", "e": "🥛"}, {"word": "Mask", "e": "🎭"}],
    "N": [{"word": "Nest", "e": "🪹"}, {"word": "Nose", "e": "👃"}, {"word": "Net", "e": "🕸️"}, {"word": "Nut", "e": "🥜"}, {"word": "Nurse", "e": "👩‍⚕️"}],
    "O": [{"word": "Owl", "e": "🦉"}, {"word": "Orange", "e": "🍊"}, {"word": "Octopus", "e": "🐙"}, {"word": "Onion", "e": "🧅"}, {"word": "Oven", "e": "🍳"}],
    "P": [{"word": "Panda", "e": "🐼"}, {"word": "Pen", "e": "🖊️"}, {"word": "Pizza", "e": "🍕"}, {"word": "Plane", "e": "✈️"}, {"word": "Pear", "e": "🍐"}],
    "Q": [{"word": "Queen", "e": "👸"}, {"word": "Question", "e": "❓"}, {"word": "Quilt", "e": "🧵"}, {"word": "Quiet", "e": "🤫"}, {"word": "Quail", "e": "🐦"}],
    "R": [{"word": "Rabbit", "e": "🐰"}, {"word": "Rocket", "e": "🚀"}, {"word": "Rainbow", "e": "🌈"}, {"word": "Ring", "e": "💍"}, {"word": "Robot", "e": "🤖"}],
    "S": [{"word": "Sun", "e": "☀️"}, {"word": "Snake", "e": "🐍"}, {"word": "Star", "e": "⭐"}, {"word": "Ship", "e": "🚢"}, {"word": "Strawberry", "e": "🍓"}],
    "T": [{"word": "Tiger", "e": "🐯"}, {"word": "Train", "e": "🚂"}, {"word": "Tree", "tree": "🌳"}, {"word": "Turtle", "e": "🐢"}, {"word": "Telephone", "e": "📞"}],
    "U": [{"word": "Umbrella", "e": "☂️"}, {"word": "Unicorn", "e": "🦄"}, {"word": "Uniform", "e": "👔"}, {"word": "Up", "e": "⬆️"}, {"word": "Uncle", "e": "👨"}],
    "V": [{"word": "Van", "e": "🚐"}, {"word": "Violin", "e": "🎻"}, {"word": "Vase", "e": "🏺"}, {"word": "Vegetables", "e": "🥦"}, {"word": "Vulture", "e": "🦅"}],
    "W": [{"word": "Whale", "e": "🐋"}, {"word": "Watch", "e": "⌚"}, {"word": "Water", "e": "💧"}, {"word": "Wolf", "e": "🐺"}, {"word": "Window", "e": "🪟"}],
    "X": [{"word": "Xylophone", "e": "🎹"}, {"word": "X-ray", "e": "🩻"}, {"word": "Box", "e": "📦"}, {"word": "Fox", "e": "🦊"}, {"word": "Six", "e": "6️⃣"}],
    "Y": [{"word": "Yo-yo", "e": "🪀"}, {"word": "Yak", "e": "🐂"}, {"word": "Yellow", "e": "💛"}, {"word": "Yacht", "e": "⛵"}, {"word": "Yogurt", "e": "🍦"}],
    "Z": [{"word": "Zebra", "e": "🦓"}, {"word": "Zoo", "e": "🎋"}, {"word": "Zero", "e": "0️⃣"}, {"word": "Zipper", "e": "🤐"}, {"word": "Zigzag", "e": "📈"}],
  };

  // دالة النطق: تأخذ النص وتستخدم المحرك لنطقه بالإنجليزية
  Future<void> _speak(String text) async {
    await flutterTts.setLanguage("en-US"); // ضبط اللغة للإنجليزية الأمريكية
    await flutterTts.speak(text); // تنفيذ عملية النطق
  }

  @override
  Widget build(BuildContext context) {
    // فحص إذا كان التصنيف هو "الأرقام" لتحديد شكل الواجهة
    bool isNumbers = widget.category == "Numbers";
    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FC), // لون خلفية هادئ للعين
      appBar: AppBar(
        // عنوان الشاشة يتغير ديناميكياً بناءً على النوع
        title: Text(isNumbers ? "Numbers 1 - 100" : "Vocabulary (A-Z)"),
        backgroundColor: widget.themeColor, // استخدام اللون الممرر للشاشة
        elevation: 0, // إلغاء ظل شريط التطبيق
      ),
      // إذا كان "أرقام" ابنِ شبكة، وإذا كان "حروف" ابنِ قائمة
      body: isNumbers ? _buildNumbersGrid() : _buildAlphabetListView(),
    );
  }

  // دالة بناء شبكة الأرقام الإبداعية
  Widget _buildNumbersGrid() {
    return GridView.builder(
      padding: const EdgeInsets.all(15), // حواف حول الشبكة
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4, // عرض 4 أرقام في كل سطر
        mainAxisSpacing: 12, // مسافة عمودية بين المربعات
        crossAxisSpacing: 12, // مسافة أفقية بين المربعات
      ),
      itemCount: 100, // عدد العناصر (من 1 إلى 100)
      itemBuilder: (context, index) {
        int num = index + 1; // رقم العنصر الحالي
        return InkWell(
          onTap: () => _speak(num.toString()), // نطق الرقم عند الضغط عليه
          child: Container(
            decoration: BoxDecoration(
              // تدرج لوني بسيط داخل كل مربع رقم
              gradient: LinearGradient(
                  // ignore: deprecated_member_use
                  colors: [widget.themeColor.withOpacity(0.1), Colors.white],
                  begin: Alignment.topLeft),
              borderRadius: BorderRadius.circular(15), // زوايا دائرية للمربع
              // ignore: deprecated_member_use
              border: Border.all(color: widget.themeColor.withOpacity(0.3)), // إطار خفيف
            ),
            alignment: Alignment.center, // توسيط الرقم داخل المربع
            child: Text("$num", 
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: widget.themeColor)),
          ),
        );
      },
    );
  }

  // دالة بناء قائمة الحروف مع الكلمات
  Widget _buildAlphabetListView() {
    return ListView.builder(
      padding: const EdgeInsets.all(15),
      itemCount: alphabetData.length, // عدد الحروف (26)
      itemBuilder: (context, index) {
        String letter = alphabetData.keys.elementAt(index); // استخراج الحرف (A, B, C...)
        List<Map<String, String>> words = alphabetData[letter]!; // استخراج قائمة الكلمات التابعة للحرف
        return Container(
          margin: const EdgeInsets.only(bottom: 15), // مسافة بين كل حرف والآخر
          decoration: BoxDecoration(
              color: Colors.white, 
              borderRadius: BorderRadius.circular(20), 
              boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 5)]), // ظل خفيف للحاوية
          child: ExpansionTile( // ويدجت تفتح وتغلق لعرض التفاصيل
            leading: CircleAvatar(
                backgroundColor: widget.themeColor, 
                child: Text(letter, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
            title: Text("Words starting with $letter", style: const TextStyle(fontWeight: FontWeight.bold)),
            // تحويل قائمة الكلمات إلى قائمة من الـ ListTiles داخل الجزء المفتوح
            children: words.map((w) => ListTile(
              leading: Text(w['e']!, style: const TextStyle(fontSize: 28)), // عرض الرمز التعبيري
              title: Text(w['word']!, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500)), // عرض الكلمة
              trailing: const Icon(Icons.volume_up, color: Colors.blue), // أيقونة سماعة
              onTap: () => _speak(w['word']!), // نطق الكلمة عند الضغط عليها
            )).toList(),
          ),
        );
      },
    );
  }
}