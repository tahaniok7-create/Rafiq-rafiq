import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class GoingHomework9 extends StatefulWidget {
  const GoingHomework9({super.key});

  @override
  State<GoingHomework9> createState() => _GoingHomework9State();
}

class _GoingHomework9State extends State<GoingHomework9> {
  final FlutterTts _flutterTts = FlutterTts();
  final Map<String, bool> _showSolution = {};

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.4); 
    _flutterTts.setPitch(1.0);
  }

  Future<void> _speak(String text) async {
    await _flutterTts.stop();
    await _flutterTts.speak(text);
  }

  @override
  void dispose() {
    _flutterTts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F4F8),
      appBar: AppBar(
        title: const Text('Homework: Unit 2', 
          style: TextStyle(fontWeight: FontWeight.w900, color: Colors.white)),
        backgroundColor: Colors.teal[800],
        centerTitle: true,
        elevation: 5,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(20))
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          // --- Section 2.13 A: Hassan's Text ---
          _buildSectionHeader("2.13 A: Hassan's Story"),
          _buildQuestionItem(
            id: "h1",
            question: "1. What is Hassan's favourite school subject?",
            translation: "ما هي مادة حسن الدراسية المفضلة؟",
            answer: "His favourite subject is History.",
          ),
          _buildQuestionItem(
            id: "h2",
            question: "2. Why?",
            translation: "لماذا؟",
            answer: "Because he is interested in Yemen's past.",
          ),
          _buildQuestionItem(
            id: "h3",
            question: "3. What are his pastimes?",
            translation: "ما هي هواياته؟",
            answer: "Walking in the mountains and taking photographs of animals.",
          ),
          _buildQuestionItem(
            id: "h4",
            question: "4. Which animals can you see every day in Yemen?",
            translation: "ما هي الحيوانات التي تراها كل يوم في اليمن؟",
            answer: "Foxes, hares, and gazelles.",
          ),
          _buildQuestionItem(
            id: "h5",
            question: "5. Are there any ibex in Yemen?",
            translation: "هل يوجد وعل (Ibex) في اليمن؟",
            answer: "No, he does not think there are any left.",
          ),
          _buildQuestionItem(
            id: "h6",
            question: "6. What does Hassan want to do?",
            translation: "ماذا يريد حسن أن يفعل؟",
            answer: "He wants to take a photograph of an ibex.",
          ),

          const Divider(height: 40, thickness: 2),

          // --- Section 2.13 B: Laila's Text ---
          _buildSectionHeader("2.13 B: Laila's Story"),
          _buildQuestionItem(
            id: "l1",
            question: "1. What are Laila's favourite school subjects?",
            translation: "ما هي مواد ليلى الدراسية المفضلة؟",
            answer: "Her favourite subjects are Physics and Chemistry.",
          ),
          _buildQuestionItem(
            id: "l2",
            question: "2. What is she interested in?",
            translation: "بماذا هي مهتمة؟",
            answer: "She is interested in helping people.",
          ),
          _buildQuestionItem(
            id: "l3",
            question: "3. What does she like doing?",
            translation: "ماذا تحب أن تفعل؟",
            answer: "She likes visiting patients in the hospital.",
          ),
          _buildQuestionItem(
            id: "l4",
            question: "4. Where will she have to go when she leaves school?",
            translation: "إلى أين يجب أن تذهب بعد المدرسة؟",
            answer: "She will have to go to university.",
          ),

          const Divider(height: 40, thickness: 2),

          // --- Section D: Writing about yourself ---
          _buildSectionHeader("D: About Yourself"),
          _buildQuestionItem(
            id: "d_writing",
            question: "Use your answers to write a paragraph about yourself.",
            translation: "استخدم إجاباتك لكتابة فقرة عن نفسك.",
            answer: "My favourite school subjects are English and Computer Science. "
                "I am very interested in technology and how mobile applications work. "
                "In my free time, I like reading books and practicing programming to improve my skills. "
                "When I leave school, I am going to study Software Engineering at university. "
                "I want to help my country by developing useful apps for students to make learning easier and more fun.\n\n"
                "ترجمة الفقرة:\n"
                "موادي الدراسية المفضلة هي اللغة الإنجليزية وعلوم الكمبيوتر. أنا مهتم جداً بالتكنولوجيا وكيفية عمل تطبيقات الهاتف المحمول. "
                "في وقت فراغي، أحب قراءة الكتب وممارسة البرمجة لتحسين مهاراتي. عندما أغادر المدرسة، سأقوم بدراسة هندسة البرمجيات في الجامعة. "
                "أريد مساعدة بلدي من خلال تطوير تطبيقات مفيدة للطلاب لجعل التعلم أسهل وأكثر متعة.",
          ),

          const SizedBox(height: 20),
          _buildInstructionNote(),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.teal[900]),
          ),
          Container(
            height: 3,
            width: 40,
            margin: const EdgeInsets.only(top: 5),
            decoration: BoxDecoration(color: Colors.teal[800], borderRadius: BorderRadius.circular(2)),
          ),
        ],
      ),
    );
  }

  Widget _buildQuestionItem({
    required String id,
    required String question,
    required String translation,
    required String answer,
  }) {
    bool isSolved = _showSolution[id] ?? false;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8, offset: const Offset(0, 3))
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(15),
        child: InkWell(
          onTap: () {
            setState(() {
              _showSolution[id] = !isSolved;
            });
            // نطق السؤال ثم الإجابة
            _speak("$question... The answer is: $answer");
          },
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        question,
                        style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.black87),
                      ),
                    ),
                    Icon(Icons.record_voice_over, color: Colors.teal[300], size: 20),
                  ],
                ),
                Text(
                  translation,
                  style: TextStyle(fontSize: 12, color: Colors.grey[500], fontStyle: FontStyle.italic),
                ),
                if (isSolved) ...[
                  const Divider(height: 20),
                  Text(
                    answer,
                    style: const TextStyle(
                      fontSize: 16, 
                      fontWeight: FontWeight.bold, 
                      color: Colors.red,
                      height: 1.5, 
                    ),
                  ),
                ] else ...[
                  const SizedBox(height: 10),
                  Text("Click to see answer & listen", style: TextStyle(color: Colors.teal[200], fontSize: 12)),
                ]
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInstructionNote() {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.blue[50],
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.blue.withOpacity(0.2)),
      ),
      child: const Row(
        children: [
          Icon(Icons.headphones, color: Colors.blue),
          SizedBox(width: 12),
          Expanded(
            child: Text(
              "انقر على أي سؤال لإظهار الحل وسماع النطق الإنجليزي الصحيح للفقرة كاملة.",
              style: TextStyle(fontSize: 13, color: Color(0xFF0D47A1), fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}