import 'package:flutter/material.dart';
import 'package:tictactoe/gamestate.dart';
import 'package:tictactoe/model/message.dart';
import 'package:tictactoe/view/game/dragbar.dart';
import 'package:tictactoe/view/game/message.dart';

class Chat extends StatelessWidget {
  const Chat({super.key, required this.controller});

  final ScrollController controller;

  @override
  Widget build(BuildContext context) {
    final viewmodel = GameState.of(context).viewModel;
    return Column(
      children: [
        Expanded(
          child: CustomScrollView(
            controller: controller,
            slivers: [
              SliverPersistentHeader(pinned: true, delegate: Dragbar()),
              SliverList(
                delegate: SliverChildListDelegate([
                  ListenableBuilder(
                    listenable: viewmodel,
                    builder: (context, child) {
                      return SingleChildScrollView(
                        controller: GameState.of(
                          context,
                        ).viewModel.scrollController,
                        child: Column(
                          spacing: 12,
                          children: [
                            for (Message i in viewmodel.messages)
                              MessageWidget(message: i),
                          ],
                        ),
                      );
                    },
                  ),
                ]),
              ),
            ],
          ),
        ),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: viewmodel.chatController,
                decoration: InputDecoration(
                  hintText: "Chat with Neon",
                  border: OutlineInputBorder(
                    borderRadius: .circular(32),
                    gapPadding: 12,
                  ),
                ),
              ),
            ),
            IconButton(
              onPressed: () => viewmodel.sendMessage(),
              icon: Icon(Icons.send),
            ),
          ],
        ),
      ],
    );
  }
}
