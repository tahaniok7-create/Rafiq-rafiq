import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class ILikeHomework1 extends StatefulWidget {
  const ILikeHomework1({super.key});

  @override
  State<ILikeHomework1> createState() => _ILikeHomework1State();
}

class _ILikeHomework1State extends State<ILikeHomework1> {
  final FlutterTts _flutterTts = FlutterTts();
  String? _currentlySpeaking;
  final Set<String> _revealedAnswers = {};
  final Map<String, String?> _answers = {};

  // وحدات التحكم للنصوص
  final TextEditingController _favFoodController = TextEditingController();
  final TextEditingController _milkController = TextEditingController();
  final TextEditingController _cakesController = TextEditingController();

  // متغيرات لحالة التصحيح والحلول
  String? _favFoodError;
  String? _milkError;
  String? _cakesError;
  bool _showFinalAnswers = false; // لتحديد ما إذا كنا سنظهر الحلول النهائية

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setPitch(1.0);
    _flutterTts.setSpeechRate(0.5);
    _flutterTts.setCompletionHandler(() => setState(() => _currentlySpeaking = null));
  }

  Future<void> _speak(String text, String id) async {
    setState(() {
      _currentlySpeaking = id;
      _revealedAnswers.add(id);
    });
    await _flutterTts.speak(text);
  }

  // ✅ دالة التصحيح التلقائي وإظهار الحلول عند النقر
  void _checkAndShowAnswers() {
    setState(() {
      _showFinalAnswers = true;

      // 1. تصحيح سؤال الطعام المفضل (إذا كان فارغاً نقترح Pizza)
      if (_favFoodController.text.trim().isEmpty) {
        _favFoodController.text = "Pizza 🍕"; 
      }

      // 2. تصحيح سؤال الحليب (إظهار الحل الصحيح)
      String milkAns = _milkController.text.trim().toLowerCase();
      if (milkAns != "yes" && milkAns != "no") {
        _milkError = "Try: Yes / No";
        _milkController.text = "Yes, I do"; // إظهار الحل
      } else {
        _milkError = null;
      }

      // 3. تصحيح كلمة Cakes (كتابة الكلمة الصحيحة للطالب)
      String cakesAns = _cakesController.text.trim().toLowerCase();
      if (cakesAns != "cakes" && cakesAns != "cake") {
        _cakesError = "The correct spelling is:";
        _cakesController.text = "Cakes 🍰"; // إظهار الحل
      } else {
        _cakesError = null;
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Checking your answers... Done! ✨"),
        backgroundColor: Colors.blueAccent,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Unit 4 - Smart Homework", 
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 10),
            child: TextButton.icon(
              onPressed: _checkAndShowAnswers, // ✅ تفعيل إظهار الحلول
              icon: const Icon(Icons.auto_awesome, color: Colors.blue),
              label: const Text("Show Answers", 
                style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue)),
            ),
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader("A", "Say and write."),
            const SizedBox(height: 15),

            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              mainAxisSpacing: 15,
              crossAxisSpacing: 15,
              childAspectRatio: 1.9,
              children: [
                _buildFruitItem("1", "Apples", "A", "pples", "🍎🍎"),
                _buildFruitItem("2", "Bananas", "B", "ananas", "🍌🍌"),
                _buildFruitItem("3", "Cakes", "C", "akes", "🍰🍰"),
                _buildFruitItem("4", "Dates", "D", "ates", "🌴🌴"),
              ],
            ),

            const SizedBox(height: 35),
            _buildHeader("B", "Read and answer."),
            _buildQuestionRow("Do you like apples?"),
            _buildQuestionRow("Do you like dates?"),
            _buildQuestionRow("Do you like bananas?"),

            const SizedBox(height: 35),
            _buildHeader("C", "Extra Questions"),
            
            _buildExtraField("1", "What is your favorite food?", "Example: Pizza", _favFoodController, _favFoodError),
            _buildExtraField("2", "Do you like milk? 🥛", "Yes or No", _milkController, _milkError),
            _buildExtraField("3", "Write 'Cakes' here:", "Cakes", _cakesController, _cakesError),
            
            const SizedBox(height: 50),
          ],
        ),
      ),
    );
  }

  Widget _buildFruitItem(String id, String fullWord, String firstLetter, String rest, String emoji) {
    bool isSpeaking = _currentlySpeaking == id;
    bool isRevealed = _revealedAnswers.contains(id);

    return GestureDetector(
      onTap: () => _speak(fullWord, id),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          color: isSpeaking ? Colors.blue.withOpacity(0.1) : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: isSpeaking ? Colors.blue : Colors.grey.shade300, width: 2),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(emoji, style: const TextStyle(fontSize: 45)),
            const SizedBox(height: 10),
            RichText(
              text: TextSpan(
                style: const TextStyle(fontSize: 22, color: Colors.black),
                children: [
                  TextSpan(
                    text: isRevealed ? firstLetter : "_",
                    style: TextStyle(color: Colors.blue.shade800, fontWeight: FontWeight.bold, fontSize: 26),
                  ),
                  TextSpan(text: rest),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuestionRow(String question) {
    return ListTile(
      leading: IconButton(
        icon: Icon(Icons.volume_up, color: _currentlySpeaking == question ? Colors.blue : Colors.grey),
        onPressed: () => _speak(question, question),
      ),
      title: Text(question, style: const TextStyle(fontSize: 17)),
      trailing: DropdownButton<String>(
        value: _answers[question],
        hint: const Text("?"),
        items: ["✓", "X"].map((val) => DropdownMenuItem(
          value: val, 
          child: Text(val, style: TextStyle(color: val == "✓" ? Colors.green : Colors.red, fontWeight: FontWeight.bold))
        )).toList(),
        onChanged: (val) => setState(() => _answers[question] = val),
      ),
    );
  }

  Widget _buildHeader(String letter, String title) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: const BoxDecoration(color: Colors.orange, shape: BoxShape.circle),
          child: Text(letter, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        ),
        const SizedBox(width: 12),
        Text(title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildExtraField(String id, String label, String hint, TextEditingController controller, String? errorText) {
    return Padding(
      padding: const EdgeInsets.only(top: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              IconButton(
                icon: const Icon(Icons.play_circle_fill, color: Colors.orange),
                onPressed: () => _speak(label, "extra_$id"),
              ),
              Expanded(child: Text(label, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16))),
            ],
          ),
          TextField(
            controller: controller,
            style: TextStyle(
              color: _showFinalAnswers ? Colors.green.shade700 : Colors.black,
              fontWeight: _showFinalAnswers ? FontWeight.bold : FontWeight.normal,
            ),
            decoration: InputDecoration(
              hintText: hint,
              helperText: errorText, // إظهار نص توضيحي
              filled: true,
              fillColor: _showFinalAnswers ? Colors.green.withOpacity(0.05) : Colors.grey.shade50,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              focusedBorder: OutlineInputBorder(borderSide: const BorderSide(color: Colors.blue, width: 2), borderRadius: BorderRadius.circular(12)),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _flutterTts.stop();
    _favFoodController.dispose();
    _milkController.dispose();
    _cakesController.dispose();
    super.dispose();
  }
}