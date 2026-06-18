import 'package:flutter/material.dart';
import '../services/api_service.dart';
import 'history_screen.dart';
import 'login_screen.dart';
import '../utils/session_manager.dart';

class HomeScreen extends StatefulWidget {
  final int userId;

  const HomeScreen({
    super.key,
    required this.userId,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final cropController = TextEditingController();

  final questionController = TextEditingController();

  Map<String, dynamic>? aiResponse;
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Kisaan Disha"),
        actions: [
          IconButton(
            icon: const Icon(
              Icons.history,
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => HistoryScreen(
                    userId: widget.userId,
                  ),
                ),
              );
            },
          ),
          IconButton(
            icon: const Icon(
              Icons.logout,
            ),
            onPressed: () async {
              bool? logout = await showDialog(
                context: context,
                builder: (context) {
                  return AlertDialog(
                    title: const Text(
                      "Logout",
                    ),
                    content: const Text(
                      "Are you sure you want to logout?",
                    ),
                    actions: [
                      TextButton(
                        onPressed: () {
                          Navigator.pop(
                            context,
                            false,
                          );
                        },
                        child: const Text(
                          "No",
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.pop(
                            context,
                            true,
                          );
                        },
                        child: const Text(
                          "Yes",
                        ),
                      ),
                    ],
                  );
                },
              );

              if (logout == true) {
                await SessionManager.logout();
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const LoginScreen(),
                  ),
                  (route) => false,
                );
              }
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Welcome to Kisaan Disha",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: cropController,
              decoration: const InputDecoration(
                labelText: "Crop Name",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: questionController,
              maxLines: 4,
              decoration: const InputDecoration(
                labelText: "Ask Your Question",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: isLoading
                  ? const SizedBox.shrink()
                  : ElevatedButton(
                      onPressed: () async {
                        setState(() {
                          isLoading = true;
                        });

                        final response = await ApiService.submitQuery(
                          widget.userId,
                          cropController.text,
                          questionController.text,
                        );

                        setState(() {
                          aiResponse = response;

                          isLoading = false;
                        });
                      },
                      child: const Text("Get AI Advice"),
                    ),
            ),
            const SizedBox(height: 30),
            if (isLoading)
              const Center(
                child: Column(
                  children: [
                    CircularProgressIndicator(),
                    SizedBox(height: 15),
                    Text(
                      "Generating AI Advice...",
                    ),
                  ],
                ),
              ),
            if (aiResponse != null)
              Card(
                elevation: 4,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Problem",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        aiResponse!["problem"] ?? "",
                      ),
                      const SizedBox(height: 15),
                      const Text(
                        "Advice",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        aiResponse!["advice"] ?? "",
                      ),
                      const SizedBox(height: 15),
                      const Text(
                        "Recommendation",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        aiResponse!["recommendation"] ?? "",
                      ),
                      const SizedBox(height: 15),
                      const Text(
                        "Severity",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        aiResponse!["severity"] ?? "",
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
