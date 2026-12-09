import 'package:flutter/material.dart';

void main() {
  runApp(const QuranToAllApp());
}

const Color appGreen = Color(0xFF176B52);

class QuranToAllApp extends StatelessWidget {
  const QuranToAllApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Quran to All',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: appGreen,
        ),
        useMaterial3: true,
      ),
      home: const LanguageScreen(),
    );
  }
}

class LanguageScreen extends StatefulWidget {
  const LanguageScreen({super.key});

  @override
  State<LanguageScreen> createState() =>
      _LanguageScreenState();
}

class _LanguageScreenState extends State<LanguageScreen> {
  String selectedLanguage = 'English';

  final List<String> languages = [
    'Arabic',
    'English',
    'Tamil',
    'Hindi',
    'Urdu',
    'Malayalam',
    'Telugu',
    'Kannada',
    'Bengali',
    'French',
    'Spanish',
    'German',
    'Portuguese',
    'Russian',
    'Chinese',
    'Japanese',
    'Korean',
    'Turkish',
    'Indonesian',
    'Malay',
    'Swahili',
    'Somali',
    'Persian',
    'Punjabi',
    'Thai',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Quran to All'),
        backgroundColor: appGreen,
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.menu_book,
                size: 90,
                color: appGreen,
              ),
              const SizedBox(height: 20),
              const Text(
                'Quran to All',
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: appGreen,
                ),
              ),
              const SizedBox(height: 15),
              const Text(
                'Bringing the Quran closer to everyone',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 30),
              DropdownButtonFormField<String>(
                value: selectedLanguage,
                isExpanded: true,
                decoration: const InputDecoration(
                  labelText: 'Select Language',
                  border: OutlineInputBorder(),
                ),
                items: languages.map((language) {
                  return DropdownMenuItem<String>(
                    value: language,
                    child: Text(language),
                  );
                }).toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      selectedLanguage = value;
                    });
                  }
                },
              ),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => HomeScreen(
                          language: selectedLanguage,
                        ),
                      ),
                    );
                  },
                  child: const Text('Continue'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class HomeScreen extends StatelessWidget {
  final String language;

  const HomeScreen({
    super.key,
    required this.language,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Quran to All'),
        backgroundColor: appGreen,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Assalamu Alaikum',
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: appGreen,
            ),
          ),
          const SizedBox(height: 10),
          Text('Selected Language: $language'),
          const SizedBox(height: 25),

          featureCard(
            context,
            'Read Quran',
            Icons.menu_book,
            'Quran reading content is coming soon.',
          ),

          featureCard(
            context,
            'Quran Translation',
            Icons.translate,
            'Verified translations are coming soon.',
          ),

          Card(
            child: ListTile(
              leading: const Icon(
                Icons.school,
                color: appGreen,
              ),
              title: const Text('Tajweed Academy'),
              subtitle: const Text(
                'Learn Quran pronunciation',
              ),
              trailing: const Icon(
                Icons.arrow_forward_ios,
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        const TajweedScreen(),
                  ),
                );
              },
            ),
          ),

          featureCard(
            context,
            'Listen Quran',
            Icons.headphones,
            'Quran recitation audio is coming soon.',
          ),

          featureCard(
            context,
            'Practice and Quiz',
            Icons.quiz,
            'Learning quizzes are coming soon.',
          ),
        ],
      ),
    );
  }

  Widget featureCard(
    BuildContext context,
    String title,
    IconData icon,
    String message,
  ) {
    return Card(
      child: ListTile(
        leading: Icon(icon, color: appGreen),
        title: Text(title),
        trailing: const Icon(
          Icons.arrow_forward_ios,
        ),
        onTap: () {
          showDialog(
            context: context,
            builder: (context) => AlertDialog(
              title: Text(title),
              content: Text(message),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text('OK'),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class TajweedScreen extends StatelessWidget {
  const TajweedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final topics = [
      'Makharij al-Huroof',
      'Sifaat al-Huroof',
      'Noon Sakinah and Tanween',
      'Meem Sakinah',
      'Qalqalah',
      'Madd',
      'Ghunnah',
      'Laam and Raa',
      'Waqf and Ibtida',
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Tajweed Academy'),
        backgroundColor: appGreen,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        itemCount: topics.length,
        itemBuilder: (context, index) {
          return Card(
            child: ListTile(
              leading: const Icon(
                Icons.menu_book,
                color: appGreen,
              ),
              title: Text(topics[index]),
              trailing: const Icon(
                Icons.arrow_forward_ios,
              ),
              onTap: () {
                ScaffoldMessenger.of(context)
                    .showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Lesson content coming soon',
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
