import 'package:flutter/material.dart';
// import 'package:rive/rive.dart';
import '../game/gameplay.dart';

class HostView extends StatelessWidget {
  const HostView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            Center(
              child: InkWell(
                onTap: () => Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (context) => Gameplay()),
                ),
                child: CircleAvatar(
                  radius: 64,
                  child: Icon(Icons.person, size: 64, color: Colors.white70),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
