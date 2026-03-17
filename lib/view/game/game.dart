import 'package:flutter/material.dart';
import 'package:tictactoe/gamestate.dart';
import 'package:tictactoe/view/game/chat.dart';
import 'package:tictactoe/view/game/gameplay.dart';

class GameView extends StatelessWidget {
  const GameView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          alignment: .bottomCenter,
          children: [
            Gameplay(),
            DraggableScrollableSheet(
              snap: true,
              snapSizes: [0.3, 0.5, 0.8],
              maxChildSize: 0.8,
              minChildSize: 0.3,
              builder: (context, controller) {
                return Container(
                  padding: .all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(20),
                    ),
                    boxShadow: [
                      BoxShadow(blurRadius: 10, color: Colors.black26),
                    ],
                  ),
                  child: Chat(controller: controller),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
