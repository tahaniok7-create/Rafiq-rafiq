import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class BillHomeworkPage extends StatefulWidget {
  final Color themeColor;
  const BillHomeworkPage({super.key, required this.themeColor});

  @override
  State<BillHomeworkPage> createState() => _BillHomeworkPageState();
}

class _BillHomeworkPageState extends State<BillHomeworkPage> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final FlutterTts _flutterTts = FlutterTts();
  final Map<String, TextEditingController> _controllers = {};

  int? _start, _end;
  String _activeText = "";

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    _initDefaultValues(); 
    _setupTts();
  }

  void _initDefaultValues() {
    // 1.6 Controllers
    _controllers['name_u'] = TextEditingController(text: "Mutie");
    _controllers['name_f'] = TextEditingController(text: "Mohammed");
    _controllers['age_u'] = TextEditingController(text: "14");
    _controllers['age_f'] = TextEditingController(text: "15");
    _controllers['from_u'] = TextEditingController(text: "Yemen");
    _controllers['from_f'] = TextEditingController(text: "Yemen");
    _controllers['bro_u'] = TextEditingController(text: "2");
    _controllers['bro_f'] = TextEditingController(text: "3");
    _controllers['sis_u'] = TextEditingController(text: "1");
    _controllers['sis_f'] = TextEditingController(text: "2");
    _controllers['after_u'] = TextEditingController(text: "Football");
    _controllers['after_f'] = TextEditingController(text: "Reading");
    
    // 1.7 Controllers (About Bill)
    _controllers['bill_age'] = TextEditingController(text: "thirteen");
    _controllers['bill_from'] = TextEditingController(text: "England");
    _controllers['bill_bro'] = TextEditingController(text: "one");
    _controllers['bill_sis'] = TextEditingController(text: "two");
    _controllers['bill_play'] = TextEditingController(text: "plays football");
    _controllers['bill_day'] = TextEditingController(text: "Thursday");

    // 1.8 Controllers (Verbs)
    _controllers['v_watch'] = TextEditingController(text: "watching");
    _controllers['v_talk'] = TextEditingController(text: "talking");
    _controllers['v_help'] = TextEditingController(text: "helping");
    _controllers['v_read'] = TextEditingController(text: "reading");
    _controllers['v_drive'] = TextEditingController(text: "driving");
    _controllers['v_phone'] = TextEditingController(text: "phoning");
    _controllers['v_ride'] = TextEditingController(text: "riding");
    _controllers['v_have'] = TextEditingController(text: "having");
    _controllers['v_sit'] = TextEditingController(text: "sitting");
    _controllers['v_getup'] = TextEditingController(text: "getting up");
    _controllers['v_shop'] = TextEditingController(text: "shopping");
    _controllers['v_swim'] = TextEditingController(text: "swimming");
    _controllers['v_eat'] = TextEditingController(text: "eating");

    // Page 4 New Controllers (Labels for pictures)
    _controllers['img_3'] = TextEditingController(text: "She is phoning.");
    _controllers['img_4'] = TextEditingController(text: "They are shopping.");
    _controllers['img_5'] = TextEditingController(text: "He is riding a bike.");
    _controllers['img_6'] = TextEditingController(text: "She is helping her mother.");
    _controllers['about_self'] = TextEditingController(text: "I like playing football and reading.");
  }

  void _setupTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.4);
    _flutterTts.setProgressHandler((text, start, end, word) {
      setState(() { _activeText = text; _start = start; _end = end; });
    });
    _flutterTts.setCompletionHandler(() {
      setState(() { _start = null; _end = null; _activeText = ""; });
    });
  }

  Future<void> _speak(String text) async {
    if (text.isEmpty) return;
    await _flutterTts.stop();
    await _flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        title: const Text("Bill's Homework", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: widget.themeColor,
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          tabs: const [
            Tab(text: "1.6 Read & Write"),
            Tab(text: "1.7 About Bill"),
            Tab(text: "1.8 (A) Verbs"),
            Tab(text: "1.8 (B) Pictures"),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildPage1_6(),
          _buildPage1_7(),
          _buildPage1_8A(),
          _buildPage1_8B(),
        ],
      ),
    );
  }

  Widget _interactiveText(String text, {bool isHeader = false, Color color = Colors.black, bool isCentered = false}) {
    return GestureDetector(
      onTap: () => _speak(text),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 2.0),
        child: RichText(
          textAlign: isCentered ? TextAlign.center : TextAlign.start,
          text: TextSpan(
            style: TextStyle(
              fontSize: isHeader ? 16 : 14,
              color: color,
              fontWeight: isHeader ? FontWeight.w900 : FontWeight.w700,
              height: 1.5,
            ),
            children: _getHighlightedText(text),
          ),
        ),
      ),
    );
  }

  List<TextSpan> _getHighlightedText(String text) {
    if (_activeText == text && _start != null && _end != null) {
      return [
        TextSpan(text: text.substring(0, _start)),
        TextSpan(
          text: text.substring(_start!, _end!),
          style: TextStyle(color: Colors.white, backgroundColor: widget.themeColor),
        ),
        TextSpan(text: text.substring(_end!)),
      ];
    }
    return [TextSpan(text: text)];
  }

  // --- Page 1.6 (No Changes) ---
  Widget _buildPage1_6() {
    return ListView(
      padding: const EdgeInsets.all(15),
      children: [
        _interactiveText("A. Read and talk.", isHeader: true),
        _interactiveText("Do you watch TV?"),
        _interactiveText("No, I don't. / Yes. Every day."),
        const SizedBox(height: 10),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(color: Colors.grey.shade50, border: Border.all(color: Colors.grey.shade200), borderRadius: BorderRadius.circular(10)),
          child: Column(
            children: [
              _buildRow1_6("watch TV", "listen to cassettes"),
              _buildRow1_6("read books", "go to the park"),
              _buildRow1_6("play football", "go shopping"),
              _buildRow1_6("visit friends", "help your mother"),
            ],
          ),
        ),
        const Divider(height: 30),
        _interactiveText("B. Read and write.", isHeader: true),
        _buildFullTable1_6(),
      ],
    );
  }

  Widget _buildRow1_6(String t1, String t2) {
    return Row(children: [Expanded(child: _interactiveText("- $t1")), Expanded(child: _interactiveText("- $t2"))]);
  }

  Widget _buildFullTable1_6() {
    return Table(
      border: TableBorder.all(color: Colors.grey.shade300, borderRadius: BorderRadius.circular(8)),
      children: [
        _buildTableRow(["Read", "You", "Friend"], isHeader: true),
        _buildTableRow(["name", "", ""], controllers: [_controllers['name_u']!, _controllers['name_f']!]),
        _buildTableRow(["age", "", ""], controllers: [_controllers['age_u']!, _controllers['age_f']!]),
        _buildTableRow(["from", "", ""], controllers: [_controllers['from_u']!, _controllers['from_f']!]),
        _buildTableRow(["brothers", "", ""], controllers: [_controllers['bro_u']!, _controllers['bro_f']!]),
        _buildTableRow(["sisters", "", ""], controllers: [_controllers['sis_u']!, _controllers['sis_f']!]),
        _buildTableRow(["after school", "", ""], controllers: [_controllers['after_u']!, _controllers['after_f']!]),
      ],
    );
  }

  TableRow _buildTableRow(List<String> cells, {bool isHeader = false, List<TextEditingController>? controllers}) {
    return TableRow(
      children: List.generate(cells.length, (index) => Container(
        height: 38, padding: const EdgeInsets.symmetric(horizontal: 8), alignment: Alignment.centerLeft,
        child: (isHeader || index == 0) 
          ? Text(cells[index], style: TextStyle(fontWeight: isHeader ? FontWeight.bold : FontWeight.w600))
          : TextField(controller: controllers![index-1], style: const TextStyle(fontSize: 13, color: Colors.blueAccent), decoration: const InputDecoration(border: InputBorder.none)),
      )),
    );
  }

  // --- Page 1.7 (No Changes) ---
  Widget _buildPage1_7() {
    return ListView(
      padding: const EdgeInsets.all(15),
      children: [
        _interactiveText("B. Write about Bill.", isHeader: true),
        const SizedBox(height: 10),
        Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            _interactiveText("Bill is "), 
            _buildCorrectInput(_controllers['bill_age']!, 75),
            _interactiveText(" years old. He is from "), 
            _buildCorrectInput(_controllers['bill_from']!, 85),
            _interactiveText(". He has got "), 
            _buildCorrectInput(_controllers['bill_bro']!, 45),
            _interactiveText(" brother and "), 
            _buildCorrectInput(_controllers['bill_sis']!, 45),
            _interactiveText(" sisters. He "), 
            _buildCorrectInput(_controllers['bill_play']!, 115),
            _interactiveText(" every "), 
            _buildCorrectInput(_controllers['bill_day']!, 75), 
            _interactiveText("."),
          ],
        ),
        const SizedBox(height: 25),
        _buildVisualActivityTable(),
        const SizedBox(height: 20),
        _buildActivityDescriptionList(),
      ],
    );
  }

  Widget _buildCorrectInput(TextEditingController controller, double width) {
    return Container(
      width: width,
      margin: const EdgeInsets.symmetric(horizontal: 4),
      child: TextField(
        controller: controller,
        textAlign: TextAlign.center,
        style: const TextStyle(color: Colors.red, fontWeight: FontWeight.w900, fontSize: 14),
        decoration: const InputDecoration(isDense: true, enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.red))),
      ),
    );
  }

  Widget _buildVisualActivityTable() {
    final days = ["Sat", "Sun", "Mon", "Tue", "Wed", "Thu", "Fri"];
    final aishaIcons = [Icons.shopping_bag, Icons.park, Icons.edit_note, Icons.menu_book, Icons.door_front_door, Icons.volunteer_activism, Icons.group];
    final fuadIcons = [Icons.sports_soccer, Icons.house, Icons.headset, Icons.school, Icons.nature_people, Icons.pool, Icons.person_add];

    return Table(
      border: TableBorder.all(color: Colors.grey.shade300),
      children: [
        TableRow(
          decoration: BoxDecoration(color: widget.themeColor.withOpacity(0.1)),
          children: days.map((day) => Center(child: Padding(padding: const EdgeInsets.all(8.0), child: Text(day, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12))))).toList(),
        ),
        TableRow(children: aishaIcons.map((icon) => Padding(padding: const EdgeInsets.all(8.0), child: Icon(icon, color: Colors.purple, size: 24))).toList()),
        TableRow(children: fuadIcons.map((icon) => Padding(padding: const EdgeInsets.all(8.0), child: Icon(icon, color: Colors.blue, size: 24))).toList()),
      ],
    );
  }

  Widget _buildActivityDescriptionList() {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(color: Colors.grey.shade50, borderRadius: BorderRadius.circular(10)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _interactiveText("Aisha's Week:", isHeader: true, color: Colors.purple),
          _interactiveText("1. On Saturday, Aisha goes shopping."),
          _interactiveText("2. On Sunday, she goes to the park."),
          _interactiveText("3. On Monday, she studies her lessons."),
          _interactiveText("4. On Tuesday, she reads a book."),
          _interactiveText("5. On Wednesday, she goes out of the house."),
          _interactiveText("6. On Thursday, she helps her mother."),
          _interactiveText("7. On Friday, she visits her friends."),
          const Divider(),
          _interactiveText("Fuad's Week:", isHeader: true, color: Colors.blue),
          _interactiveText("1. On Saturday, Fuad plays football."),
          _interactiveText("2. On Sunday, he helps his mother."),
          _interactiveText("3. On Monday, he listens to cassettes."),
          _interactiveText("4. On Tuesday, he studies."),
          _interactiveText("5. On Wednesday, he goes to the park."),
          _interactiveText("6. On Thursday, he goes swimming."),
          _interactiveText("7. On Friday, he visits his friends."),
        ],
      ),
    );
  }

  // --- Page 1.8 (A) (No Changes) ---
  Widget _buildPage1_8A() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        _interactiveText("A. Write the words.", isHeader: true, isCentered: true),
        const SizedBox(height: 20),
        _buildVerbGrid(),
        const Padding(
          padding: EdgeInsets.symmetric(vertical: 30),
          child: Divider(thickness: 2, color: Colors.blueGrey),
        ),
        _interactiveText("B. Label the pictures.", isHeader: true, isCentered: true),
        const SizedBox(height: 20),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: _buildImageSection("They are playing football.", Icons.sports_soccer, Colors.green)),
            const SizedBox(width: 15),
            Expanded(child: _buildImageSection("He is swimming in the sea.", Icons.pool, Colors.blue)),
          ],
        ),
      ],
    );
  }

  Widget _buildVerbGrid() {
    return Column(
      children: [
        _buildVerbRow("pray", "praying", "watch", _controllers['v_watch']!),
        _buildVerbRow("talk", _controllers['v_talk']!, "help", _controllers['v_help']!),
        _buildVerbRow("read", _controllers['v_read']!, "come", "coming"),
        _buildVerbRow("drive", _controllers['v_drive']!, "phone", _controllers['v_phone']!),
        _buildVerbRow("ride", _controllers['v_ride']!, "have", _controllers['v_have']!),
        _buildVerbRow("run", "running", "sit", _controllers['v_sit']!),
        _buildVerbRow("get up", _controllers['v_getup']!, "shop", _controllers['v_shop']!),
        _buildVerbRow("swim", _controllers['v_swim']!, "clean", "cleaning"),
        _buildVerbRow("eat", _controllers['v_eat']!, "", null),
      ],
    );
  }

  Widget _buildVerbRow(String v1, dynamic res1, String v2, dynamic res2) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Expanded(child: _verbItem(v1, res1)),
          const SizedBox(width: 10),
          Expanded(child: v2.isEmpty ? Container() : _verbItem(v2, res2)),
        ],
      ),
    );
  }

  Widget _verbItem(String verb, dynamic result) {
    return Row(
      children: [
        _interactiveText("$verb: "),
        Expanded(
          child: result is String 
            ? _interactiveText(result, color: Colors.blueGrey)
            : InkWell(
                onTap: () => _speak(result.text),
                child: TextField(
                  controller: result,
                  style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
                  decoration: const InputDecoration(isDense: true),
                ),
              ),
        ),
      ],
    );
  }

  // --- الصفحة الرابعة (1.8 B) الجديدة كلياً ---
  Widget _buildPage1_8B() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        _interactiveText("B. Label the pictures.", isHeader: true, isCentered: true),
        const SizedBox(height: 20),
        
        // الصف الأول: التحدث بالهاتف والتسوق
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: _buildInteractiveImageCard(Icons.phone_in_talk, "3", _controllers['img_3']!, Colors.orange)),
            const SizedBox(width: 15),
            Expanded(child: _buildInteractiveImageCard(Icons.shopping_cart, "4", _controllers['img_4']!, Colors.pink)),
          ],
        ),
        
        const SizedBox(height: 25),
        
        // الصف الثاني: ركوب الدراجة ومساعدة الأم
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: _buildInteractiveImageCard(Icons.directions_bike, "5", _controllers['img_5']!, Colors.teal)),
            const SizedBox(width: 15),
            Expanded(child: _buildInteractiveImageCard(Icons.face_retouching_natural, "6", _controllers['img_6']!, Colors.deepPurple)),
          ],
        ),

        const Divider(height: 50, thickness: 1.5),

        // قسم اسأل وأجب C
        _interactiveText("C. Ask and answer.", isHeader: true),
        const SizedBox(height: 10),
        _buildAskAnswerSection(),

        const SizedBox(height: 30),

        // قسم اكتب عن نفسك D
        _interactiveText("D. Write about yourself.", isHeader: true),
        const SizedBox(height: 5),
        _interactiveText("What do you like doing?"),
        TextField(
          controller: _controllers['about_self'],
          onTap: () => _speak(_controllers['about_self']!.text),
          style: const TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),
          decoration: const InputDecoration(hintText: "Enter your answer here..."),
        ),
        const SizedBox(height: 30),
      ],
    );
  }

  // دالة مساعدة لبناء كرت الصورة مع النص القابل للنطق
  Widget _buildInteractiveImageCard(IconData icon, String number, TextEditingController controller, Color color) {
    return Column(
      children: [
        GestureDetector(
          onTap: () => _speak(controller.text),
          child: Container(
            height: 100,
            width: double.infinity,
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: color.withOpacity(0.3)),
            ),
            child: Stack(
              children: [
                Center(child: Icon(icon, size: 50, color: color)),
                Positioned(left: 8, top: 8, child: Text(number, style: const TextStyle(fontWeight: FontWeight.bold))),
              ],
            ),
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          textAlign: TextAlign.center,
          onTap: () => _speak(controller.text),
          style: const TextStyle(color: Colors.red, fontSize: 13, fontWeight: FontWeight.bold),
          decoration: const InputDecoration(isDense: true, border: UnderlineInputBorder()),
        ),
      ],
    );
  }

  // قسم C: اسأل وأجب
  Widget _buildAskAnswerSection() {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(10)),
      child: Column(
        children: [
          Row(
            children: [
              _interactiveText("Do you like "),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                decoration: const BoxDecoration(border: Border(left: BorderSide(width: 2))),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _interactiveText("reading?"),
                    _interactiveText("swimming?"),
                  ],
                ),
              ),
              const Spacer(),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _interactiveText("Yes, I do."),
                  _interactiveText("No, I don't."),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  // دالة بناء قسم الصورة لصفحة 1.8A
  Widget _buildImageSection(String text, IconData icon, Color color) {
    return Column(
      children: [
        GestureDetector(
          onTap: () => _speak(text),
          child: Container(
            height: 100,
            width: double.infinity,
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: color.withOpacity(0.3)),
            ),
            child: Icon(icon, size: 50, color: color),
          ),
        ),
        const SizedBox(height: 10),
        _interactiveText(text, isCentered: true, color: Colors.red),
      ],
    );
  }
}