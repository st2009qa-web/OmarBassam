import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
void main() {
  runApp(const JordanTourismApp());
}

class Landmark {
  final String name;
  final String description;
  final IconData icon;
  final String imagePath; // مكان مخصص لمسار الصورة في جهازك

  Landmark({
    required this.name,
    required this.description,
    required this.icon,
    required this.imagePath,
  });
}

class JordanTourismApp extends StatelessWidget {
  const JordanTourismApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'سياحة الأردن',
      locale: const Locale('ar', 'JO'),
      theme: ThemeData(
        primarySwatch: Colors.red,
        fontFamily: 'Arial',
        useMaterial3: true,
      ),
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  HomePage({super.key});

  // هنا أضفت لك المسارات.. قم بتغيير أسماء الملفات لتطابق صورك
  final List<Landmark> landmarks = [
    Landmark(
      name: 'البتراء (المدينة الوردية)',
      description:
          'تعتبر البتراء رمزاً للأردن، وهي مدينة كاملة نحتها الأنباط في الصخر الوردي قبل أكثر من 2000 عام.',
      icon: Icons.terrain,
      imagePath: 'assets/images/petra.png', // المسار الأول
    ),
    Landmark(
      name: 'قلعة عجلون',
      description:
          'شُيّدت القلعة عام 580هـ/1184م على يد القائد عز الدين أسامة، أحد قادة صلاح الدين الأيوبي.',
      icon: Icons.castle,
      imagePath: 'assets/images/Ajloun Castle.png', // المسار الثاني
    ),
    Landmark(
      name: 'المدرج الروماني',
      description:
          'يقع في قلب العاصمة عمان، ويعود لتاريخ القرن الثاني ميلادي في العصر الروماني.',
      icon: Icons.theaters,
      imagePath: 'assets/images/Roman Theater.png', // المسار الثالث
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('اكتشف الأردن'),
        centerTitle: true,
        elevation: 2,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const VideoPlayerWidget(),

            const Padding(
              padding: EdgeInsets.symmetric(vertical: 15),
              child: Text(
                "قائمة المعالم السياحية",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
            ),

            ...landmarks.map(
              (landmark) => Card(
                margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                elevation: 3,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.all(8),
                  // عرض صورة مصغرة في القائمة
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.asset(
                      landmark.imagePath,
                      width: 60,
                      height: 60,
                      fit: BoxFit.cover,
                      // إذا لم يجد الصورة سيظهر أيقونة بديلة لكي لا يتوقف التطبيق
                      errorBuilder: (context, error, stackTrace) =>
                          Icon(landmark.icon, size: 40, color: Colors.red),
                    ),
                  ),
                  title: Text(
                    landmark.name,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: const Text('انقر لمعرفة المزيد...'),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => DetailsPage(landmark: landmark),
                      ),
                    );
                  },
                ),
              ),
            ),

            const SizedBox(height: 30),

            ElevatedButton.icon(
              icon: const Icon(Icons.quiz),
              label: const Text('ابدأ الاختبار القصير (Quiz)'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 15,
                ),
              ),
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const QuizPage()),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

class DetailsPage extends StatefulWidget {
  final Landmark landmark;
  const DetailsPage({super.key, required this.landmark});

  @override
  State<DetailsPage> createState() => _DetailsPageState();
}

