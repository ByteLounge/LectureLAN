import 'dart:convert';
import 'dart:io';
import '../models/timetable_update.dart';
import 'notification_service.dart';

class UDPService {
  static RawDatagramSocket? _socket;
  static const int port = 4567;
  static Function(TimetableUpdate update)? onUpdateReceived;

  static Future<void> startListening() async {
    _socket = await RawDatagramSocket.bind(InternetAddress.anyIPv4, port);
    _socket!.listen((event) {
      if (event == RawSocketEvent.read) {
        final datagram = _socket!.receive();
        if (datagram == null) return;
        final data = utf8.decode(datagram.data);
        final update = TimetableUpdate.fromJson(jsonDecode(data));
        NotificationService.show(update.message);
        onUpdateReceived?.call(update);
      }
    });
  }

  static void stopListening() {
    _socket?.close();
  }

  static Future<void> sendUpdate(TimetableUpdate update) async {
    final data = jsonEncode(update.toJson());
    final socket = await RawDatagramSocket.bind(InternetAddress.anyIPv4, 0);
    socket.send(utf8.encode(data), InternetAddress('255.255.255.255'), port);
    socket.close();
  }
}
