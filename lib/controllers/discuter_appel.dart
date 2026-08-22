import 'package:flutter/material.dart';

class MyDiscussionPage extends StatelessWidget {
  const MyDiscussionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xff107838),
      ),
      body: Center(child: Text('Discussion')),
    );
  }
}
