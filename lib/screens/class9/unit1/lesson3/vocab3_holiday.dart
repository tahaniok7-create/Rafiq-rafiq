import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class Vocab3Holiday extends StatefulWidget {
  const Vocab3Holiday({super.key});

  @override
  State<Vocab3Holiday> createState() => _Vocab3HolidayState();
}

class _Vocab3HolidayState extends State<Vocab3Holiday> {
  final FlutterTts _flutterTts = FlutterTts();
  String _currentSpokenWord = ""; // لتخزين الكلمة الجاري نطقها حالياً

  @override
  void initState() {
    super.initState();
    _setupTts();
  }

  Future<void> _setupTts() async {
    await _flutterTts.setLanguage("en-US");
    await _flutterTts.setSpeechRate(0.4); // سرعة النطق
    
    // عند الانتهاء من النطق، نمسح التلوين
    _flutterTts.setCompletionHandler(() {
      setState(() {
        _currentSpokenWord = "";
      });
    });
  }

  Future<void> _speak(String text) async {
    setState(() {
      _currentSpokenWord = text;
    });
    await _flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Unit 1 - The Holidays Vocab"),
        backgroundColor: Colors.deepPurple,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionTitle("Holiday Activities - أنشطة العطلة"),
            _buildVocabTable([
              ["Go away", "يذهب بعيداً / يسافر"],
              ["Go shopping", "يذهب للتسوق"],
              ["Visit friends", "يزور الأصدقاء"],
              ["Go camping", "يذهب للتخييم"],
              ["On a picnic", "في نزهة"],
              ["Stay at home", "يبقى في المنزل"],
              ["Learn to cook", "يتعلم الطبخ"],
              ["Go climbing", "يذهب للتسلق"],
              ["Watch TV", "يشاهد التلفاز"],
              ["Read books", "يقرأ الكتب"],
            ]),
            const SizedBox(height: 20),
            
            _buildSectionTitle("Past Tense Table - جدول الأفعال الماضية"),
            _buildPastTenseTable([
              ["Go", "Went"],
              ["Buy", "Bought"],
              ["Have", "Had"],
              ["Make", "Made"],
              ["Eat", "Ate"],
              ["See", "Saw"],
              ["Take", "Took"],
              ["Help", "Helped"],
              ["Stay", "Stayed"],
              ["Do", "Did"],
            ]),
            const SizedBox(height: 20),

            _buildSectionTitle("Opposites - الكلمة وعكسها"),
            _buildOppositesTable([
              ["Happy", "Sad", "سعيد × حزين"],
              ["Go away", "Stay", "يسافر × يبقى"],
              ["Yesterday", "Tomorrow", "أمس × غداً"],
              ["Nice", "Bad", "رائع × سيء"],
              ["Late", "Early", "متأخر × مبكر"],
            ]),
            const SizedBox(height: 20),

            _buildSectionTitle("Places in Town - أماكن في المدينة"),
            _buildVocabTable([
              ["Bakery", "مخبز"],
              ["Supermarket", "سوبر ماركت"],
              ["Restaurant", "مطعم"],
              ["Jewellery Shop", "محل مجوهرات"],
              ["Bank", "بنك / مصرف"],
              ["Mosque", "مسجد"],
              ["Hospital", "مستشفى"],
              ["Toy Shop", "محل ألعاب"],
              ["School", "مدرسة"],
              ["Police Station", "مركز شرطة"],
            ]),
          ],
        ),
      ),
    );
  }

  // مساعد لبناء عنوان القسم
  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.deepPurple,
        ),
      ),
    );
  }

  // مساعد لبناء جدول المفردات العادي مع النطق والتلوين
  Widget _buildVocabTable(List<List<String>> data) {
    return Table(
      border: TableBorder.all(color: Colors.grey.shade300),
      children: data.map((item) {
        bool isSpeaking = _currentSpokenWord == item[0];
        return TableRow(
          children: [
            _buildClickableCell(item[0], isSpeaking, isEnglish: true),
            _buildClickableCell(item[1], isSpeaking, isEnglish: false),
          ],
        );
      }).toList(),
    );
  }

  // مساعد لبناء جدول الأفعال الماضية مع النطق والتلوين
  Widget _buildPastTenseTable(List<List<String>> data) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Table(
        border: TableBorder.all(color: Colors.blue.shade100),
        children: [
          const TableRow(
            children: [
              Padding(padding: EdgeInsets.all(8.0), child: Text("Infinitive", style: TextStyle(fontWeight: FontWeight.bold), textAlign: TextAlign.center)),
              Padding(padding: EdgeInsets.all(8.0), child: Text("Past Tense", style: TextStyle(fontWeight: FontWeight.bold), textAlign: TextAlign.center)),
            ],
          ),
          ...data.map((item) {
            return TableRow(
              children: [
                _buildClickableCell(item[0], _currentSpokenWord == item[0], isEnglish: true),
                _buildClickableCell(item[1], _currentSpokenWord == item[1], isEnglish: true),
              ],
            );
          }),
        ],
      ),
    );
  }

  // مساعد لبناء جدول العكس مع النطق والتلوين
  Widget _buildOppositesTable(List<List<String>> data) {
    return Table(
      border: TableBorder.all(color: Colors.red.shade100),
      children: data.map((item) {
        return TableRow(
          children: [
            _buildClickableCell(item[0], _currentSpokenWord == item[0], isEnglish: true),
            _buildClickableCell(item[1], _currentSpokenWord == item[1], isEnglish: true),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(item[2], textAlign: TextAlign.center, style: const TextStyle(fontSize: 12, color: Colors.grey)),
            ),
          ],
        );
      }).toList(),
    );
  }

  // خلية تفاعلية: تنطق عند الضغط وتتغير لونها
  Widget _buildClickableCell(String text, bool isHighlight, {required bool isEnglish}) {
    return InkWell(
      onTap: isEnglish ? () => _speak(text) : null,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.all(10),
        color: isHighlight ? Colors.yellow.withOpacity(0.5) : Colors.transparent,
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontWeight: isHighlight ? FontWeight.bold : FontWeight.normal,
            color: isEnglish ? Colors.blue.shade800 : Colors.black87,
          ),
        ),
      ),
    );
  }
}