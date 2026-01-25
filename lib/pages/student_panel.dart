import 'package:flutter/material.dart';
import '../services/udp_service.dart';
import '../models/timetable_update.dart';
import '../services/file_storage.dart';

class StudentPanel extends StatefulWidget {
  const StudentPanel({super.key});

  @override
  State<StudentPanel> createState() => _StudentPanelState();
}

class _StudentPanelState extends State<StudentPanel> {
  List<TimetableUpdate> updates = [];

  @override
  void initState() {
    super.initState();
    UDPService.onUpdateReceived = (TimetableUpdate update) {
      FileStorage.saveUpdate(update);
      setState(() => updates.insert(0, update));
    };
    FileStorage.loadUpdates().then((loaded) => setState(() => updates = loaded));
    UDPService.startListening();
  }

  @override
  void dispose() {
    UDPService.stopListening();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: const Text('Student Panel')),
        body: ListView.builder(
          itemCount: updates.length,
          itemBuilder: (context, index) {
            final update = updates[index];
            return ListTile(
              title: Text(update.message),
              subtitle: Text(update.timestamp.toString()),
            );
          },
        ));
  }
}
