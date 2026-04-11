import 'package:flutter/foundation.dart';

class GameProvider extends ChangeNotifier {
  static const List<List<int>> _winningCombinations = <List<int>>[
    <int>[0, 1, 2],
    <int>[3, 4, 5],
    <int>[6, 7, 8],
    <int>[0, 3, 6],
    <int>[1, 4, 7],
    <int>[2, 5, 8],
    <int>[0, 4, 8],
    <int>[2, 4, 6],
  ];

  List<String> board = List<String>.filled(9, '');
  String currentPlayer = 'X';
  String player1Name = '';
  String player2Name = '';
  int xWins = 0;
  int oWins = 0;
  int ties = 0;
  String? gameResult;
  String difficulty = 'Normal';
  String _startingPlayer = 'X';
  List<int> _winningLine = <int>[];

  void setPlayerNames(String p1, String p2) {
    player1Name = p1;
    player2Name = p2;
    notifyListeners();
  }

  void setDifficulty(String d) {
    const allowed = <String>{'Easy', 'Normal', 'Expert'};
    if (allowed.contains(d)) {
      difficulty = d;
      notifyListeners();
    }
  }

  void makeMove(int index) {
    if (index < 0 || index >= board.length) {
      notifyListeners();
      return;
    }

    if (board[index].isNotEmpty || gameResult != null) {
      notifyListeners();
      return;
    }

    board[index] = currentPlayer;

    final winner = _checkWinner();
    if (winner != null) {
      gameResult = winner;
      if (winner == 'X') {
        xWins++;
      } else if (winner == 'O') {
        oWins++;
      }
    } else if (_isBoardFull()) {
      gameResult = 'Tie';
      ties++;
      _winningLine = <int>[];
    } else {
      currentPlayer = currentPlayer == 'X' ? 'O' : 'X';
    }

    notifyListeners();
  }

  void resetBoard() {
    board = List<String>.filled(9, '');
    _winningLine = <int>[];
    _startingPlayer = _startingPlayer == 'X' ? 'O' : 'X';
    currentPlayer = _startingPlayer;
    gameResult = null;
    notifyListeners();
  }

  void resetAll() {
    board = List<String>.filled(9, '');
    currentPlayer = 'X';
    player1Name = '';
    player2Name = '';
    xWins = 0;
    oWins = 0;
    ties = 0;
    gameResult = null;
    difficulty = 'Normal';
    _startingPlayer = 'X';
    _winningLine = <int>[];
    notifyListeners();
  }

  String? _checkWinner() {
    for (final combo in _winningCombinations) {
      final a = combo[0];
      final b = combo[1];
      final c = combo[2];

      final mark = board[a];
      if (mark.isNotEmpty && mark == board[b] && mark == board[c]) {
        _winningLine = combo;
        return mark;
      }
    }

    _winningLine = <int>[];
    return null;
  }

  bool _isBoardFull() {
    return board.every((cell) => cell.isNotEmpty);
  }

  List<int> get winningLine => List<int>.from(_winningLine);
}
