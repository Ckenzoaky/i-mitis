import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class MyLocalisation extends StatefulWidget {
  const MyLocalisation({super.key});

  @override
  State<MyLocalisation> createState() => _MyLocalisationState();
}

class _MyLocalisationState extends State<MyLocalisation> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Localisation')),
      body: Center(
        child: Text('Page de localisation', style: TextStyle(fontSize: 24)),
      ),
    );
  }
}
