import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController adminPasswordController = TextEditingController();

  void adminLogin() {
    if (adminPasswordController.text == "Admin123") {
      Navigator.pushNamed(context, "/admin");
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Invalid Admin Password")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset("assets/images/logo.png", height: 90),
              const SizedBox(height: 12),
              const Text(
                "LectureLAN",
                style: TextStyle(
                  fontFamily: "Poppins",
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 40),

              ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(context, "/student");
                },
                child: const Text("Student Login"),
              ),

              const SizedBox(height: 20),

              TextField(
                controller: adminPasswordController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: "Admin Password",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 10),

              ElevatedButton(
                onPressed: adminLogin,
                child: const Text("Admin Login"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
