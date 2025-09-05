import 'package:flutter/material.dart';
import 'package:flutter_practice/practice_topics/advance_navigation/homefile.dart';
import 'package:flutter_practice/practice_topics/advance_navigation/profilefile.dart';
import 'package:flutter_practice/practice_topics/advance_navigation/settingsfile.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      routes: {'/': (context) => HomeFile()},

      onGenerateRoute: (settings) {
        switch (settings.name) {
          case '/profile':
            {
              String name = settings.arguments as String;
              return MaterialPageRoute(
                builder: (context) => ProfileFile(name: name),
              );
            }
          case '/settings':
            {
              Map<String, String> person =
                  settings.arguments as Map<String, String>;

              return MaterialPageRoute(
                builder: (context) => SettingsFile(person: person),
              );
            }
        }

        return null;
      },
    );
  }
}
