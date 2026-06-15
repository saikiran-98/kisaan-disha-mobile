import 'dart:convert';
import 'package:flutter/material.dart';

class HistoryDetailScreen extends StatelessWidget {
  final Map<String, dynamic> query;

  const HistoryDetailScreen({
    super.key,
    required this.query,
  });

  @override
  Widget build(BuildContext context) {
    Map<String, dynamic> aiResponse = {};

    try {
      if (query["aiResponse"] != null) {
        aiResponse = jsonDecode(query["aiResponse"]);
      }
    } catch (e) {
      aiResponse = {};
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Query Details",
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Crop",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              query["cropName"] ?? "",
            ),
            const SizedBox(height: 20),
            const Text(
              "Question",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              query["question"] ?? "",
            ),
            const SizedBox(height: 20),
            const Text(
              "Problem",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              aiResponse["problem"] ?? "",
            ),
            const SizedBox(height: 20),
            const Text(
              "Advice",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              aiResponse["advice"] ?? "",
            ),
            const SizedBox(height: 20),
            const Text(
              "Recommendation",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              aiResponse["recommendation"] ?? "",
            ),
            const SizedBox(height: 20),
            const Text(
              "Severity",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              aiResponse["severity"] ?? "",
            ),
          ],
        ),
      ),
    );
  }
}
