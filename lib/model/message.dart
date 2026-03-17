import 'package:tictactoe/model/user.dart';

class Message {
  Message({required this.text, required, required this.sender});
  final String text;
  final User sender;
  final DateTime time = DateTime.now();
}