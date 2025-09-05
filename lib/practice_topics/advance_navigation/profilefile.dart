// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';

class ProfileFile extends StatelessWidget {
  String name;
  ProfileFile({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Profile File For $name'),
        backgroundColor: Colors.greenAccent,
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.pushNamed(
              context,
              '/settings',
              arguments: {'name': 'Pushp', 'email': 'pushp.hans1502@gmail.com'},
            );
          },
          child: Text('Settings File'),
        ),
      ),
    );
  }
}
