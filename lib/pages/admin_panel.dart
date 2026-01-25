import 'package:flutter/material.dart';
import '../services/udp_service.dart';
import '../models/timetable_update.dart';
import '../services/file_storage.dart';

class AdminPanel extends StatefulWidget {
  const AdminPanel({super.key});

  @override
  State<AdminPanel> createState() => _AdminPanelState();
}

class _AdminPanelState extends State<AdminPanel> {
  final TextEditingController _controller = TextEditingController();
  List<TimetableUpdate> history = [];

  @override
  void initState() {
    super.initState();
    loadHistory();
  }

  Future<void> loadHistory() async {
    history = await FileStorage.loadUpdates();
    setState(() {});
  }

  Future<void> sendUpdate() async {
    if (_controller.text.trim().isEmpty) return;

    final update = TimetableUpdate(
      message: _controller.text.trim(),
      timestamp: DateTime.now(),
    );

    await UDPService.sendUpdate(update);
    await FileStorage.saveUpdate(update);

    _controller.clear();
    await loadHistory();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Notification sent successfully')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Admin Panel')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: 'Enter timetable update',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: sendUpdate,
                child: const Text('Send Notification'),
              ),
            ),
            const SizedBox(height: 20),
            const Divider(),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Previously Sent Notifications',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: history.isEmpty
                  ? const Center(child: Text('No notifications sent yet'))
                  : ListView.builder(
                      itemCount: history.length,
                      itemBuilder: (context, index) {
                        final update = history[index];
                        return Card(
                          margin: const EdgeInsets.symmetric(vertical: 6),
                          child: ListTile(
                            title: Text(update.message),
                            subtitle: Text(
                              update.timestamp.toString().replaceFirst(
                                '.000',
                                '',
                              ),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
