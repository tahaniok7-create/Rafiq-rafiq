import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class MyRoomLesson4 extends StatefulWidget {
  const MyRoomLesson4({super.key});

  @override
  State<MyRoomLesson4> createState() => _MyRoomLesson4State();
}

// ignore: unused_element
class _UnitData {
  final String text;
  final String ttsText;
  _UnitData(this.text, [String? tts]) : ttsText = tts ?? text;
}

class _MyRoomLesson4State extends State<MyRoomLesson4> {
  final FlutterTts _flutterTts = FlutterTts();
  String? _currentParagraphId;
  int? _start, _end;

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setPitch(1.0);
    _flutterTts.setSpeechRate(0.4);

    _flutterTts.setProgressHandler((String text, int start, int end, String word) {
      // ✅ تحقق من أن القيم منطقية لمنع الشاشة الحمراء
      if (mounted) {
        setState(() {
          _start = start;
          _end = end;
        });
      }
    });

    _flutterTts.setCompletionHandler(() {
      if (mounted) {
        setState(() {
          _currentParagraphId = null;
          _start = null;
          _end = null;
        });
      }
    });
  }

  Future<void> _speak(String paragraphId, String text) async {
    if (_currentParagraphId == paragraphId) {
      await _flutterTts.stop();
      setState(() => _currentParagraphId = null);
      return;
    }

    await _flutterTts.stop();
    setState(() {
      _currentParagraphId = paragraphId;
      _start = null; // إعادة تعيين لضمان عدم حدوث خطأ في البداية
      _end = null;
    });
    await _flutterTts.speak(text);
  }

  // ✅ دالة البناء المحسنة والآمنة
  Widget _buildHighlightableText(String id, String text, TextStyle style, {TextAlign textAlign = TextAlign.start}) {
    if (_currentParagraphId != id || _start == null || _end == null || _start! < 0 || _end! > text.length) {
      return Text(text, style: style, textAlign: textAlign);
    }

    try {
      final String before = text.substring(0, _start!);
      final String current = text.substring(_start!, _end!);
      final String after = text.substring(_end!);

      return Text.rich(
        TextSpan(
          children: [
            TextSpan(text: before),
            TextSpan(
              text: current,
              style: const TextStyle(color: Colors.indigo, backgroundColor: Colors.yellowAccent, fontWeight: FontWeight.bold),
            ),
            TextSpan(text: after),
          ],
        ),
        style: style,
        textAlign: textAlign,
      );
    } catch (e) {
      // في حال حدوث أي خطأ مفاجئ، ارجع للنص العادي بدل الشاشة الحمراء
      return Text(text, style: style, textAlign: textAlign);
    }
  }

  @override
  void dispose() {
    _flutterTts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const String headerText = "This is my room";
    const String jackParaText = "This is a room in Jack's house. Jack likes this room. He likes red. He likes reading and listening to cassettes, but he doesn't like watching TV.";

    const TextStyle kNormalStyle = TextStyle(fontSize: 19, color: Color(0xFF334155), height: 1.5);
    const TextStyle kBoldStyle = TextStyle(fontSize: 19, fontWeight: FontWeight.bold, color: Colors.indigo);

    return Scaffold(
      backgroundColor: const Color(0xFFFDFCFE),
      appBar: AppBar(
        title: const Text("Unit 7 - Lesson 4"),
        backgroundColor: const Color(0xFFFFEBF5), // وردي فاتح جداً
        elevation: 0,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            // عنوان الصفحة
            GestureDetector(
              onTap: () => _speak("header", headerText),
              child: _buildHighlightableText("header", headerText, kBoldStyle.copyWith(fontSize: 28)),
            ),
            const SizedBox(height: 20),

            // ✅ منطقة الصورة مع ايموجيات احترافية وتصميم "غرفة وردية"
            Container(
              height: 220,
              width: double.infinity,
              decoration: BoxDecoration(
                color: const Color(0xFFFFD1E8), // خلفية وردية
                borderRadius: BorderRadius.circular(30),
                boxShadow: [BoxShadow(color: Colors.pink.withOpacity(0.1), blurRadius: 15, spreadRadius: 2)],
              ),
              child: const Stack(
                children: [
                  Positioned(top: 20, left: 40, child: Text("🛏️", style: TextStyle(fontSize: 60))), // سرير
                  Positioned(top: 20, right: 40, child: Text("🖼️", style: TextStyle(fontSize: 50))), // لوحة
                  Positioned(bottom: 30, left: 50, child: Text("🧸", style: TextStyle(fontSize: 50))), // دب لعبة
                  Positioned(bottom: 20, right: 60, child: Text("📚", style: TextStyle(fontSize: 50))), // كتب
                  Positioned(top: 80, left: 140, child: Text("🏠", style: TextStyle(fontSize: 80))), // أيقونة الغرفة
                ],
              ),
            ),
            const SizedBox(height: 25),

            // نص جاك
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: Colors.pink.shade50),
              ),
              child: GestureDetector(
                onTap: () => _speak("jackPara", jackParaText),
                child: _buildHighlightableText("jackPara", jackParaText, kNormalStyle),
              ),
            ),
            const SizedBox(height: 30),

            // ✅ الجدول التعليمي المنسق
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.grey.shade200),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10)],
              ),
              child: Column(
                children: [
                  _buildTableRow("1", "There is", "a sofa", "in the room.", "There is a sofa in the room."),
                  _buildTableRow("2", "There is", "a lamp", "behind the sofa.", "There is a lamp behind the sofa."),
                  _buildTableRow("3", "There are", "some books", "on the shelf.", "There are some books on the shelf."),
                  _buildTableRow("4", "There are", "some cushions", "on the sofa.", "There are some cushions on the sofa."),
                  _buildTableRow("5", "There are", "four cassettes", "next to the stereo.", "There are four cassettes next to the stereo."),
                ],
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  // ✅ ويدجت مساعدة لبناء صفوف الجدول بسهولة وأمان
  Widget _buildTableRow(String id, String start, String middle, String end, String tts) {
    return InkWell(
      onTap: () => _speak("table$id", tts),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 10),
        decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: Colors.grey.shade100)),
        ),
        child: Row(
          children: [
            Expanded(flex: 2, child: Text(start, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.indigo))),
            Expanded(flex: 3, child: _buildHighlightableText("table$id", middle, const TextStyle(color: Colors.blueAccent))),
            Expanded(flex: 3, child: Text(end, style: const TextStyle(fontSize: 16, color: Colors.black54))),
          ],
        ),
      ),
    );
  }
}