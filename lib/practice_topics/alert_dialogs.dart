import 'package:flutter/material.dart';

class AlertDialogClass extends StatelessWidget {
  const AlertDialogClass({super.key});

  void showMyDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(10),
        ),
        backgroundColor: Colors.amber,
        title: Row(
          children: [Icon(Icons.delete), SizedBox(width: 5), Text("delete?")],
        ),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("This operation can't be undone"),
              SizedBox(height: 5),
              Text("Still wanna delete it?"),
            ],
          ),
        ),

        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: Text("Cancel"),
          ),

          TextButton(onPressed: () {}, child: Text("Delete")),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Alert Dialog")),

      body: Center(
        child: TextButton(
          onPressed: () {
            showMyDialog(context);
          },
          style: TextButton.styleFrom(backgroundColor: Colors.grey.shade200),
          child: Text("Show Dialog"),
        ),
      ),
    );
  }
}
