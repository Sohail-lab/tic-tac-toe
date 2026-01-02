import 'dart:math';
import 'dart:ui';
import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';
import '../services/provider.dart';
import '../services/sound_service.dart';

class OfflineBoard extends StatefulWidget {
  const OfflineBoard({super.key});

  @override
  State<OfflineBoard> createState() => _OfflineBoardState();
}

class _OfflineBoardState extends State<OfflineBoard> {
  List<String> board = List.filled(9, "");
  bool isXturn = Random().nextBool();
  String winner = "";
  List<int> winningTiles = [];
  final soundService = locator<SoundService>();

  double overlayOpacity = 0.0;
  late ConfettiController _confettiController;

  @override
  void initState() {
    super.initState();
    _confettiController = ConfettiController(duration: Duration(seconds: 2));
  }

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }

  void playWinSound() {
    soundService.playSound('confetti');
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double boardSize =
        screenWidth < 600 ? screenWidth * 0.9 : 400; // Adjust size for web

    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            // Background GIF
            Positioned.fill(
              child: Image.asset("assets/background/xo.gif", fit: BoxFit.cover),
            ),
        
            // Blur effect
            Positioned.fill(
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 7, sigmaY: 7),
                child: Container(color: Colors.black.withOpacity(0.9)),
              ),
            ),
        
            // Player 1 Card (Top Left)
            Positioned(
              top: 40,
              left: 20,
              child: _playerCard(
                "Player X",
                "assets/avatars/playerx.jpg",
                isXturn,
              ),
            ),
        
            // Player 2 Card (Top Right)
            Positioned(
              top: 40,
              right: 20,
              child: _playerCard(
                "Player O",
                "assets/avatars/playero.png",
                !isXturn,
              ),
            ),
        
            // Tic Tac Toe Board
            Center(
              child: Container(
                width: boardSize,
                height: boardSize,
                padding: EdgeInsets.all(16),
                child: GridView.builder(
                  physics: NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 8,
                    mainAxisSpacing: 8,
                  ),
                  itemCount: 9,
                  itemBuilder: (context, index) {
                    bool isWinningTile = winningTiles.contains(index);
        
                    return GestureDetector(
                      onTap: () {
                        soundService.playSound(isXturn ? 'x' : 'o');
                        _onTileTap(index);
                      },
                      child: AnimatedContainer(
                        duration: Duration(milliseconds: 500),
                        decoration: BoxDecoration(
                          color:
                              isWinningTile
                                  ? Colors.yellowAccent.withOpacity(
                                    0.8,
                                  ) // Highlight winning tiles
                                  : Colors.grey[900],
                          borderRadius: BorderRadius.circular(15),
                          boxShadow: [
                            BoxShadow(
                              color:
                                  isWinningTile
                                      ? Colors.yellowAccent.withOpacity(0.7)
                                      : Colors.blueAccent.withOpacity(0.5),
                              blurRadius: isWinningTile ? 15 : 8,
                            ),
                          ],
                        ),
                        child: Center(
                          child: Text(
                            board[index],
                            style: TextStyle(
                              fontSize: screenWidth < 600 ? 48 : 36,
                              fontWeight: FontWeight.bold,
                              color:
                                  board[index] == "X"
                                      ? Colors.redAccent
                                      : Colors.greenAccent,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
        
            Positioned.fill(
              child: Align(
                alignment: Alignment.topLeft,
                child: ConfettiWidget(
                  confettiController: _confettiController,
                  blastDirection: 0, // Shoots upwards
                  emissionFrequency: 0.05, // Density of confetti
                  numberOfParticles: 30,
                  gravity: 0.2,
                  shouldLoop: false,
                ),
              ),
            ),
            Positioned.fill(
              child: Align(
                alignment: Alignment.topRight,
                child: ConfettiWidget(
                  confettiController: _confettiController,
                  blastDirection: pi, // Shoots upwards
                  emissionFrequency: 0.05, // Density of confetti
                  numberOfParticles: 30,
                  gravity: 0.2,
                  shouldLoop: false,
                ),
              ),
            ),
            if (winner.isNotEmpty)
              Stack(
                children: [
                  Positioned.fill(
                    child: AnimatedOpacity(
                      duration: Duration(milliseconds: 600),
                      opacity: 1.0,
                      child: Container(
                        color: Colors.black.withOpacity(0.6),
                        alignment: Alignment.topCenter,
                        child: Text(
                          winner,
                          style: TextStyle(
                            fontSize: 50,
                            fontWeight: FontWeight.bold,
                            color: Colors.yellowAccent,
                            shadows: [
                              Shadow(blurRadius: 20, color: Colors.black),
                              Shadow(blurRadius: 40, color: Colors.white),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 50,
                    left: 0,
                    right: 0,
                    child: Center(
                      child: ElevatedButton(
                        onPressed: _resetGame,
                        style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                          backgroundColor: Colors.blueAccent,
                        ),
                        child: Text(
                          "Play Again",
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }

  // Handles Tile Click
  void _onTileTap(int index) {
    if (board[index] == "" && winner.isEmpty) {
      setState(() {
        board[index] = isXturn ? "X" : "O";
        isXturn = !isXturn;
        _checkWinner();
      });
    }
  }

  // Checks for a winner
  void _checkWinner() {
    List<List<int>> winPatterns = [
      [0, 1, 2], [3, 4, 5], [6, 7, 8], // Horizontal
      [0, 3, 6], [1, 4, 7], [2, 5, 8], // Vertical
      [0, 4, 8], [2, 4, 6], // Diagonal
    ];

    for (var pattern in winPatterns) {
      String a = board[pattern[0]],
          b = board[pattern[1]],
          c = board[pattern[2]];
      if (a.isNotEmpty && a == b && b == c) {
        setState(() {
          winner = "$a Wins!";
          winningTiles = pattern; // Store winning tile indexes
          overlayOpacity = 1.0;
          playWinSound();
          _confettiController.play();
        });
        // _showWinnerDialog(winner);
        return;
      }
    }

    // Check for draw
    if (!board.contains("")) {
      setState(() {
        winner = "It's a Draw!";
      });
      // _showWinnerDialog(winner);
    }
  }

  // Show Winning Dialog
  void _showWinnerDialog(String winnerText) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder:
          (context) => AlertDialog(
            title: Text("Game Over", textAlign: TextAlign.center),
            content: Text(
              winnerText,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: Text("Hide"),
              ),
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                  _resetGame();
                },
                child: Text("Play Again"),
              ),
            ],
          ),
    );
  }

  // Reset the game
  void _resetGame() {
    setState(() {
      board = List.filled(9, "");
      isXturn = true;
      winner = "";
      winningTiles = [];
      overlayOpacity = 0.0;
    });
  }

  // Player Info Card Widget (Now Highlights Active Player)
  Widget _playerCard(String playerName, String avatarPath, bool isActive) {
    return Container(
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        color:
            isActive
                ? Colors.blueAccent.withOpacity(0.8)
                : Colors.black.withOpacity(0.7),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(color: Colors.blueAccent.withOpacity(0.5), blurRadius: 6),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(radius: 22, backgroundImage: AssetImage(avatarPath)),
          SizedBox(width: 8),
          Text(
            playerName,
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
