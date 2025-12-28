import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => SchoolProvider(),
      child: const MaktabIlovasi(),
    ),
  );
}

// --- MA'LUMOTLAR MODELI VA HOLATI ---
class SchoolProvider extends ChangeNotifier {
  // Dars jadvali
  final List<Map<String, String>> schedule = [
    {"time": "08:30", "subject": "Matematika", "room": "204-xona"},
    {"time": "09:20", "subject": "O'zbek tili", "room": "105-xona"},
    {"time": "10:10", "subject": "Informatika", "room": "Lab-1"},
  ];

  // O'quvchilar va ularning fanlar bo'yicha baholari
  final Map<String, List<int>> studentGrades = {
    "Matematika": [5, 4, 3, 5, 5, 4],
    "O'zbek tili": [4, 5, 5, 4, 3],
    "Informatika": [5, 5, 5, 4, 5],
  };

  double getAverage(String subject) {
    var grades = studentGrades[subject] ?? [];
    if (grades.isEmpty) return 0;
    return grades.reduce((a, b) => a + b) / grades.length;
  }
}

// --- ASOSIY ILOVA ---
class MaktabIlovasi extends StatelessWidget {
  const MaktabIlovasi({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.blue,
      ),
      home: const MainNavigation(),
    );
  }
}

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _selectedIndex = 0;
  final List<Widget> _screens = [
    const DashboardScreen(),
    const ScheduleScreen(),
    const GradesScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (int index) => setState(() => _selectedIndex = index),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.dashboard), label: 'Statistika'),
          NavigationDestination(icon: Icon(Icons.calendar_month), label: 'Jadval'),
          NavigationDestination(icon: Icon(Icons.bar_chart), label: 'Baholar'),
        ],
      ),
    );
  }
}

// --- 1. STATISTIKA EKRANI ---
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Maktab Statistikasi")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            _buildInfoCard("Jami o'quvchilar", "1,240 ta", Icons.people, Colors.blue),
            const SizedBox(height: 10),
            _buildInfoCard("O'rtacha o'zlashtirish", "84%", Icons.trending_up, Colors.green),
            const SizedBox(height: 10),
            _buildInfoCard("Bugungi darslar", "8 ta", Icons.menu_book, Colors.orange),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard(String title, String value, IconData icon, Color color) {
    return Card(
      child: ListTile(
        leading: CircleAvatar(backgroundColor: color.withOpacity(0.2), child: Icon(icon, color: color)),
        title: Text(title),
        trailing: Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
      ),
    );
  }
}

// --- 2. DARS JADVALI EKRANI ---
class ScheduleScreen extends StatelessWidget {
  const ScheduleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final schedule = context.watch<SchoolProvider>().schedule;
    return Scaffold(
      appBar: AppBar(title: const Text("Dars Jadvali")),
      body: ListView.builder(
        itemCount: schedule.length,
        itemBuilder: (context, index) {
          final item = schedule[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              leading: Text(item['time']!, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.blue)),
              title: Text(item['subject']!),
              subtitle: Text(item['room']!),
              trailing: const Icon(Icons.chevron_right),
            ),
          );
        },
      ),
    );
  }
}

// --- 3. BAHOLAR EKRANI ---
class GradesScreen extends StatelessWidget {
  const GradesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<SchoolProvider>();
    final subjects = provider.studentGrades.keys.toList();

    return Scaffold(
      appBar: AppBar(title: const Text("O'zlashtirish")),
      body: ListView.builder(
        itemCount: subjects.length,
        itemBuilder: (context, index) {
          final subject = subjects[index];
          final avg = provider.getAverage(subject);
          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(subject, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    Text("O'rtacha: ${avg.toStringAsFixed(1)}"),
                  ],
                ),
                const SizedBox(height: 8),
                LinearProgressIndicator(
                  value: avg / 5, // 5 ballik tizimda
                  backgroundColor: Colors.grey[200],
                  color: avg > 4 ? Colors.green : Colors.orange,
                  minHeight: 10,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}