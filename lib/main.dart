import 'package:flutter/material.dart';
import 'pages/home_page.dart';
import 'pages/admin_panel.dart';
import 'pages/student_panel.dart';

void main() {
  runApp(const LectureLAN());
}

class LectureLAN extends StatelessWidget {
  const LectureLAN({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'LectureLAN',
      theme: ThemeData(useMaterial3: true, fontFamily: 'Poppins'),

      // IMPORTANT
      initialRoute: '/',

      routes: {
        '/': (context) => const HomePage(),
        '/admin': (context) => const AdminPanel(),
        '/student': (context) => const StudentPanel(),
      },
    );
  }
}
