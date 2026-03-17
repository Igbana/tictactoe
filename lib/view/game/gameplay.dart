import 'package:flutter/material.dart';
import 'package:tictactoe/gamestate.dart';

class Gameplay extends StatelessWidget {
  const Gameplay({super.key});

  @override
  Widget build(BuildContext context) {
    final viewmodel = GameState.of(context).viewModel;
    return Padding(
      padding: .all(24),
      child: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
        ),
        itemCount: viewmodel.game.length,
        itemBuilder: (context, index) {
          final lines = [1, 3, 7, 5];
          return InkWell(
            onTap: () => viewmodel.player == 'X' ? viewmodel.play(index) : null,
            child: Container(
              decoration: BoxDecoration(
                border: lines.contains(index)
                    ? Border.symmetric(
                        horizontal: (lines.indexOf(index) % 2 != 0)
                            ? BorderSide(width: 3)
                            : BorderSide.none,
                        vertical: (lines.indexOf(index) % 2 == 0)
                            ? BorderSide(width: 3)
                            : BorderSide.none,
                      )
                    : index == 4
                    ? Border.all(width: 3)
                    : null,
              ),
              child: Center(
                child: ListenableBuilder(
                  listenable: viewmodel,
                  builder: (context, child) {
                    return Text(
                      viewmodel.game[index],
                      style: TextStyle(
                        color: viewmodel.game[index] == 'X'
                            ? viewmodel.indexToDelete != index
                                  ? Colors.red
                                  : Colors.red[100]
                            : viewmodel.indexToDelete != index
                            ? Colors.blue
                            : Colors.blue[100],
                        fontSize: 48,
                        fontWeight: .w600,
                      ),
                    );
                  },
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
