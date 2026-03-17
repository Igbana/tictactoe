import 'package:tictactoe/model/user.dart';

class Message {
  const Message({required this.text, required, required this.sender, required this.time});
  final String text;
  final User sender;
  final DateTime time;
}