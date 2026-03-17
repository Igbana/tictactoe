import 'package:flutter/material.dart';
import 'package:tictactoe/gamestate.dart';
import 'package:tictactoe/view/lobby/lobby.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    final viewmodel = GameState.of(context).viewModel;
    final messenger = ScaffoldMessenger.of(context);
    final nav = Navigator.of(context);
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: .all(16),
          child: Column(
            crossAxisAlignment: .stretch,
            spacing: 12,
            children: [
              Spacer(flex: 1),
              Center(
                child: CircleAvatar(
                  radius: 64,
                  child: Icon(Icons.person, size: 64, color: Colors.white70),
                ),
              ),
              SizedBox(height: 24),
              Text(
                "Username",
                style: TextStyle(fontWeight: .w500, fontSize: 16),
              ),
              Container(
                decoration: BoxDecoration(
                  borderRadius: .circular(12),
                  border: .all(width: 1, color: Colors.black12),
                ),
                child: TextField(
                  controller: viewmodel.usernameController,
                  decoration: InputDecoration(
                    border: .none,
                    contentPadding: .symmetric(horizontal: 16, vertical: 8),
                  ),
                ),
              ),
              SizedBox(height: 16),
              ListenableBuilder(
                listenable: viewmodel,
                builder: (context, child) {
                  print('rebuild');
                  return ElevatedButton(
                    child: Row(
                      mainAxisSize: .min,
                      spacing: 12,
                      children: [
                        Text("Start game"),
                        if (viewmodel.flag == .pending)
                          SizedBox(
                            width: 16,
                            height: 16,
                            child: CircularProgressIndicator(),
                          ),
                      ],
                    ),
                    onPressed: () async {
                      await viewmodel.login();
                      if (viewmodel.flag == .successful) {
                        nav.pushReplacement(
                          MaterialPageRoute(builder: (context) => LobbyView()),
                        );
                      }
                      if (viewmodel.flag == .fail) {
                        messenger.showSnackBar(
                          SnackBar(content: Text("Username is required")),
                        );
                      }
                    },
                  );
                },
              ),
              Spacer(flex: 2),
            ],
          ),
        ),
      ),
    );
  }
}
