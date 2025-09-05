import 'package:flutter/material.dart';

class HomeFile extends StatelessWidget {
  const HomeFile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Home File'),
        backgroundColor: Colors.blueAccent,
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.pushNamed(context, '/profile', arguments: "Pushp");
          },
          child: Text('Profile File'),
        ),
      ),
    );
  }
}
