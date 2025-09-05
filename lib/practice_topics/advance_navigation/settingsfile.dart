import 'package:flutter/material.dart';

// ignore: must_be_immutable
class SettingsFile extends StatelessWidget {
  Map<String, String> person;
  SettingsFile({super.key, required this.person});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Settings File'),
        backgroundColor: Colors.orangeAccent,
      ),
      body: Center(
        child: Text(
          "HI ${person['name']} you are logged in with email ${person['email']}",
          style: TextStyle(fontSize: 25),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
