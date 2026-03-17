import 'package:flutter/material.dart';
import 'package:tictactoe/viewmodel/viewmodel.dart';

class GameState extends InheritedWidget {
  GameState({super.key, required super.child});
  final Viewmodel viewModel = Viewmodel();
  
  @override
  bool updateShouldNotify(covariant GameState old) =>
      old.viewModel != viewModel;

  static GameState of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType()!;
}
