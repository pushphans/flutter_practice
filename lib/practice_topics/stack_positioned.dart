import 'package:flutter/material.dart';

class MyStackWidget extends StatelessWidget {
  const MyStackWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.amber,
      appBar: AppBar(title: Text("Stack & Positioned")),

      body: Container(
        margin: EdgeInsets.all(20),
        height: 400,
        width: 400,
        child: Stack(
          children: [
            Container(
              decoration: BoxDecoration(
                color: Colors.red,
                image: DecorationImage(
                  image: AssetImage("assets/contctapplogo.png"),
                  fit: BoxFit.cover,
                ),
              ),
            ),

            Positioned(bottom: 20, left: 150, child: Text("Hello Pushp")),
          ],
        ),
      ),
    );
  }
}
