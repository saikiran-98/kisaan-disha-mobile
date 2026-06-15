import 'package:flutter/material.dart';
import '../services/api_service.dart';
import 'history_detail_screen.dart';

class HistoryScreen extends StatefulWidget {
  final int userId;
  const HistoryScreen({
    super.key,
    required this.userId,
  });

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  List<dynamic> history = [];

  bool loading = true;

  @override
  void initState() {
    super.initState();

    loadHistory();
  }

  Future<void> loadHistory() async {
    final data = await ApiService.getHistory(widget.userId);

    setState(() {
      history = data;
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Query History",
        ),
      ),
      body: loading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : ListView.builder(
              itemCount: history.length,
              itemBuilder: (context, index) {
                final item = history[index];

                return Card(
                    margin: const EdgeInsets.all(10),
                    child: ListTile(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => HistoryDetailScreen(
                              query: item,
                            ),
                          ),
                        );
                      },
                      title: Text(
                        item["cropName"] ?? "",
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item["question"] ?? "",
                          ),
                          const SizedBox(height: 5),
                          Text(
                            item["createdAt"] ?? "",
                          ),
                        ],
                      ),
                    ));
              },
            ),
    );
  }
}
