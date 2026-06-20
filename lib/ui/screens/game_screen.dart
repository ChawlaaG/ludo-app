import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ludo_app/core/audio_manager.dart';
import 'package:ludo_app/game/game_state.dart';
import 'package:ludo_app/game/player.dart';
import 'package:ludo_app/game/token.dart';
import 'package:ludo_app/ui/screens/game_over_screen.dart';
import 'package:ludo_app/ui/theme/app_colors.dart';
import 'package:ludo_app/ui/utils/board_layout_helper.dart';
import 'package:ludo_app/ui/widgets/dice_widget.dart';
import 'package:ludo_app/ui/widgets/game_board.dart';
import 'package:ludo_app/ui/widgets/player_panel.dart';
import 'package:ludo_app/ui/widgets/token_widget.dart';

class GameScreen extends ConsumerWidget {
  const GameScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final gameState = ref.watch(gameStateProvider);

    // Listen for game events
    ref.listen(gameStateProvider, (previous, next) {
      // Win condition
      if (next.winner != null && previous?.winner != next.winner) {
        AudioManager.playWin();
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (context) => GameOverScreen(
            winner: next.winner!,
            onRestart: () {
              ref.read(gameStateProvider.notifier).resetGame();
            },
          ),
        );
      }
      
      // Dice Roll Sound
      if (next.isDiceRolled && (previous?.isDiceRolled == false || previous?.diceValue != next.diceValue)) {
        AudioManager.playRollDice();
      }
      
      // Move Sound (Check if any token changed position)
      // This is a bit expensive to check every time, but fine for 16 tokens
      // A better way is to have an event stream, but state diffing works
      if (previous != null) {
        bool moved = false;
        for (int i = 0; i < next.tokens.length; i++) {
          if (next.tokens[i].position != previous.tokens[i].position) {
            moved = true;
            break;
          }
        }
        if (moved) {
          AudioManager.playMove();
        }
      }
    });

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColors.background, AppColors.surface],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Top Panels (Red & Green)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildPlayerPanel(context, ref, gameState, PlayerType.red, "Player 1"),
                    _buildPlayerPanel(context, ref, gameState, PlayerType.green, "Player 2"),
                  ],
                ),
              ),

              // Game Board Area
              Expanded(
                child: Center(
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      double boardSize = constraints.maxWidth < constraints.maxHeight
                          ? constraints.maxWidth
                          : constraints.maxHeight;
                      boardSize -= 16; // Margin

                      return SizedBox(
                        width: boardSize,
                        height: boardSize,
                        child: Stack(
                          children: [
                            const GameBoard(),
                            
                            // Tokens
                            ...gameState.tokens.map((token) {
                              return _buildToken(
                                token, 
                                boardSize, 
                                gameState.currentPlayer == token.playerType,
                                () => ref.read(gameStateProvider.notifier).moveToken(token),
                              );
                            }),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ),

              // Bottom Panels (Blue & Yellow)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildPlayerPanel(context, ref, gameState, PlayerType.blue, "Player 4"),
                    _buildPlayerPanel(context, ref, gameState, PlayerType.yellow, "Player 3"),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPlayerPanel(BuildContext context, WidgetRef ref, GameModel gameState, PlayerType type, String name) {
    bool isMyTurn = gameState.currentPlayer == type;
    // Only show rolling animation if it's my turn AND dice is currently rolling
    bool isRolling = isMyTurn && gameState.isDiceRolled == false; 
    // Wait, isDiceRolled means "has the dice been rolled for this turn?".
    // If false, we are waiting to roll.
    // If true, we have a value.
    // The animation should play WHEN rolling.
    // We need a transient state for "rolling animation in progress".
    // For now, let's just use a local state in DiceWidget or a short timer in GameState?
    // Better: The DiceWidget handles the animation trigger.
    // But the user said "dice is just spinning when its a player's turn".
    // My previous code: `isRolling: isMyTurn && gameState.isDiceRolled == false`
    // This means it spins CONSTANTLY while waiting for input. User hates this.
    // Fix: isRolling should be false by default. Only true when actually rolling.
    // We'll pass `isRolling: false` and let the DiceWidget handle the tap animation,
    // OR we add a `isRolling` state to GameState that is true for 500ms.
    
    // Let's use a simple approach: DiceWidget is static. When tapped, it animates.
    // But we need to know when to show the result.
    // Let's change DiceWidget to take a `onTap` that returns a Future?
    // Or just let GameState handle it.
    
    // For now, pass `isRolling: false` to stop constant spinning.
    // The `rollDice` method in GameState should probably trigger a state change.
    // But to fix the immediate "spinning constantly" issue:
    
    return PlayerPanel(
      playerType: type,
      playerName: name,
      isCurrentTurn: isMyTurn,
      diceValue: isMyTurn ? gameState.diceValue : (gameState.winner == type ? 6 : 0), // Show 0 if not turn? Or last roll?
      // Let's show the dice value if it's available.
      isRolling: false, // STOP CONSTANT SPINNING
      onDiceTap: () {
        // Trigger roll
        ref.read(gameStateProvider.notifier).rollDice();
      },
    );
  }


  Widget _buildToken(Token token, double boardSize, bool isCurrentPlayer, VoidCallback onTap) {
    // Calculate position
    Offset offset = BoardLayoutHelper.getTokenOffset(Size(boardSize, boardSize), token.position, token.playerType);
    
    // Adjust for token size (center it in cell)
    double cellSize = boardSize / 15;
    double tokenSize = 24; // From TokenWidget
    double adjustment = (cellSize - tokenSize) / 2;

    return AnimatedPositioned(
      duration: const Duration(milliseconds: 500),
      curve: Curves.bounceOut, // Hopping effect
      left: offset.dx + adjustment,
      top: offset.dy + adjustment,
      child: TokenWidget(
        playerType: token.playerType,
        isDimmed: !isCurrentPlayer,
        onTap: onTap,
      ),
    );
  }

  Color _getPlayerColor(PlayerType type) {
    switch (type) {
      case PlayerType.red: return AppColors.redPlayer;
      case PlayerType.green: return AppColors.greenPlayer;
      case PlayerType.yellow: return AppColors.yellowPlayer;
      case PlayerType.blue: return AppColors.bluePlayerNeon;
    }
  }
}
