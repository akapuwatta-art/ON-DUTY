
import 'package:flutter/material.dart';

void main() {
  runApp(const OnDutyApp());
}

class OnDutyApp extends StatelessWidget {
  const OnDutyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ON-DUTY',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF101010),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFD4AF37),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool sinhala = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'ON-DUTY',
          style: TextStyle(
            color: Color(0xFFD4AF37),
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              setState(() => sinhala = !sinhala);
            },
            child: Text(sinhala ? 'English' : 'සිංහල'),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 25),
            Text(
              sinhala ? 'සාදරයෙන් පිළිගනිමු!' : 'Welcome!',
              style: const TextStyle(
                fontSize: 27,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              sinhala
                  ? 'ඔබගේ රාජකාරි පහසුවෙන් කළමනාකරණය කරන්න.'
                  : 'Manage your duties easily.',
            ),
            const SizedBox(height: 30),
            dashboardCard(
              Icons.work_outline,
              sinhala ? 'රාජකාරි කළමනාකරණය' : 'Duty Management',
            ),
            dashboardCard(
              Icons.fact_check_outlined,
              sinhala ? 'පැමිණීමේ සටහන්' : 'Attendance',
            ),
            dashboardCard(
              Icons.person_outline,
              sinhala ? 'මගේ ගිණුම' : 'My Profile',
            ),
          ],
        ),
      ),
    );
  }

  Widget dashboardCard(IconData icon, String title) {
    return Card(
      color: const Color(0xFF202020),
      margin: const EdgeInsets.only(bottom: 15),
      child: ListTile(
        leading: Icon(
          icon,
          color: const Color(0xFFD4AF37),
          size: 30,
        ),
        title: Text(title),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      ),
    );
  }
}
