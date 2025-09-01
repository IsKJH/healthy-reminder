import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class RouterTestScreen extends StatelessWidget {
  const RouterTestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        context.go("/");
      },
      child: const Text("홈으로 이동 버튼"),
    );
  }
}
