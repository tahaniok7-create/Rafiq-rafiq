import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class RestaurantVocabulary4 extends StatefulWidget {
  const RestaurantVocabulary4({super.key});

  @override
  State<RestaurantVocabulary4> createState() => _RestaurantVocabulary4State();
}

class _RestaurantVocabulary4State extends State<RestaurantVocabulary4> {
  final FlutterTts _flutterTts = FlutterTts();
  String? _currentlySpeakingText;
  int? _currentWordIndex;
  List<String> _currentWords = [];

  // قائمة المنيوهات المدمجة (العربية والعالمية) - 30 صنف لكل مطعم
  final List<Map<String, dynamic>> _luxuryMenus = [
    // --- اليمن ---
    {
      "country": "Yemen 🇾🇪",
      "restaurant": "Bab Al-Yemen",
      "color": Colors.red.shade900,
      "foods": [
        {"en": "Lamb Mandi", "ar": "مندي لحم 🍖"},
        {"en": "Chicken Madhbi", "ar": "مظبي دجاج 🍗"},
        {"en": "Fresh Saltah", "ar": "سلتة ساخنة 🥘"},
        {"en": "Meat Fahsa", "ar": "فحسة لحم 🍲"},
        {"en": "Assid with Broth", "ar": "عصيد بالمرق 🥣"},
        {"en": "Special Zurbian", "ar": "زربيان خاص 🍛"},
        {"en": "Shfout with Yogurt", "ar": "شفوت باللبن 🥗"},
        {"en": "Warm Mlouwah Bread", "ar": "خبز ملوح دافئ 🫓"},
        {"en": "Liver with Onions", "ar": "كبدة بالبصل 🍳"},
        {"en": "Red Beans", "ar": "فاصوليا حمراء 🍲"},
      ],
      "drinks": [
        {"en": "Qishr Coffee", "ar": "قهوة قشر ☕"},
        {"en": "Black Tea", "ar": "شاي أحمر ☕"},
        {"en": "Adani Tea with Milk", "ar": "شاي عدني بالحليب ☕"},
        {"en": "Vimto with Ice", "ar": "فيمتو بالثلج 🍷"},
        {"en": "Raisin Juice", "ar": "عصير زبيب 🥤"},
        {"en": "Fresh Mango Juice", "ar": "عصير مانجو طازج 🥭"},
        {"en": "Guava Juice", "ar": "عصير جوافة 🥤"},
        {"en": "Cold Water", "ar": "ماء بارد 💧"},
        {"en": "Lemon and Mint", "ar": "ليمون ونعناع 🍹"},
        {"en": "Barley Drink", "ar": "شراب الشعير 🍺"},
      ],
      "desserts": [
        {"en": "Honeycomb Pastry", "ar": "خلية نحل بالعسل 🍯"},
        {"en": "Sabaian Cake", "ar": "بنت الصحن 🫓"},
        {"en": "Masoub with Cream", "ar": "معصوب بالقشطة 🍌"},
        {"en": "Areika with Dates", "ar": "عريكة بالتمر 🫓"},
        {"en": "Sweet Rawani", "ar": "رواني حلوة 🍰"},
        {"en": "Baklava with Nuts", "ar": "بقلاوة بالمكسرات 🍪"},
        {"en": "Sweet Zalabia", "ar": "زلابية حلوة 🍩"},
        {"en": "Dates with Tahini", "ar": "تمر بالطحينة 🌴"},
        {"en": "Rice Pudding", "ar": "أرز باللبن 🍚"},
        {"en": "Custard Cream", "ar": "كاسترد بالكريمة 🍮"},
      ]
    },
    // --- إيطاليا ---
    {
      "country": "Italy 🇮🇹",
      "restaurant": "La Dolce Vita",
      "color": Colors.green.shade800,
      "foods": [
        {"en": "Margherita Pizza", "ar": "بيتزا مارغريتا 🍕"},
        {"en": "Beef Lasagna", "ar": "لازانيا لحم 🍝"},
        {"en": "Spaghetti Carbonara", "ar": "سباغيتي كاربونارا 🍝"},
        {"en": "Mushroom Risotto", "ar": "ريزوتو الفطر 🍄"},
        {"en": "Chicken Alfredo", "ar": "دجاج ألفريدو 🍗"},
        {"en": "Garlic Bruschetta", "ar": "بروسكيتا بالثوم 🥖"},
        {"en": "Ravioli Spinach", "ar": "رافيولي بالسبانخ 🥟"},
        {"en": "Minestrone Soup", "ar": "شوربة مينستروني 🍲"},
        {"en": "Pesto Penne", "ar": "بيني بصلصة البيستو 🌿"},
        {"en": "Calzone Pizza", "ar": "بيتزا كالزوني مطوية 🍕"},
      ],
      "drinks": [
        {"en": "Iced Espresso", "ar": "إسبريسو مثلج ☕"},
        {"en": "Lemon Soda", "ar": "صودا الليمون 🍋"},
        {"en": "Mineral Water", "ar": "مياه معدنية 💧"},
        {"en": "Grape Juice", "ar": "عصير عنب 🍇"},
        {"en": "Cappuccino", "ar": "كابوتشينو ☕"},
        {"en": "Hot Macchiato", "ar": "ماكياتو حار ☕"},
        {"en": "Peach Ice Tea", "ar": "شاي مثلج بالخوخ 🍑"},
        {"en": "Orange Fizz", "ar": "فوار البرتقال 🍊"},
        {"en": "Fresh Lemonade", "ar": "ليموناضة طازجة 🍹"},
        {"en": "Apple Cider", "ar": "سيدر التفاح 🍎"},
      ],
      "desserts": [
        {"en": "Classic Tiramisu", "ar": "تيراميسو كلاسيكي 🍰"},
        {"en": "Panna Cotta", "ar": "بانا كوتا 🍮"},
        {"en": "Vanilla Gelato", "ar": "جيلاتو فانيليا 🍦"},
        {"en": "Chocolate Cannoli", "ar": "كانولي بالشوكولاتة 🍫"},
        {"en": "Berry Tart", "ar": "تارت التوت 🥧"},
        {"en": "Lemon Sorbet", "ar": "سوربيه الليمون 🍧"},
        {"en": "Ricotta Cake", "ar": "كيكة الريكوتا 🥮"},
        {"en": "Affogato Coffee", "ar": "أفوغاتو قهوة 🍨"},
        {"en": "Sweet Biscotti", "ar": "بسكويت إيطالي 🍪"},
        {"en": "Honey Zeppole", "ar": "زلابية بالعسل 🍩"},
      ]
    },
    // --- السعودية ---
    {
      "country": "Saudi Arabia 🇸🇦",
      "restaurant": "Al-Najd Village",
      "color": Colors.green.shade900,
      "foods": [
        {"en": "Lamb Kabsa", "ar": "كبسة لحم 🍛"},
        {"en": "Meat Jareesh", "ar": "جريش باللحم 🥣"},
        {"en": "Saleeg with Chicken", "ar": "سليق بالدجاج 🍚"},
        {"en": "Vegetable Margoug", "ar": "مرقوق بالخضار 🥘"},
        {"en": "Meat Mutabbaq", "ar": "مطبق لحم 🫓"},
        {"en": "Mixed Grill", "ar": "مشويات مشكلة 🍢"},
        {"en": "Saudi Bukhari Rice", "ar": "أرز بخاري سعودي 🍛"},
        {"en": "Chicken Madfoun", "ar": "مدفون دجاج 🍗"},
        {"en": "Stuffed Vine Leaves", "ar": "ورق عنب محشي 🍀"},
        {"en": "Lentil Soup", "ar": "شوربة عدس 🥣"},
      ],
      "drinks": [
        {"en": "Saudi Coffee", "ar": "قهوة سعودية ☕"},
        {"en": "Laban Drink", "ar": "لبن بارد 🥛"},
        {"en": "Mint Tea", "ar": "شاي بالنعناع 🍃"},
        {"en": "Ginger Coffee", "ar": "قهوة بالزنجبيل ☕"},
        {"en": "Pomegranate Juice", "ar": "عصير رمان 🍷"},
        {"en": "Saudi Champagne", "ar": "شامبانيا سعودية 🍹"},
        {"en": "Dates Shake", "ar": "مخفوق التمر 🥤"},
        {"en": "Hibiscus Tea", "ar": "كركديه بارد 🌺"},
        {"en": "Tamarind Drink", "ar": "تمر هندي 🥤"},
        {"en": "Apple Juice", "ar": "عصير تفاح 🍎"},
      ],
      "desserts": [
        {"en": "Kunafa with Cream", "ar": "كنافة بالقشطة 🍰"},
        {"en": "Dates Maamoul", "ar": "معمول بالتمر 🍪"},
        {"en": "Luqaimat with Syrup", "ar": "لقيمات بالشيرة 🍩"},
        {"en": "Hanini Sweet", "ar": "حنيني 🍯"},
        {"en": "Klaja Cookies", "ar": "كليجا 🥮"},
        {"en": "Umm Ali Pudding", "ar": "أم علي 🍮"},
        {"en": "Basbousa Cake", "ar": "بسبوسة 🍰"},
        {"en": "Ghorayeba Cookies", "ar": "غريبة 🍪"},
        {"en": "Cream Mahalabia", "ar": "مهلبية بالكريمة 🍮"},
        {"en": "Stuffed Dates", "ar": "تمر محشي 🌴"},
      ]
    },
    // --- أمريكا ---
    {
      "country": "USA 🇺🇸",
      "restaurant": "Grand Canyon Grill",
      "color": Colors.blue.shade900,
      "foods": [
        {"en": "Cheeseburger", "ar": "تشيز برجر 🍔"},
        {"en": "Buffalo Wings", "ar": "أجنحة بوفالو 🍗"},
        {"en": "Steak and Fries", "ar": "ستيك وبطاطس 🥩"},
        {"en": "Hot Dog", "ar": "هوت دوغ 🌭"},
        {"en": "Club Sandwich", "ar": "كلوب ساندوتش 🥪"},
        {"en": "BBQ Ribs", "ar": "أضلاع مشوية 🍖"},
        {"en": "Fried Chicken", "ar": "دجاج مقلي 🍗"},
        {"en": "Ceasar Salad", "ar": "سلطة سيزر 🥗"},
        {"en": "Grilled Cheese", "ar": "جبن مشوي 🥪"},
        {"en": "Onion Rings", "ar": "حلقات بصل 🧅"},
      ],
      "drinks": [
        {"en": "Cola with Ice", "ar": "كولا بالثلج 🥤"},
        {"en": "Milkshake Vanilla", "ar": "ميلك شيك فانيليا 🥤"},
        {"en": "Root Beer", "ar": "جذر البيرة 🍺"},
        {"en": "Iced Coffee", "ar": "قهوة مثلجة 🧊"},
        {"en": "Cherry Soda", "ar": "صودا الكرز 🍒"},
        {"en": "Fruit Punch", "ar": "كوكتيل فواكه 🍹"},
        {"en": "Smoothie Mango", "ar": "سموذي مانجو 🥭"},
        {"en": "Ginger Ale", "ar": "شراب الزنجبيل 🥤"},
        {"en": "Hot Cocoa", "ar": "كاكاو حار ☕"},
        {"en": "Energy Drink", "ar": "مشروب طاقة ⚡"},
      ],
      "desserts": [
        {"en": "Apple Pie", "ar": "فطيرة تفاح 🥧"},
        {"en": "Chocolate Brownie", "ar": "براوني شوكولاتة 🍫"},
        {"en": "Cheesecake", "ar": "تشيز كيك 🍰"},
        {"en": "Glazed Donut", "ar": "دونات محلاة 🍩"},
        {"en": "Pancake Syrup", "ar": "بان كيك بالعسل 🥞"},
        {"en": "Waffle Cream", "ar": "وافل بالكريمة 🧇"},
        {"en": "Banana Split", "ar": "بانانا سبريت 🍌"},
        {"en": "Red Velvet Cake", "ar": "كيكة ريد فيلفيت 🍰"},
        {"en": "Peanut Cookie", "ar": "كوكيز بالفول السوداني 🍪"},
        {"en": "Blueberry Muffin", "ar": "مافن التوت 🧁"},
      ]
    },
    // --- مصر ---
    {
      "country": "Egypt 🇪🇬",
      "restaurant": "Nile Palace",
      "color": Colors.blueGrey.shade800,
      "foods": [
        {"en": "Egyptian Koshary", "ar": "كشري مصري 🍲"},
        {"en": "Molokhia with Rabbit", "ar": "ملوخية بالأرانب 🌿"},
        {"en": "Stuffed Pigeon", "ar": "حمام محشي 🕊️"},
        {"en": "Beef Hawawshi", "ar": "حواوشي لحم 🫓"},
        {"en": "Fatta with Meat", "ar": "فتة باللحم 🍛"},
        {"en": "Macaroni Béchamel", "ar": "مكرونة بالبشاميل 🍝"},
        {"en": "Egyptian Falafel", "ar": "طعمية مصرية 🧆"},
        {"en": "Fava Beans", "ar": "فول مدمس 🍲"},
        {"en": "Mixed Mahshi", "ar": "محشي مشكل 🍆"},
        {"en": "Okra Stew", "ar": "بامية باللحم 🥘"},
      ],
      "drinks": [
        {"en": "Sugarcane Juice", "ar": "عصير قصب 🥤"},
        {"en": "Licorice Drink", "ar": "عرقسوس 🥤"},
        {"en": "Cold Hibiscus", "ar": "كركديه مثلج 🌺"},
        {"en": "Sobia Drink", "ar": "سوبيا 🥛"},
        {"en": "Turkish Coffee", "ar": "قهوة تركي ☕"},
        {"en": "Sahlab with Nuts", "ar": "سحلب بالمكسرات 🥛"},
        {"en": "Hot Anise", "ar": "يانسون حار ☕"},
        {"en": "Strawberry Juice", "ar": "عصير فراولة 🍓"},
        {"en": "Apricot Drink", "ar": "قمر الدين 🍑"},
        {"en": "Lemon with Mint", "ar": "ليمون بالنعناع 🍹"},
      ],
      "desserts": [
        {"en": "Rice Pudding", "ar": "أرز باللبن 🍚"},
        {"en": "Sweet Meshabek", "ar": "مشبك 🥨"},
        {"en": "Zalabia Rings", "ar": "زلابية 🍩"},
        {"en": "Konafa Cheese", "ar": "كنافة نابلسية 🍰"},
        {"en": "Qatayef with Nuts", "ar": "قطايف بالمكسرات 🥟"},
        {"en": "Sweet Goulash", "ar": "جلاش حلو 🥮"},
        {"en": "Harissa Cake", "ar": "هريسة 🍰"},
        {"en": "Couscous with Sugar", "ar": "كسكسي بالسكر 🍚"},
        {"en": "Petit Four", "ar": "بيتيفور 🍪"},
        {"en": "Kahk Cookies", "ar": "كحك العيد 🍪"},
      ]
    },
  ];

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.45);
    _flutterTts.setProgressHandler((String text, int start, int end, String word) {
      if (mounted) {
        setState(() {
          _currentWordIndex = _currentWords.indexWhere((element) => 
            element.replaceAll(RegExp(r'[?.,]'), '') == word.replaceAll(RegExp(r'[?.,]'), ''));
        });
      }
    });
    _flutterTts.setCompletionHandler(() {
      if (mounted) {
        setState(() {
          _currentWordIndex = null;
          _currentlySpeakingText = null;
        });
      }
    });
  }

  Future<void> _speak(String text) async {
    await _flutterTts.stop();
    setState(() {
      _currentlySpeakingText = text;
      _currentWords = text.split(" ");
      _currentWordIndex = null;
    });
    await _flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7F9),
      appBar: AppBar(
        title: const Text("Premium World Menus", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF121212),
        centerTitle: true,
        elevation: 0,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 10),
        itemCount: _luxuryMenus.length,
        itemBuilder: (context, index) {
          return _buildLuxuryMenuCard(_luxuryMenus[index]);
        },
      ),
    );
  }

  Widget _buildLuxuryMenuCard(Map<String, dynamic> menu) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 20, offset: const Offset(0, 10))],
      ),
      child: DefaultTabController(
        length: 3,
        child: Column(
          children: [
            // ترويسة المطعم (Header)
            Container(
              height: 120,
              width: double.infinity,
              decoration: BoxDecoration(
                color: menu['color'],
                borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(menu['restaurant'], style: const TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.w900, fontFamily: 'Georgia')),
                  const SizedBox(height: 5),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(20)),
                    child: Text(menu['country'], style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            ),
            // التبويبات (Tabs)
            const TabBar(
              labelColor: Colors.black,
              unselectedLabelColor: Colors.grey,
              indicatorColor: Colors.amber,
              indicatorWeight: 4,
              tabs: [
                Tab(child: Text("Main Food", style: TextStyle(fontWeight: FontWeight.bold))),
                Tab(child: Text("Beverages", style: TextStyle(fontWeight: FontWeight.bold))),
                Tab(child: Text("Sweets", style: TextStyle(fontWeight: FontWeight.bold))),
              ],
            ),
            // المحتوى المتبدل
            SizedBox(
              height: 480,
              child: TabBarView(
                children: [
                  _buildItemList(menu['foods']),
                  _buildItemList(menu['drinks']),
                  _buildItemList(menu['desserts']),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildItemList(List<dynamic> items) {
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      physics: const BouncingScrollPhysics(),
      itemCount: items.length,
      separatorBuilder: (context, index) => Divider(color: Colors.grey.shade100, height: 1),
      itemBuilder: (context, index) {
        final item = items[index];
        bool isBeingSpoken = _currentlySpeakingText == item['en'];
        return ListTile(
          onTap: () => _speak(item['en']),
          contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          title: _buildAnimatedText(item['en']),
          subtitle: Text(
            item['ar'],
            style: TextStyle(color: Colors.grey.shade400, fontSize: 13, fontWeight: FontWeight.w400),
          ),
          trailing: Icon(Icons.volume_up_rounded, color: isBeingSpoken ? Colors.amber : Colors.grey.shade300),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          tileColor: isBeingSpoken ? Colors.amber.withOpacity(0.05) : Colors.transparent,
        );
      },
    );
  }

  Widget _buildAnimatedText(String text) {
    bool isSpeakingThis = _currentlySpeakingText == text;
    List<String> words = text.split(" ");
    return Wrap(
      children: words.asMap().entries.map((entry) {
        bool isHighlighted = isSpeakingThis && _currentWordIndex == entry.key;
        return Text(
          "${entry.value} ",
          style: TextStyle(
            fontSize: 17,
            fontWeight: isHighlighted ? FontWeight.bold : FontWeight.w600,
            color: isHighlighted ? Colors.deepOrange : Colors.blueGrey.shade900,
            backgroundColor: isHighlighted ? Colors.amber.shade100 : Colors.transparent,
          ),
        );
      }).toList(),
    );
  }
}