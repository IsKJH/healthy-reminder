import 'package:flutter/material.dart';

class MainShell extends StatefulWidget {
  final Widget child;

  const MainShell({super.key, required this.child});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("건강요정", style: TextStyle(fontSize: 22)),
        centerTitle: true,
      ),
      body: widget.child,
      drawer: Drawer(child: Container()),
    );
  }
}
