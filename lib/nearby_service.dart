import 'dart:math';
import 'package:flutter/material.dart';
import 'package:nearby_connections/nearby_connections.dart';
import 'dart:developer' as developer;

class Device {
  final String id;
  final String name;

  Device({required this.id, required this.name});
}

class NearbyService with ChangeNotifier {
  final String userName = Random().nextInt(10000).toString();
  final Strategy strategy = Strategy.P2P_STAR;

  final List<Device> _devices = [];
  bool _isDiscovering = false;

  List<Device> get devices => _devices;
  bool get isDiscovering => _isDiscovering;

  Future<void> startDiscovery() async {
    try {
      _isDiscovering = await Nearby().startDiscovery(
        userName,
        strategy,
        onEndpointFound: (id, name, serviceId) {
          developer.log('Endpoint found: $name ($id)', name: 'NearbyService');
          _devices.add(Device(id: id, name: name));
          notifyListeners();
        },
        onEndpointLost: (id) {
          developer.log('Endpoint lost: $id', name: 'NearbyService');
          _devices.removeWhere((device) => device.id == id);
          notifyListeners();
        },
        serviceId: 'com.example.myapp',
      );
      developer.log('Discovery started: $_isDiscovering', name: 'NearbyService');
      notifyListeners();
    } catch (e, s) {
      developer.log('Error starting discovery', name: 'NearbyService', error: e, stackTrace: s);
    }
  }

  Future<void> stopDiscovery() async {
    await Nearby().stopDiscovery();
    _isDiscovering = false;
    notifyListeners();
  }

  Future<void> requestConnection(String endpointId) async {
    try {
      Nearby().requestConnection(
        userName,
        endpointId,
        onConnectionInitiated: (id, info) {
          developer.log('Connection initiated with $id', name: 'NearbyService');
          Nearby().acceptConnection(
            id,
            onPayLoadRecieved: (endpointId, payload) {
              developer.log('Payload received from $endpointId', name: 'NearbyService');
            },
          );
        },
        onConnectionResult: (id, status) {
          developer.log('Connection result for $id: $status', name: 'NearbyService');
        },
        onDisconnected: (id) {
          developer.log('Disconnected from $id', name: 'NearbyService');
        },
      );
    } catch (e, s) {
      developer.log('Error requesting connection', name: 'NearbyService', error: e, stackTrace: s);
    }
  }
}
