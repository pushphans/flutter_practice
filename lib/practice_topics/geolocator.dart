import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:geolocator/geolocator.dart';

class MyGeolocator extends StatefulWidget {
  const MyGeolocator({super.key});

  @override
  State<MyGeolocator> createState() => _MyGeolocatorState();
}

class _MyGeolocatorState extends State<MyGeolocator> {
  Position? position;

  void fetchLocation() async {
    bool isLocationEnabled;
    LocationPermission permission;

    isLocationEnabled = await Geolocator.isLocationServiceEnabled();
    if (isLocationEnabled == false) {
      Fluttertoast.showToast(msg: "Location is not enabled");
    }

    permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        Fluttertoast.showToast(msg: "Permission denied");
      }
    }

    if (permission == LocationPermission.deniedForever) {
      Fluttertoast.showToast(msg: "Permission denied forever");
    }

    Position currentPosition = await Geolocator.getCurrentPosition();
    setState(() {
      position = currentPosition;
    });
  }

  void resetLocation() {
    setState(() {
      position = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Geolocator")),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(position == null ? "Location" : position.toString()),
            SizedBox(height: 30),
            ElevatedButton(
              onPressed: fetchLocation,
              child: Text("Get Location"),
            ),

            ElevatedButton(
              onPressed: resetLocation,
              child: Text("Reset Locattion"),
            ),
          ],
        ),
      ),
    );
  }
}
