import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:myapp/nearby_service.dart';

class DevicesScreen extends StatefulWidget {
  const DevicesScreen({super.key});

  @override
  _DevicesScreenState createState() => _DevicesScreenState();
}

class _DevicesScreenState extends State<DevicesScreen> {
  @override
  void initState() {
    super.initState();
    Provider.of<NearbyService>(context, listen: false).startDiscovery();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Discover'),
      ),
      body: Consumer<NearbyService>(
        builder: (context, nearbyService, child) {
          return Center(
            child: nearbyService.isDiscovering
                ? const CircularProgressIndicator()
                : nearbyService.devices.isEmpty
                    ? const Text(
                        'Searching for devices...',
                        style: TextStyle(fontSize: 18, color: Colors.grey),
                      )
                    : ListView.builder(
                        itemCount: nearbyService.devices.length,
                        itemBuilder: (context, index) {
                          final device = nearbyService.devices[index];
                          return ListTile(
                            title: Text(device.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                            subtitle: Text(device.id),
                            leading: const Icon(Icons.phone_iphone, color: Colors.blue),
                            onTap: () {
                              // Implement connection logic here
                            },
                          );
                        },
                      ),
          );
        },
      ),
    );
  }
}