class _DetailsPageState extends State<DetailsPage> {
  // متغير لتخزين عدد النجوم المختارة (التقييم)
  int _userRating = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.landmark.name)),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // عرض الصورة
            SizedBox(
              height: 250,
              width: double.infinity,
              child: Image.asset(
                widget.landmark.imagePath,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  color: Colors.red.shade50,
                  child: Icon(
                    widget.landmark.icon,
                    size: 120,
                    color: Colors.red.shade200,
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(25.0),
              child: Text(
                widget.landmark.description,
                textAlign: TextAlign.justify,
                style: const TextStyle(
                  fontSize: 18,
                  height: 1.6,
                  color: Colors.black87,
                ),
              ),
            ),
            const Divider(indent: 30, endIndent: 30),
            const Text(
              "ما هو تقييمك لهذا المعلم؟",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 10),

            // صف النجوم التفاعلي
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(5, (index) {
                return IconButton(
                  // إذا كان رقم النجمة الحالي أقل من أو يساوي التقييم، اجعلها ممتلئة
                  icon: Icon(
                    index < _userRating ? Icons.star : Icons.star_border,
                    color: Colors.amber,
                    size: 40,
                  ),
                  onPressed: () {
                    // تحديث الحالة عند الضغط
                    setState(() {
                      _userRating = index + 1;
                    });

                    // إظهار رسالة شكر سريعة
                    ScaffoldMessenger.of(context).hideCurrentSnackBar();
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('شكراً لتقييمك: $_userRating نجوم!'),
                        duration: const Duration(seconds: 1),
                        backgroundColor: Colors.green,
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                  },
                );
              }),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
   

// ويدجت الفيديو والـ Quiz تبقى كما هي...
class VideoPlayerWidget extends StatefulWidget {
  const VideoPlayerWidget({super.key});
  @override
  State<VideoPlayerWidget> createState() => _VideoPlayerWidgetState();
}

class _VideoPlayerWidgetState extends State<VideoPlayerWidget> {
  late VideoPlayerController _controller;
  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.asset('assets/images/videoplayback.mp4')
      ..initialize().then((_) {
        setState(() {});
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 220,
      width: double.infinity,
      margin: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(20),
      ),
      child: _controller.value.isInitialized
          ? Stack(
              alignment: Alignment.center,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: AspectRatio(
                    aspectRatio: _controller.value.aspectRatio,
                    child: VideoPlayer(_controller),
                  ),
                ),
                IconButton(
                  icon: Icon(
                    _controller.value.isPlaying
                        ? Icons.pause_circle
                        : Icons.play_circle,
                    size: 60,
                    color: Colors.white70,
                  ),
                  onPressed: () => setState(
                    () => _controller.value.isPlaying
                        ? _controller.pause()
                        : _controller.play(),
                  ),
                ),
              ],
            )
          : const Center(child: CircularProgressIndicator()),
    );
  }
}

class QuizPage extends StatefulWidget {
  const QuizPage({super.key});
  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  int score = 0;
  int currentQuestion = 0;
  
  // 1. تعريف مشغل الصوت
  final AudioPlayer _audioPlayer = AudioPlayer(); 

  // 2. دالة تشغيل الصوت التجريبي (Placeholder)
  // يمكنك استبدال الرابط بملفك الأصلي لاحقاً
  void _playSuccessSound() async {
    try {
      // قمنا بتغيير المصدر هنا إلى AssetSource
      // ملاحظة: المسار يبدأ من داخل مجلد assets/ مباشرة
      await _audioPlayer.play(AssetSource('sounds/success.mp3')); 
    } catch (e) {
      debugPrint("خطأ في تشغيل الصوت: $e");
    }
  }

  @override
  void dispose() {
    // 3. تنظيف المشغل عند الخروج من الصفحة
    _audioPlayer.dispose(); 
    super.dispose();
  }

  final List<Map<String, dynamic>> questions = [
    {'q': 'في أي محافظة تقع البتراء؟', 'a': ['معان', 'عمان', 'العقبة'], 'correct': 0},
    {'q': 'ما هو لون صخور البتراء المشهور؟', 'a': ['أبيض', 'وردي', 'أسود'], 'correct': 1},
    {'q': 'أين يقع البحر الميت؟', 'a': ['شمال الأردن', 'وادي الأردن', 'الصحراء الشرقية'], 'correct': 1},
    {'q': 'ما هي عاصمة الأردن؟', 'a': ['إربد', 'العقبة', 'عمان'], 'correct': 2},
    {'q': 'أين تقع قلعة عجلون؟', 'a': ['عجلون', 'الكرك', 'جرش'], 'correct': 0},
  ];

  void checkAnswer(int index) {
    if (index == questions[currentQuestion]['correct']) score++;
    
    if (currentQuestion < questions.length - 1) {
      setState(() => currentQuestion++);
    } else {
      // 3. استدعاء دالة تشغيل صوت النجاح عند النهاية
      _playSuccessSound(); 

      showDialog(
        context: context,
        barrierDismissible: false, // يمنع إغلاق النافذة بالضغط خارجها
        builder: (ctx) => AlertDialog(
          title: const Text("نهاية الاختبار"),
          content: Text("نتيجتك هي: $score من ${questions.length}"),
          actions: [
            TextButton(
              onPressed: () {
                _audioPlayer.stop(); 
                Navigator.pop(ctx);
                Navigator.pop(context);
              },
              child: const Text("حسناً"),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('اختبر معلوماتك')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            LinearProgressIndicator(value: (currentQuestion + 1) / questions.length),
            const SizedBox(height: 30),
            Text(questions[currentQuestion]['q'], style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 30),
            ...List.generate(3, (i) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: ElevatedButton(
                onPressed: () => checkAnswer(i),
                child: Text(questions[currentQuestion]['a'][i]),
              ),
            )),
          ],
        ),
      ),
    );
  }
}
