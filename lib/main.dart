import 'package:flutter/material.dart';
import 'page1.dart';
import 'page2.dart';
import 'page3.dart';

void main() {
  runApp(const GratitudeApp());
}

class GratitudeApp extends StatelessWidget {
  const GratitudeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Aesthetic Journal',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFFFE5D9),
          primary: const Color(0xFFD4A373),
          secondary: const Color(0xFFFAEDCD),
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFFEFAE0),
      ),
      home: const MainPage(),
    );
  }
}

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _currentIndex = 0;

  // Data cerita awal
  List<String> gratitudeList = [
    'Kesehatan keluarga yang terjaga.',
    'Udara pagi yang sejuk dan kopi yang nikmat.',
    'Menyelesaikan tugas UTS tepat waktu.',
  ];

  // Fungsi menambah cerita
  void addGratitude(String story) {
    setState(() {
      gratitudeList.add(story);
      _currentIndex = 1; // Otomatis pindah ke Page 2
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      MoodCheckinPage(
        onMoodSelected: (emoji, label) {
          addGratitude('Merasa $emoji $label hari ini. Penuh rasa syukur!');
        },
      ),
      GratitudeListPage(
        gratitudeList: gratitudeList,
        onAdd: (newStory) {
          setState(() {
            gratitudeList.add(newStory);
          });
        },
        onEdit: (index, newStory) {
          setState(() {
            gratitudeList[index] = newStory;
          });
        },
        onDelete: (index) {
          setState(() {
            gratitudeList.removeAt(index);
          });
        },
      ),
      const BreathingPage(),
    ];

    return Scaffold(
      body: pages[_currentIndex],
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          boxShadow: [
            BoxShadow(color: Colors.black12, blurRadius: 10, spreadRadius: 1),
          ],
        ),
        child: NavigationBar(
          selectedIndex: _currentIndex,
          backgroundColor: Colors.white,
          indicatorColor: const Color(0xFFFFE5D9),
          onDestinationSelected: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.wb_twilight_rounded),
              label: 'Mood',
            ),
            NavigationDestination(
              icon: Icon(Icons.favorite_border_rounded),
              label: 'Syukur',
            ),
            NavigationDestination(
              icon: Icon(Icons.spa_outlined),
              label: 'Rileks',
            ),
          ],
        ),
      ),
    );
  }
}
