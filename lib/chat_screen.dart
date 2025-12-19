import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:myapp/nearby_service.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final nearbyService = Provider.of<NearbyService>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Messages'),
      ),
      body: nearbyService.devices.isEmpty
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.message_outlined, size: 80, color: Colors.grey),
                  SizedBox(height: 20),
                  Text(
                    'No messages yet.',
                    style: TextStyle(fontSize: 22, color: Colors.black87, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Start a conversation from the Discover screen.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                ],
              ),
            )
          : ListView.builder(
              itemCount: nearbyService.devices.length,
              itemBuilder: (context, index) {
                final device = nearbyService.devices[index];
                return ListTile(
                  title: Text(device.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text(device.id),
                  leading: CircleAvatar(
                    backgroundColor: Colors.blue,
                    child: Text(device.name[0], style: const TextStyle(color: Colors.white)),
                  ),
                  onTap: () {
                    // Add chat functionality here
                  },
                );
              },
            ),
    );
  }
}
