import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_gemini/flutter_gemini.dart';
import 'package:tictactoe/model/message.dart';
import 'package:tictactoe/model/user.dart';
import 'package:tictactoe/viewmodel/enums.dart';

String prompt(int maxTicks) =>
    """This is a game of tictactoe. You are playing as 'O'.
In order for the game not to end in a deadlock, the oldest play will be deleted, 
allowing only $maxTicks maximum ticks on the board. Return just the index you play.
""";

class Viewmodel extends ChangeNotifier {
  Viewmodel() {
    Gemini.init(apiKey: apiKey, enableDebugging: true);
    _resetFlags();
  }

  final _game = List.generate(9, (_) => '');
  User? _user = User(username: "Igbana");
  final _opponent = User(username: "AI");
  Flags _flags = .idle;
  Player _player = .X;
  final usernameController = TextEditingController();
  final chatController = TextEditingController();
  final scrollController = ScrollController();
  final _playArray = [];
  final _messages = <Message>[];
  int maxTicks = 7;
  int indexToDelete = -1;
  final String apiKey = dotenv.env['API_KEY'] ?? '';

  User get user => _user!;
  User get opponent => _opponent;
  Flags get flag => _flags;
  String get player => _player.name;
  List<String> get game => _game;
  List<Message> get messages => _messages;
  final _gameHistory = [];

  void _resetFlags() => _flags = .idle;
  void _nextPlayer() {
    if (_player == .X) {
      _player = .O;
      geminiGame();
    } else {
      _player = .X;
    }
  }

  void play(int index) {
    if (_game[index].isEmpty) {
      _game[index] = _player.name;
      _playArray.add(index);
      if (_playArray.length > maxTicks) {
        _game[_playArray.removeAt(0)] = '';
      }
      if (_playArray.length == maxTicks) indexToDelete = _playArray[0];
      _gameHistory.add(_game);
      if (kDebugMode) {
        print(_gameHistory);
      }
      notifyListeners();
      _nextPlayer();
    }
  }

  Future<void> login() async {
    _flags = .pending;
    notifyListeners();
    await Future.delayed(Duration(seconds: 2), () {
      String username = usernameController.text.trim();
      if (username.isNotEmpty) {
        _flags = .successful;

        _user = User(username: username);
      } else {
        _flags = .fail;
      }
      notifyListeners();
      _resetFlags();
    });
  }

  void sendMessage() {
    String text = chatController.text.trim();
    if (text.isNotEmpty) {
      _messages.add(Message(text: chatController.text.trim(), sender: _user!));
      geminiRespond();
      chatController.clear();
      scrollController.animateTo(
        scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
      notifyListeners();
    }
  }

  void geminiGame() {
    Gemini.instance
        .chat(
          List.generate(
            _gameHistory.length,
            (index) => Content(
              parts: [Part.text(jsonEncode(_gameHistory[index]))],
              role: index % 2 == 0 ? 'user' : 'model',
            ),
          ),
          systemPrompt: prompt(maxTicks),
        )
        .then((value) => play(int.parse(value?.output ?? '')));
  }

  void geminiRespond() {
    Gemini.instance
        .chat(
          List.generate(
            _messages.length,
            (index) => Content(
              parts: [Part.text(_messages[index].text)],
              role: _messages[index].sender == _user ? 'user' : 'model',
            ),
          ),
        )
        .then((value) {
          _messages.add(
            Message(text: value?.output ?? 'No output', sender: _opponent),
          );
          notifyListeners();
        });
  }
}
