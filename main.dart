import 'package:flutter/material.dart';

void main() => runApp(const QuranToAllApp());

const appGreen = Color(0xFF176B52);
const languages = [
  'العربية — Arabic', 'English', 'தமிழ் — Tamil', 'हिन्दी — Hindi',
  'Français — French', 'Español — Spanish', 'Deutsch — German',
  'Português — Portuguese', 'Русский — Russian', '中文 — Chinese',
  '日本語 — Japanese', '한국어 — Korean', 'Italiano — Italian',
  'Nederlands — Dutch', 'اردو — Urdu', 'বাংলা — Bengali',
  'മലയാളം — Malayalam', 'తెలుగు — Telugu', 'ಕನ್ನಡ — Kannada',
  'فارسی — Persian', 'Türkçe — Turkish', 'Bahasa Indonesia',
  'Bahasa Melayu', 'Kiswahili — Swahili', 'Soomaali — Somali',
  'پښتو — Pashto', 'Hausa', 'Kurdî — Kurdish', 'ไทย — Thai',
  'ਪੰਜਾਬੀ — Punjabi',
];

class QuranToAllApp extends StatelessWidget {
  const QuranToAllApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Quran to All',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: appGreen),
        scaffoldBackgroundColor: const Color(0xFFF7F8F4),
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFF7F8F4),
          foregroundColor: Color(0xFF173D32),
        ),
      ),
      home: const LanguageScreen(),
    );
  }
}

class LanguageScreen extends StatefulWidget {
  const LanguageScreen({super.key});
  @override
  State<LanguageScreen> createState() => _LanguageScreenState();
}

class _LanguageScreenState extends State<LanguageScreen> {
  String selected = 'English';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Spacer(),
              const Center(
                child: CircleAvatar(
                  radius: 42,
                  backgroundColor: appGreen,
                  child: Icon(Icons.menu_book_rounded, color: Colors.white, size: 42),
                ),
              ),
              const SizedBox(height: 22),
              const Center(child: Text('Quran to All',
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: appGreen))),
              const Center(child: Text('Bringing the Quran closer to everyone, everywhere.',
                textAlign: TextAlign.center, style: TextStyle(color: Colors.black54))),
              const SizedBox(height: 36),
              const Text('Choose your language',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              Expanded(
                child: DropdownButtonFormField<String>(
                  value: selected,
                  isExpanded: true,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    filled: true,
                    fillColor: Colors.white,
                  ),
                  items: languages.map((l) => DropdownMenuItem(value: l, child: Text(l))).toList(),
                  onChanged: (v) => setState(() => selected = v ?? 'English'),
                ),
              ),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  style: FilledButton.styleFrom(backgroundColor: appGreen, padding: const EdgeInsets.all(16)),
                  onPressed: () => Navigator.pushReplacement(context,
                    MaterialPageRoute(builder: (_) => HomeScreen(language: selected))),
                  child: const Text('Continue'),
                ),
              ),
              const SizedBox(height: 12),
              const Center(child: Text('Free Quran reading and learning',
                style: TextStyle(color: Colors.black54))),
            ],
          ),
        ),
      ),
    );
  }
}

