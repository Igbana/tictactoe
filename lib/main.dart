import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:tictactoe/gamestate.dart';
import 'package:tictactoe/view/game/game.dart';
// import 'package:tictactoe/view/login/login.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env");
  runApp(
    MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.blue),
      // home: GameState(child: LoginView()),
      home: GameState(child: GameView()),
    ),
  );
}
