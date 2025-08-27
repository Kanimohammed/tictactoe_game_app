import 'package:flutter/material.dart';

void main() {
  runApp(const TicTacToeApp());
}

class TicTacToeApp extends StatelessWidget {
  const TicTacToeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const TicTacToePage(),
    );
  }
}

class TicTacToePage extends StatefulWidget {
  const TicTacToePage({super.key});

  @override
  State<TicTacToePage> createState() => _TicTacToePageState();
}

class _TicTacToePageState extends State<TicTacToePage> {
  List<String> board = List.filled(9, "");
  String currentPlayer = "X";
  String winner = "";
  int playerXScore = 0;
  int playerOScore = 0;

  final List<List<int>> winningPatterns = [
    [0, 1, 2],
    [3, 4, 5],
    [6, 7, 8],
    [0, 3, 6],
    [1, 4, 7],
    [2, 5, 8],
    [0, 4, 8],
    [2, 4, 6],
  ];

  void _handleTap(int index) {
    if (board[index].isEmpty && winner.isEmpty) {
      setState(() {
        board[index] = currentPlayer;
        _checkWinner();
        if (winner.isEmpty) {
          currentPlayer = currentPlayer == "X" ? "O" : "X";
        }
      });
    }
  }

  void _checkWinner() {
    for (var pattern in winningPatterns) {
      String a = board[pattern[0]];
      String b = board[pattern[1]];
      String c = board[pattern[2]];
      if (a.isNotEmpty && a == b && b == c) {
        setState(() {
          winner = a;
          if (winner == "X") {
            playerXScore++;
          } else {
            playerOScore++;
          }
        });
        return;
      }
    }

    // check draw
    if (!board.contains("") && winner.isEmpty) {
      setState(() {
        winner = "Draw";
      });
    }
  }

  void _resetGame() {
    setState(() {
      board = List.filled(9, "");
      winner = "";
      currentPlayer = "X";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tic Tac Toe")),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // scoreboard
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Text(
                "Player X: $playerXScore",
                style: const TextStyle(fontSize: 20),
              ),
              Text(
                "Player O: $playerOScore",
                style: const TextStyle(fontSize: 20),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // status
          Text(
            winner.isEmpty
                ? "Player $currentPlayer's Turn"
                : (winner == "Draw" ? "It's a Draw!" : "Winner: $winner"),
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 24),

          // game board
          Expanded(
            child: GridView.builder(
              itemCount: 9,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
              ),
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () => _handleTap(index),
                  child: Container(
                    margin: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: Colors.blue[100],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Center(
                      child: Text(
                        board[index],
                        style: const TextStyle(
                          fontSize: 40,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          // reset button
          ElevatedButton(
            onPressed: _resetGame,
            child: const Text("Reset Game"),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}
