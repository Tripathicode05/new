import 'package:flutter/material.dart';

class NavScreen2 extends StatelessWidget {
  const NavScreen2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Nav Screen 2'),
      ),
      body: Center(
        child: Text('This is Nav Screen 2'),
      ),
    );
  }
}
