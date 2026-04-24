import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class Vocablary5Swim extends StatefulWidget {
  const Vocablary5Swim({super.key});

  @override
  State<Vocablary5Swim> createState() => _Vocablary5SwimState();
}

class _Vocablary5SwimState extends State<Vocablary5Swim> {
  final FlutterTts _tts = FlutterTts();

  final List<Map<String, String>> _activities = [
    {"en": "Swim", "ar": "يسبح", "emoji": "🏊‍♂️"},
    {"en": "Walk", "ar": "يمشي", "emoji": "🚶‍♂️"},
    {"en": "Hop", "ar": "يقفز (قدم واحدة)", "emoji": "🦘"},
    {"en": "Jump", "ar": "يقفز", "emoji": "🚀"},
    {"en": "Ride a bike", "ar": "يركب دراجة", "emoji": "🚴‍♂️"},
    {"en": "Climb", "ar": "يتسلق", "emoji": "🧗‍♂️"},
    {"en": "Touch my toes", "ar": "ألمس أصابع قدمي", "emoji": "🧘‍♂️"},
    {"en": "Run fast", "ar": "يجري بسرعة", "emoji": "🏃‍♂️"},
    {"en": "Play football", "ar": "يلعب كرة قدم", "emoji": "⚽"},
    {"en": "Play basketball", "ar": "يلعب كرة سلة", "emoji": "🏀"},
    {"en": "Play tennis", "ar": "يلعب تنس", "emoji": "🎾"},
    {"en": "Skip rope", "ar": "يقفز الحبل", "emoji": "🪢"},
    {"en": "Dance", "ar": "يرقص", "emoji": "💃"},
    {"en": "Fly a kite", "ar": "يطير طائرة ورقية", "emoji": "🪁"},
    {"en": "Play volleyball", "ar": "يلعب كرة طائرة", "emoji": "🏐"},
    {"en": "Skate", "ar": "يتزلج", "emoji": " skating"},
    {"en": "Kick a ball", "ar": "يركل الكرة", "emoji": "🦶"},
    {"en": "Throw a ball", "ar": "يرمي الكرة", "emoji": "☄️"},
    {"en": "Catch a ball", "ar": "يمسك الكرة", "emoji": "🧤"},
    {"en": "Exercise", "ar": "يتمرن", "emoji": "🏋️‍♂️"},
  ];

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    _tts.setLanguage("en-US");
    _tts.setSpeechRate(0.4);
    _tts.setPitch(1.0);
  }

  Future<void> _speak(String text) async {
    await _tts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F4F8),
      appBar: AppBar(
        title: const Text("Vocabulary Lab: Sports", 
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        centerTitle: true,
        backgroundColor: Colors.teal,
        elevation: 0,
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              color: Colors.teal,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
            child: const Column(
              children: [
                Icon(Icons.fitness_center, color: Colors.white, size: 50),
                SizedBox(height: 10),
                Text(
                  "Tap to Listen and Learn!",
                  style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w500),
                ),
              ],
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(15),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.1, // تم تعديله ليعطي مساحة عمودية أكبر قليلاً
              ),
              itemCount: _activities.length,
              itemBuilder: (context, index) {
                final activity = _activities[index];
                return GestureDetector(
                  onTap: () => _speak(activity['en']!),
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // الإيموجي
                        Expanded(
                          flex: 3,
                          child: Center(
                            child: Text(
                              activity['emoji']!,
                              style: const TextStyle(fontSize: 40),
                            ),
                          ),
                        ),
                        // نصوص و أيقونة الصوت محاطة بـ Flexible لتجنب الـ Overflow
                        Expanded(
                          flex: 4,
                          child: Column(
                            children: [
                              FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Text(
                                  activity['en']!,
                                  style: const TextStyle(
                                    fontSize: 17,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.teal,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 2),
                              FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Text(
                                  activity['ar']!,
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: Colors.grey.shade600,
                                  ),
                                ),
                              ),
                              const Spacer(),
                              const Icon(Icons.volume_up, color: Colors.teal, size: 18),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}