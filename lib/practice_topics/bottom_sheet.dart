import 'package:flutter/material.dart';

class MyBottomSheet extends StatefulWidget {
  const MyBottomSheet({super.key});

  @override
  State<MyBottomSheet> createState() => _MyBottomSheetState();
}

class _MyBottomSheetState extends State<MyBottomSheet> {
  void showMyBottomSheet(BuildContext context) {
    showModalBottomSheet(
      isDismissible: false,
      context: context,
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(20),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ListTile(
                  title: Text("Orange"),
                  subtitle: Text("Liked by friend 1"),
                ),

                ListTile(
                  title: Text("Orange"),
                  subtitle: Text("Liked by friend 1"),
                ),

                ListTile(
                  title: Text("Orange"),
                  subtitle: Text("Liked by friend 1"),
                ),

                ListTile(
                  title: Text("Orange"),
                  subtitle: Text("Liked by friend 1"),
                ),

                ListTile(
                  title: Text("Orange"),
                  subtitle: Text("Liked by friend 1"),
                ),

                ListTile(
                  title: Text("Orange"),
                  subtitle: Text("Liked by friend 1"),
                ),

                SizedBox(height: 20),

                Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: Text("Cancel"),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Bottom Sheet")),

      body: Center(
        child: ElevatedButton(
          onPressed: () {
            showMyBottomSheet(context);
          },
          child: Text("Bottom Sheet"),
        ),
      ),
    );
  }
}
