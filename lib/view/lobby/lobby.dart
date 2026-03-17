import 'package:flutter/material.dart';
import 'package:tictactoe/view/lobby/host.dart';
import 'package:tictactoe/view/lobby/join.dart';

class LobbyView extends StatelessWidget {
  const LobbyView({super.key});

  @override
  Widget build(BuildContext context) {
    final nav = Navigator.of(context);
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: .all(16),
          child: Center(
            child: Column(
              mainAxisAlignment: .center,
              spacing: 24,
              children: [
                ElevatedButton(
                  onPressed: () => nav.push(
                    MaterialPageRoute(builder: (context) => HostView()),
                  ),
                  child: Text("Host Game"),
                ),
                ElevatedButton(
                  onPressed: () => nav.push(
                    MaterialPageRoute(builder: (context) => JoinView()),
                  ),
                  child: Text("Join Game"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
