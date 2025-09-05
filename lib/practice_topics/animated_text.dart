import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';

class MyAnimatedText extends StatefulWidget {
  const MyAnimatedText({super.key});

  @override
  State<MyAnimatedText> createState() => _MyAnimatedTextState();
}

class _MyAnimatedTextState extends State<MyAnimatedText> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Animated Text")),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedTextKit(
              animatedTexts: [
                TyperAnimatedText(
                  "Hello Pushp",
                  speed: Duration(milliseconds: 100),
                ),
              ],
              pause: Duration(milliseconds: 1000),
              repeatForever: true,
            ),

            AnimatedTextKit(
              animatedTexts: [RotateAnimatedText("Hello Pushp")],
              repeatForever: true,
            ),
          ],
        ),
      ),
    );
  }
}