class HomeScreen extends StatelessWidget {
  final String language;
  const HomeScreen({super.key, required this.language});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Quran to All', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [IconButton(onPressed: () => Navigator.push(context,
          MaterialPageRoute(builder: (_) => const LanguageScreen())),
          icon: const Icon(Icons.language), tooltip: 'Language')],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: appGreen, borderRadius: BorderRadius.circular(22)),
            child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('السلام عليكم', style: TextStyle(color: Colors.white, fontSize: 27)),
              SizedBox(height: 8),
              Text('Welcome to Quran to All', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
              SizedBox(height: 6),
              Text('Build a daily connection with the Quran.', style: TextStyle(color: Colors.white70)),
            ]),
          ),
          const SizedBox(height: 20),
          const Text('Your daily journey', style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Card(child: ListTile(
            leading: const Icon(Icons.flag_outlined, color: appGreen),
            title: const Text('Daily reading goal'),
            subtitle: const Text('Set a personal Quran reading target'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => _showInfo(context, 'Daily goals', 'Daily targets, reminders and streak tracking will be added in the next development stage.'),
          )),
          const SizedBox(height: 18),
          const Text('Learn and read', style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          _FeatureCard(icon: Icons.menu_book, title: 'Read the Quran',
            subtitle: 'Surahs, Juz, translation and bookmarks',
            onTap: () => _showInfo(context, 'Quran reader', 'The reader will use a verified Quran text source and reviewed translations. These must be integrated and checked before release.')),
          _FeatureCard(icon: Icons.school_outlined, title: 'Tajweed Academy',
            subtitle: 'Learn pronunciation and Tajweed rules step by step',
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const TajweedScreen()))),
          _FeatureCard(icon: Icons.headphones, title: 'Listen and practise',
            subtitle: 'Recitation, repetition and pronunciation practice',
            onTap: () => _showInfo(context, 'Audio learning', 'Licensed recitation audio and repeat controls are planned for the audio module.')),
          _FeatureCard(icon: Icons.quiz_outlined, title: 'Quizzes and progress',
            subtitle: 'Test your knowledge and follow your learning',
            onTap: () => _showInfo(context, 'Practice', 'Quizzes, lesson completion and progress tracking are planned for a later stage.')),
          const SizedBox(height: 18),
          Text('Selected language: $language', style: const TextStyle(color: Colors.black54)),
          const SizedBox(height: 24),
          const Text('Quran text and learning content will be reviewed by qualified scholars before public release.',
            style: TextStyle(fontSize: 12, color: Colors.black54)),
        ],
      ),
    );
  }
}

class _FeatureCard extends StatelessWidget {
  final IconData icon;
  final String title, subtitle;
  final VoidCallback onTap;
  const _FeatureCard({required this.icon, required this.title, required this.subtitle, required this.onTap});
  @override
  Widget build(BuildContext context) => Card(
    child: ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      leading: CircleAvatar(backgroundColor: const Color(0xFFE4F0EA),
        child: Icon(icon, color: appGreen)),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    ),
  );
}

class TajweedScreen extends StatelessWidget {
  const TajweedScreen({super.key});
  static const topics = [
    ('Makharij al-Huroof', 'Articulation points of Arabic letters'),
    ('Sifaat al-Huroof', 'Characteristics of Arabic letters'),
    ('Noon Sakinah and Tanween', 'Izhar, Idgham, Iqlab and Ikhfa'),
    ('Meem Sakinah', 'Izhar Shafawi, Ikhfa Shafawi and Idgham Shafawi'),
    ('Qalqalah', 'The echoing quality of selected letters'),
    ('Madd', 'Rules and lengths of elongation'),
    ('Ghunnah', 'Nasalisation and its application'),
    ('Laam and Raa', 'Rules of heavy and light pronunciation'),
    ('Waqf and Ibtida', 'Stopping and starting while reciting'),
  ];

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Tajweed Academy')),
    body: ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('Learn step by step', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        const Text('A structured learning syllabus. Each lesson needs scholar-reviewed explanations, Quranic examples and audio before publication.'),
        const SizedBox(height: 16),
        ...topics.map((t) => Card(child: ListTile(
          leading: const Icon(Icons.menu_book_outlined, color: appGreen),
          title: Text(t.$1, style: const TextStyle(fontWeight: FontWeight.bold)),
          subtitle: Text(t.$2),
          trailing: const Icon(Icons.lock_outline, size: 18),
        ))),
      ],
    ),
  );
}

void _showInfo(BuildContext context, String title, String message) {
  showDialog(context: context, builder: (_) => AlertDialog(
    title: Text(title),
    content: Text(message),
    actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('OK'))],
  ));
}
