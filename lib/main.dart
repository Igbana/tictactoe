import 'package:flutter/material.dart';
import 'package:tictactoe/gamestate.dart';
import 'package:tictactoe/view/game/game.dart';
import 'package:tictactoe/view/game/gameplay.dart';
import 'package:tictactoe/view/login/login.dart';

void main() {
  runApp(
    MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.blue),
      // home: GameState(child: LoginView()),
      home: GameState(child: GameView()),
    ),
  );
}
