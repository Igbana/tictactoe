import 'package:flutter/material.dart';
import '../game/gameplay.dart';

class JoinView extends StatelessWidget {
  const JoinView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: .all(16),
        child: InkWell(
          onTap: () => Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (context) => Gameplay()),
          ),
          child: Column(),
        ),
      ),
    );
  }
}
