import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class LikeApplesVocabulary extends StatefulWidget {
  const LikeApplesVocabulary({super.key});

  @override
  State<LikeApplesVocabulary> createState() => _LikeApplesVocabularyState();
}

class _LikeApplesVocabularyState extends State<LikeApplesVocabulary> with SingleTickerProviderStateMixin {
  final FlutterTts _flutterTts = FlutterTts();
  late TabController _tabController;

  // ✅ قائمة الـ 20 فاكهة
  final List<Map<String, String>> _fruits = [
    {"name": "Apple", "emoji": "🍎"}, {"name": "Banana", "emoji": "🍌"},
    {"name": "Orange", "emoji": "🍊"}, {"name": "Grapes", "emoji": "🍇"},
    {"name": "Strawberry", "emoji": "🍓"}, {"name": "Watermelon", "emoji": "🍉"},
    {"name": "Pineapple", "emoji": "🍍"}, {"name": "Mango", "emoji": "🥭"},
    {"name": "Cherry", "emoji": "🍒"}, {"name": "Pear", "emoji": "🍐"},
    {"name": "Peach", "emoji": "🍑"}, {"name": "Kiwi", "emoji": "🥝"},
    {"name": "Lemon", "emoji": "🍋"}, {"name": "Coconut", "emoji": "🥥"},
    {"name": "Pomegranate", "emoji": "🍎"}, {"name": "Blueberry", "emoji": "🫐"},
    {"name": "Melon", "emoji": "🍈"}, {"name": "Apricot", "emoji": "🍑"},
    {"name": "Fig", "emoji": "💜"}, {"name": "Plum", "emoji": "🟣"},
  ];

  // ✅ تم إصلاح الخطأ هنا (تغيير name إلى q) ليتوقف انهيار التطبيق
  final List<Map<String, String>> _conversations = [
    {"q": "Do you like apples?", "a": "Yes, I do! They are crunchy."},
    {"q": "What is your favorite fruit?", "a": "I love sweet strawberries! 🍓"},
    {"q": "Does Tom want an orange?", "a": "No, he wants a yellow banana. 🍌"},
    {"q": "Can I have some grapes?", "a": "Sure! Here you are. 🍇"}, 
    {"q": "Is the lemon sour?", "a": "Yes, it is very sour! 🍋"},
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _initTts();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setPitch(1.3); // صوت طفولي أكثر
    _flutterTts.setSpeechRate(0.35); // أبطأ قليلاً للتعليم
  }

  Future<void> _speak(String text) async {
    await _flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FBFF),
      body: Column(
        children: [
          // Header المخصص بأسلوب احترافي
          _buildCustomHeader(),
          
          // محتوى التبويبات
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildFruitGrid(),
                _buildConversationList(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCustomHeader() {
    return Container(
      padding: const EdgeInsets.only(top: 50, bottom: 20),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF6A9BEE), Color(0xFF7BA8F5)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(40),
          bottomRight: Radius.circular(40),
        ),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
                  onPressed: () => Navigator.pop(context),
                ),
                const Text(
                  "Fruit Garden 🌈",
                  style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          TabBar(
            controller: _tabController,
            indicatorColor: Colors.white,
            indicatorSize: TabBarIndicatorSize.label,
            labelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            unselectedLabelColor: Colors.white70,
            tabs: const [
              Tab(text: "Vocabulary"),
              Tab(text: "Practice Talk"),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFruitGrid() {
    return GridView.builder(
      padding: const EdgeInsets.all(20),
      physics: const BouncingScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.9,
        crossAxisSpacing: 20,
        mainAxisSpacing: 20,
      ),
      itemCount: _fruits.length,
      itemBuilder: (context, index) {
        return InkWell(
          onTap: () => _speak(_fruits[index]['name']!),
          borderRadius: BorderRadius.circular(30),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(30),
              boxShadow: [
                BoxShadow(
                  color: Colors.blue.withOpacity(0.08),
                  blurRadius: 15,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(15),
                  decoration: const BoxDecoration(
                    color: Color(0xFFF0F7FF),
                    shape: BoxShape.circle,
                  ),
                  child: Text(_fruits[index]['emoji']!, style: const TextStyle(fontSize: 45)),
                ),
                const SizedBox(height: 12),
                Text(
                  _fruits[index]['name']!,
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: Color(0xFF34495E)),
                ),
                const Icon(Icons.volume_up_rounded, color: Color(0xFF7BA8F5), size: 20),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildConversationList() {
    return ListView.builder(
      padding: const EdgeInsets.all(20),
      physics: const BouncingScrollPhysics(),
      itemCount: _conversations.length,
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 25),
          child: Column(
            children: [
              _buildChatBubble(_conversations[index]['q']!, isQuestion: true),
              const SizedBox(height: 8),
              _buildChatBubble(_conversations[index]['a']!, isQuestion: false),
            ],
          ),
        );
      },
    );
  }

  Widget _buildChatBubble(String text, {required bool isQuestion}) {
    return GestureDetector(
      onTap: () => _speak(text),
      child: Align(
        alignment: isQuestion ? Alignment.centerLeft : Alignment.centerRight,
        child: Container(
          constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.75),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
          decoration: BoxDecoration(
            color: isQuestion ? Colors.white : const Color(0xFFE3F2FD),
            borderRadius: BorderRadius.only(
              topLeft: const Radius.circular(20),
              topRight: const Radius.circular(20),
              bottomLeft: Radius.circular(isQuestion ? 0 : 20),
              bottomRight: Radius.circular(isQuestion ? 20 : 0),
            ),
            border: Border.all(color: isQuestion ? Colors.blue.withOpacity(0.1) : Colors.transparent),
            boxShadow: [
              BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10, offset: const Offset(0, 5))
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (!isQuestion) const Icon(Icons.face_retouching_natural, color: Colors.blueAccent, size: 20),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  text,
                  style: TextStyle(
                    fontSize: 16,
                    height: 1.4,
                    fontWeight: FontWeight.bold,
                    color: isQuestion ? Colors.blueGrey.shade800 : Colors.blue.shade900,
                  ),
                ),
              ),
              if (isQuestion) const Icon(Icons.help_outline_rounded, color: Colors.orangeAccent, size: 20),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _flutterTts.stop();
    _tabController.dispose();
    super.dispose();
  }
}