import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:tictactoe/gamestate.dart';
import 'package:tictactoe/model/message.dart';

class MessageWidget extends StatelessWidget {
  const MessageWidget({super.key, required this.message});

  final Message message;

  @override
  Widget build(BuildContext context) {
    final viewmodel = GameState.of(context).viewModel;
    final width = MediaQuery.of(context).size.width;
    final double radius = 16;
    return Align(
      alignment: message.sender == viewmodel.user ? .centerRight : .centerLeft,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: width * 0.65),
        child: Container(
          padding: .all(16),
          decoration: BoxDecoration(
            color: message.sender == viewmodel.user
                ? Colors.blue[200]
                : Colors.blue[600],
            borderRadius: .only(
              topLeft: .circular(radius),
              topRight: .circular(radius),
              bottomLeft: message.sender == viewmodel.user
                  ? .circular(radius)
                  : Radius.zero,
              bottomRight: message.sender != viewmodel.user
                  ? .circular(radius)
                  : Radius.zero,
            ),
          ),
          child: IntrinsicWidth(
            child: Column(
              crossAxisAlignment: .stretch,

              children: [
                Text(
                  message.text,
                  softWrap: true,
                  style: TextStyle(fontSize: 16),
                  textAlign: .left,
                ),
                Text(
                  DateFormat('hh:mm a').format(message.time),
                  style: TextStyle(fontSize: 10, color: Colors.grey[700]),
                  textAlign: .right,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
