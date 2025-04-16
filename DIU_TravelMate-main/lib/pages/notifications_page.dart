import 'package:flutter/material.dart';

class NotificationsPage extends StatefulWidget {
  const NotificationsPage({super.key});

  @override
  State<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage> {
  final List<Map<String, dynamic>> _notifications = [
    {
      'title': 'Bus Delayed',
      'subtitle': 'Dolphin-21 will arrive 15 minutes late.',
      'time': 'Just now',
      'type': 'delay'
    },
    {
      'title': 'New Route Added',
      'subtitle': 'Route from Uttara to DSC is now available.',
      'time': '1 hour ago',
      'type': 'update'
    },
    {
      'title': 'Booking Confirmed',
      'subtitle': 'Your seat in Surjomukhi-26 has been confirmed.',
      'time': 'Today, 10:30 AM',
      'type': 'success'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Notifications"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 1,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _notifications.length,
        itemBuilder: (context, index) {
          final item = _notifications[index];
          return NotificationTile(item: item);
        },
      ),
    );
  }
}

class NotificationTile extends StatelessWidget {
  final Map<String, dynamic> item;
  const NotificationTile({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    IconData icon;
    Color iconColor;

    switch (item['type']) {
      case 'delay':
        icon = Icons.access_time;
        iconColor = Colors.orange;
        break;
      case 'update':
        icon = Icons.route;
        iconColor = Colors.blue;
        break;
      case 'success':
        icon = Icons.check_circle;
        iconColor = Colors.green;
        break;
      default:
        icon = Icons.notifications;
        iconColor = Colors.grey;
    }

    return Card(
      elevation: 3,
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: iconColor.withOpacity(0.1),
          child: Icon(icon, color: iconColor),
        ),
        title: Text(item['title'],
            style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(item['subtitle']),
        trailing: Text(
          item['time'],
          style: TextStyle(color: Colors.grey[600], fontSize: 12),
        ),
        onTap: () {
          showModalBottomSheet(
            context: context,
            backgroundColor: Colors.white,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            builder: (_) => Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(icon, size: 40, color: iconColor),
                  const SizedBox(height: 12),
                  Text(
                    item['title'],
                    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(item['subtitle'], textAlign: TextAlign.center),
                  const SizedBox(height: 16),
                  Text("Received: ${item['time']}", style: TextStyle(color: Colors.grey[600]))
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
