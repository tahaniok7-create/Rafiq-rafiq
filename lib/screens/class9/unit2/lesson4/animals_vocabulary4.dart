import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class AnimalsVocabulary4 extends StatefulWidget {
  const AnimalsVocabulary4({super.key});

  @override
  State<AnimalsVocabulary4> createState() => _AnimalsVocabulary4State();
}

class _AnimalsVocabulary4State extends State<AnimalsVocabulary4> {
  final FlutterTts flutterTts = FlutterTts();
  final Color primaryColor = const Color(0xFF2E7D32);
  
  String? _activeId;
  int _currentWordIndex = -1; 

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    flutterTts.setLanguage("en-US");
    flutterTts.setSpeechRate(0.38);

    flutterTts.setProgressHandler((String text, int start, int end, String word) {
      setState(() {
        _currentWordIndex = _calculateWordIndex(text, start);
      });
    });

    flutterTts.setCompletionHandler(() {
      _stopCurrentTts();
    });

    flutterTts.setErrorHandler((msg) {
      _stopCurrentTts();
    });
  }

  int _calculateWordIndex(String text, int startOffset) {
    if (startOffset == 0) return 0;
    String subText = text.substring(0, startOffset);
    return subText.trim().split(RegExp(r'\s+')).length;
  }

  void _stopCurrentTts() {
    setState(() {
      _activeId = null;
      _currentWordIndex = -1;
    });
  }

  Future<void> _speak(String id, String text) async {
    if (_activeId == id) {
      await flutterTts.stop();
      _stopCurrentTts();
      return;
    }

    await flutterTts.stop();
    
    setState(() {
      _activeId = id;
      _currentWordIndex = 0; 
    });
    
    await flutterTts.speak(text);
  }

  @override
  void dispose() {
    flutterTts.stop();
    super.dispose();
  }

  final List<Map<String, dynamic>> animals = [
    {
      "id": "1", "emoji": "🐍", "name": "Snake", "tr": "ثعبان",
      "desc_en": "The snake is a reptile with a very long and thin body and it has no legs to walk. Its body is completely covered with smooth scales that help it crawl easily on the ground. It usually eats small animals like mice and birds or even eggs from nests. Snakes live in many different places such as hot deserts and thick green forests.",
      "desc_ar": "الثعبان زاحف له جسم طويل ونحيف للغاية وليس له أرجل للمشي. جسمه مغطى بالكامل بحراشف ناعمة تساعده على الزحف بسهولة على الأرض. عادة ما يأكل الحيوانات الصغيرة مثل الفئران والطيور أو حتى البيض من الأعشاش. تعيش الثعابين في أماكن مختلفة كثيرة مثل الصحاري الحارة والغابات الخضراء الكثيفة.",
    },
    {
      "id": "2", "emoji": "🦉", "name": "Owl", "tr": "بومة",
      "desc_en": "The owl is a famous bird that has very large eyes and a sharp beak for hunting. Its body is covered with soft feathers that allow it to fly silently during the night. It likes to eat small insects and mice that it finds while flying in the dark sky. Most owls live in high trees or inside old abandoned buildings far from people.",
      "desc_ar": "البومة طائر مشهور له عينان كبيرتان جداً ومنقار حاد للصيد. جسمها مغطى بريش ناعم يسمح لها بالطيران بصمت خلال الليل. تحب أكل الحشرات الصغيرة والفئران التي تجدها أثناء الطيران في السماء المظلمة. تعيش معظم البوم في الأشجار العالية أو داخل المباني القديمة المهجورة بعيداً عن الناس.",
    },
    {
      "id": "3", "emoji": "🦇", "name": "Bat", "tr": "خفاش",
      "desc_en": "The bat is a unique mammal that has strong wings made of skin and a small body. Its skin is covered with short fur and it is the only mammal that can truly fly. It usually eats various fruits or small insects that fly around during the evening time. Bats love to live in dark and quiet places like deep caves or under big bridges.",
      "desc_ar": "الخفاش هو ثديي فريد له أجنحة قوية مصنوعة من الجلد وجسم صغير. جلده مغطى بفراء قصير وهو الثديي الوحيد الذي يمكنه الطيران حقاً. عادة ما يأكل فواكه متنوعة أو حشرات صغيرة تطير خلال وقت المساء. تحب الخفافيش العيش في الأماكن المظلمة والهادئة مثل الكهوف العميقة أو تحت الجسور الكبيرة.",
    },
    {
      "id": "4", "emoji": "🦌", "name": "Deer", "tr": "غزال",
      "desc_en": "The deer is a very graceful animal with long thin legs and beautiful branching antlers. Its body is covered with short brown fur that helps it hide between the trees. It is an herbivore so it only eats green grass, fresh leaves, and some small plants. Deer usually live in wide grassy plains or deep inside the peaceful green forests.",
      "desc_ar": "الغزال حيوان رشيق للغاية وله أرجل طويلة ونحيفة وقرون متفرعة جميلة. جسمه مغطى بفراء بني قصير يساعده على الاختباء بين الأشجار. هو من آكلات الأعشاب لذا فهو يأكل فقط العشب الأخضر والأوراق الطازجة وبعض النباتات الصغيرة. يعيش الغزال عادة في السهول العشبية الواسعة أو في أعماق الغابات الخضراء الهادئة.",
    },
    {
      "id": "5", "emoji": "🐺", "name": "Wolf", "tr": "ذئب",
      "desc_en": "The wolf is a wild animal that looks like a large dog with very sharp teeth. Its body is covered with thick grey or white fur to stay warm in cold weather. It is a very clever hunter that eats meat and hunts in groups called packs. Wolves love to live in cold mountains or thick forests far away from human cities.",
      "desc_ar": "الذئب حيوان بري يشبه كلباً كبيراً وله أسنان حادة جداً. جسمه مغطى بفراء رمادي أو أبيض كثيف ليبقى دافئاً في الطقس البارد. هو صياد ماهر جداً يأكل اللحم ويصطاد في مجموعات تسمى قطعاناً. تحب الذئاب العيش في الجبال الباردة أو الغابات الكثيفة بعيداً عن مدن البشر.",
    },
    {
      "id": "6", "emoji": "🦍", "name": "Gorilla", "tr": "غوريلا",
      "desc_en": "The gorilla is a very large and powerful ape with big muscles and strong arms. Its body is covered with thick black hair and it has a very wide chest. It mainly eats plants, bamboo shoots, and different types of forest fruits throughout the day. Gorillas usually live in family groups in the rainy tropical jungles and high mountains.",
      "desc_ar": "الغوريلا هي قرد كبير جداً وقوي ولها عضلات كبيرة وأذرع قوية. جسمها مغطى بشعر أسود كثيف ولها صدر واسع جداً. تأكل بشكل أساسي النباتات وبراعم الخيزران وأنواعاً مختلفة من فواكه الغابة طوال اليوم. تعيش الغوريلا عادة في مجموعات عائلية في الغابات الاستوائية المطيرة والجبال العالية.",
    },
    {
      "id": "7", "emoji": "🐈", "name": "Cat", "tr": "قطة",
      "desc_en": "The cat is a small and lovely animal that people keep as a pet at home. Its body is covered with very soft fur and it has sharp claws for climbing. It likes to eat fish, meat, and drink milk, but it also eats special cat food. Cats can live comfortably in houses with people or outside in the streets and gardens.",
      "desc_ar": "القطة حيوان صغير وجميل يربيه الناس كحيوان أليف في المنزل. جسمها مغطى بفراء ناعم جداً ولها مخالب حادة للتسلق. تحب أكل السمك واللحوم وشرب الحليب، لكنها تأكل أيضاً طعام القطط الخاص. يمكن للقطط أن تعيش براحة في المنازل مع الناس أو في الخارج في الشوارع والحدائق.",
    },
    {
      "id": "8", "emoji": "🦩", "name": "Ostrich", "tr": "نعامة",
      "desc_en": "The ostrich is the largest bird in the world with a very long neck and legs. Its big body is covered with black and white feathers but it cannot fly at all. It uses its strong legs to run very fast and it eats seeds, plants, and insects. Ostriches live in the hot dry deserts and wide open plains of Africa.",
      "desc_ar": "النعامة هي أكبر طائر في العالم ولها رقبة وأرجل طويلة جداً. جسمها الكبير مغطى بريش أسود وأبيض لكنها لا تستطيع الطيران على الإطلاق. تستخدم أرجلها القوية للجري بسرعة كبيرة وتأكل البذور والنباتات والحشرات. تعيش النعام في الصحاري الحارة الجافة والسهول الواسعة المفتوحة في أفريقيا.",
    },
    {
      "id": "9", "emoji": "🦆", "name": "Duck", "tr": "بطة",
      "desc_en": "The duck is a water bird that has a flat orange beak and webbed feet. Its body is covered with waterproof feathers that keep it dry while swimming in water. It likes to eat small insects, underwater plants, and tiny fish found in the mud. Ducks usually live near lakes, small ponds, or on farms where there is plenty of water.",
      "desc_ar": "البطة هي طائر مائي لها منقار برتقالي مسطح وأقدام مكففة. جسمها مغطى بريش مقاوم للماء يبقيها جافة أثناء السباحة في الماء. تحب أكل الحشرات الصغيرة والنباتات المائية والأسماك الصغيرة الموجودة في الطين. تعيش البط عادة بالقرب من البحيرات أو البرك الصغيرة أو في المزارع حيث يتوفر الكثير من الماء.",
    },
    {
      "id": "10", "emoji": "🐅", "name": "Tiger", "tr": "نمر",
      "desc_en": "The tiger is a very strong wild cat with a large body and powerful legs. Its body is covered with beautiful orange fur that has many black stripes on it. It is a meat eater that hunts other animals to survive in the wild jungle. Tigers live in thick tropical forests and can also swim very well in the rivers.",
      "desc_ar": "النمر قط بري قوي جداً له جسم كبير وأرجل قوية. جسمه مغطى بفراء برتقالي جميل عليه الكثير من الخطوط السوداء. هو آكل للحوم يصطاد الحيوانات الأخرى للبقاء على قيد الحياة في الغابة البرية. تعيش النمور في الغابات الاستوائية الكثيفة ويمكنها أيضاً السباحة بشكل جيد جداً في الأنهار.",
    },
    {
      "id": "11", "emoji": "🦒", "name": "Giraffe", "tr": "زرافة",
      "desc_en": "The giraffe is the tallest animal on earth with a very long neck and legs. Its body is covered with spotted fur that looks like brown patches on a yellow skin. It uses its long tongue to eat leaves from the tops of high acacia trees. Giraffes live in the hot savannas where they can see danger from far away.",
      "desc_ar": "الزرافة هي أطول حيوان على الأرض ولها رقبة وأرجل طويلة جداً. جسمها مغطى بفراء منقط يشبه بقعاً بنية على جلد أصفر. تستخدم لسانها الطويل لأكل الأوراق من قمم أشجار الأكاسيا العالية. تعيش الزرافات في السافانا الحارة حيث يمكنها رؤية الخطر من مسافة بعيدة.",
    },
    {
      "id": "12", "emoji": "🐘", "name": "Elephant", "tr": "فيل",
      "desc_en": "The elephant is a huge land animal with very big ears and a long trunk. Its body is covered with thick grey skin that has almost no hair on it. It uses its trunk to breathe, drink water, and pull leaves from big green trees. Elephants live in the forests and grasslands of Africa and Asia in large families.",
      "desc_ar": "الفيل حيوان بري ضخم له أذنان كبيرتان جداً وخرطوم طويل. جسمه مغطى بجلد رمادي سميك ليس عليه شعر تقريباً. يستخدم خرطومه للتنفس وشرب الماء وقطف الأوراق من الأشجار الخضراء الكبيرة. تعيش الفيلة في الغابات والمراعي في أفريقيا وآسيا في عائلات كبيرة.",
    },
    {
      "id": "13", "emoji": "🦁", "name": "Lion", "tr": "أسد",
      "desc_en": "The lion is known as the king of the jungle because it has a very strong mane. Its powerful body is covered with short golden fur and it has a very loud roar. It is a carnivore which means it eats meat from other animals like zebras and deer. Lions usually live in big groups in the wide open grasslands and savannas of Africa.",
      "desc_ar": "يُعرف الأسد بملك الغابة لأن له شعراً كثيفاً وقوياً حول رقبته. جسمه القوي مغطى بفراء ذهبي قصير وله زئير عالٍ جداً. هو من آكلات اللحوم مما يعني أنه يأكل اللحم من حيوانات أخرى مثل الحمار الوحشي والغزلان. تعيش الأسود عادة في مجموعات كبيرة في المراعي المفتوحة والسبانا في أفريقيا.",
    },
    {
      "id": "14", "emoji": "🐒", "name": "Monkey", "tr": "قرد",
      "desc_en": "The monkey is a very clever and active animal with a long tail for balancing. Its body is covered with brown or black hair and it has hands like humans. It loves to eat bananas, different fruits, seeds, and sometimes small insects from trees. Monkeys spend most of their time living and playing in high trees in the jungle.",
      "desc_ar": "القرد حيوان ذكي ونشيط للغاية وله ذيل طويل للتوازن. جسمه مغطى بشعر بني أو أسود وله أيدٍ تشبه أيدي البشر. يحب أكل الموز والفواكه المختلفة والبذور وأحياناً الحشرات الصغيرة من الأشجار. تقضي القرود معظم وقتها في العيش واللعب في الأشجار العالية في الغابة.",
    },
    {
      "id": "15", "emoji": "🐪", "name": "Camel", "tr": "جمل",
      "desc_en": "The camel is called the ship of the desert because it can walk for a long time. Its body is covered with thick hair and it has a hump to store fat. It eats dry desert plants, thorny bushes, and can live without water for many days. Camels live in the hot and sandy deserts where the weather is very dry.",
      "desc_ar": "يسمى الجمل سفينة الصحراء لأنه يستطيع المشي لفترة طويلة. جسمه مغطى بشعر كثيف وله سنام لتخزين الدهون. يأكل نباتات الصحراء الجافة والشجيرات الشائكة ويمكنه العيش بدون ماء لعدة أيام. تعيش الجمال في الصحاري الحارة والرملية حيث يكون الطقس جافاً جداً.",
    },
    {
      "id": "16", "emoji": "🐊", "name": "Crocodile", "tr": "تمساح",
      "desc_en": "The crocodile is a large reptile with a very long tail and very powerful jaws. Its body is covered with hard and thick scales that protect it like a strong armor. It is a meat eater that hides in the water to catch fish and other animals. Crocodiles live in the warm rivers, lakes, and sometimes in the salty water of swamps.",
      "desc_ar": "التمساح زاحف كبير له ذيل طويل جداً وفكوك قوية للغاية. جسمه مغطى بحراشف صلبة وسميكة تحميه مثل الدرع القوي. هو آكل للحوم يختبئ في الماء ليصطاد الأسماك والحيوانات الأخرى. تعيش التماسيح في الأنهار والبحيرات الدافئة وأحياناً في المياه المالحة للمستنقعات.",
    },
    {
      "id": "17", "emoji": "🪿", "name": "Goose", "tr": "وزة",
      "desc_en": "The goose is a large water bird that looks like a big duck with a long neck. Its body is covered with many white or grey feathers and it has an orange beak. It likes to eat green grass, seeds, and some aquatic plants from the water. Geese can live on farms with people or near lakes and ponds in the wild.",
      "desc_ar": "الوزة طائر مائي كبير تشبه بطة كبيرة ولها رقبة طويلة. جسمها مغطى بالكثير من الريش الأبيض أو الرمادي ولها منقار برتقالي. تحب أكل العشب الأخضر والبذور وبعض النباتات المائية من الماء. يمكن أن تعيش الأوز في المزارع مع الناس أو بالقرب من البحيرات والبرك في البرية.",
    },
    {
      "id": "18", "emoji": "🦅", "name": "Falcon", "tr": "صقر",
      "desc_en": "The falcon is a very fast bird of prey with very sharp eyes and strong wings. Its body is covered with feathers and it has sharp claws called talons to catch food. It eats small animals and other birds that it finds while flying high in the sky. Falcons live on high mountain cliffs or in the wide open desert skies.",
      "desc_ar": "الصقر طائر جارح سريع جداً وله عينان حادتان جداً وأجنحة قوية. جسمه مغطى بالريش وله مخالب حادة تستخدم لمسك الطعام. يأكل الحيوانات الصغيرة والطيور الأخرى التي يجدها أثناء الطيران عالياً في السماء. تعيش الصقور على منحدرات الجبال العالية أو في سماوات الصحراء الواسعة المفتوحة.",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F8E9),
      appBar: AppBar(
        title: const Text("Animals Vocabulary", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: primaryColor,
        centerTitle: true,
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(bottom: Radius.circular(20))),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 15),
        itemCount: animals.length,
        itemBuilder: (context, index) {
          final animal = animals[index];
          bool isSectionActive = _activeId == animal['id'];

          return Card(
            margin: const EdgeInsets.only(bottom: 25),
            elevation: 6,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: () => _speak(animal['id'], animal['desc_en']),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(15),
                    color: isSectionActive ? Colors.green.withOpacity(0.1) : Colors.white,
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 35,
                          backgroundColor: primaryColor.withOpacity(0.1),
                          child: Text(animal['emoji'], style: const TextStyle(fontSize: 40)),
                        ),
                        const SizedBox(width: 15),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(animal['name'], style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: primaryColor)),
                              Text(animal['tr'], style: const TextStyle(fontSize: 18, color: Colors.grey, fontWeight: FontWeight.w600)),
                            ],
                          ),
                        ),
                        Icon(
                          isSectionActive ? Icons.stop_circle : Icons.play_circle_fill,
                          color: isSectionActive ? Colors.red : primaryColor,
                          size: 30,
                        ),
                      ],
                    ),
                  ),
                  const Divider(height: 1),
                  Padding(
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text("Description:", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.orange, fontSize: 16)),
                        const SizedBox(height: 8),
                        _buildHighlightableText(animal['desc_en'], isSectionActive),
                        const SizedBox(height: 20),
                        const Align(
                          alignment: Alignment.centerRight,
                          child: Text("الترجمة العربية:", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blueGrey, fontSize: 16)),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          animal['desc_ar'], 
                          style: const TextStyle(fontSize: 16, color: Colors.black54, height: 1.6),
                          textAlign: TextAlign.right,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildHighlightableText(String text, bool isActive) {
    List<String> words = text.split(RegExp(r'\s+'));
    return RichText(
      text: TextSpan(
        style: const TextStyle(fontSize: 17, color: Colors.black87, height: 1.6, fontFamily: 'Roboto'),
        children: List.generate(words.length, (index) {
          bool highlight = isActive && index == _currentWordIndex;
          
          return TextSpan(
            text: "${words[index]} ",
            style: TextStyle(
              backgroundColor: highlight ? Colors.yellow : Colors.transparent,
              color: highlight ? Colors.red : Colors.black87,
              fontWeight: highlight ? FontWeight.bold : FontWeight.normal,
            ),
          );
        }),
      ),
    );
  }
}