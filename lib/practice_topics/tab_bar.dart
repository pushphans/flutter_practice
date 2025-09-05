import 'package:flutter/material.dart';

class MyTabBar extends StatelessWidget {
  const MyTabBar({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      initialIndex: 1,
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          title: Text("Whatsapp"),

          bottom: TabBar(
            tabs: [
              Tab(icon: Icon(Icons.camera), text: "Camera"),

              Tab(icon: Icon(Icons.chat), text: "Chat"),

              Tab(icon: Icon(Icons.update), text: "Updates"),

              Tab(icon: Icon(Icons.camera), text: "Call"),
            ],
          ),
        ),

        body: TabBarView(
          children: [
            Container(child: Center(child: Text("Camera"))),

            Container(child: Center(child: Text("Chats"))),

            Container(child: Center(child: Text("Updates"))),

            Container(child: Center(child: Text("Call"))),
          ],
        ),
      ),
    );
  }
}
