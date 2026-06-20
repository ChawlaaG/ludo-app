import 'dart:async';
import 'dart:math';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'ludo_rules.dart';
import 'player.dart';
import 'token.dart';

part 'game_state.g.dart';

@riverpod
class GameState extends _$GameState {
  @override
  GameModel build() {
    return GameModel.initial();
  }

  Future<void> rollDice() async {
    if (state.isDiceRolled || state.isRolling) return;

    // Start rolling animation
    state = state.copyWith(isRolling: true);
    
    // Wait for animation
    await Future.delayed(const Duration(milliseconds: 500));

    int result = Random().nextInt(6) + 1;
    
    // Check if move is possible
    bool canMove = false;
    for (var token in state.tokens) {
      if (token.playerType == state.currentPlayer && LudoRules.canMove(token, result)) {
        canMove = true;
        break;
      }
    }

    state = state.copyWith(
      diceValue: result,
      isDiceRolled: true,
      isRolling: false,
    );

    if (!canMove) {
      // Auto pass turn if no move possible
      await Future.delayed(const Duration(milliseconds: 1000));
      if (result != 6) {
         _nextTurn();
      } else {
        state = state.copyWith(isDiceRolled: false);
      }
    }
  }

  void moveToken(Token token) {
    if (!state.isDiceRolled) return;
    if (token.playerType != state.currentPlayer) return;
    
    if (!LudoRules.canMove(token, state.diceValue)) return;

    final newToken = LudoRules.move(token, state.diceValue);
    
    // Update token in list
    List<Token> newTokens = [...state.tokens];
    int index = newTokens.indexWhere((t) => t.id == token.id);
    newTokens[index] = newToken;

    // Check for Win Condition
    bool hasWon = false;
    if (newToken.state == TokenState.winning) {
      int winningCount = newTokens.where((t) => t.playerType == token.playerType && t.state == TokenState.winning).length;
      if (winningCount == 4) {
        hasWon = true;
      }
    }

    state = state.copyWith(
      tokens: newTokens,
      isDiceRolled: false,
    );
    
    if (hasWon) {
      state = state.copyWith(winner: token.playerType);
    } else if (state.diceValue != 6) {
      _nextTurn();
    } else {
      // Roll again
    }
  }

  void resetGame() {
    state = GameModel.initial();
  }

  void _nextTurn() {
    int nextIndex = (state.currentPlayer.index + 1) % PlayerType.values.length;
    state = state.copyWith(
      currentPlayer: PlayerType.values[nextIndex],
      isDiceRolled: false,
      isRolling: false,
      diceValue: 1,
    );
  }
}

class GameModel {
  final PlayerType currentPlayer;
  final int diceValue;
  final List<Token> tokens;
  final bool isDiceRolled;
  final bool isRolling;
  final PlayerType? winner;

  const GameModel({
    required this.currentPlayer,
    required this.diceValue,
    required this.tokens,
    required this.isDiceRolled,
    required this.isRolling,
    this.winner,
  });

  GameModel copyWith({
    PlayerType? currentPlayer,
    int? diceValue,
    List<Token>? tokens,
    bool? isDiceRolled,
    bool? isRolling,
    PlayerType? winner,
  }) {
    return GameModel(
      currentPlayer: currentPlayer ?? this.currentPlayer,
      diceValue: diceValue ?? this.diceValue,
      tokens: tokens ?? this.tokens,
      isDiceRolled: isDiceRolled ?? this.isDiceRolled,
      isRolling: isRolling ?? this.isRolling,
      winner: winner ?? this.winner,
    );
  }

  factory GameModel.initial() {
    List<Token> allTokens = [];
    for (var player in PlayerType.values) {
      for (int i = 0; i < 4; i++) {
        allTokens.add(Token(
          id: '${player.name}_$i',
          playerType: player,
          homeIndex: i,
        ));
      }
    }
    return GameModel(
      currentPlayer: PlayerType.red,
      diceValue: 1,
      tokens: allTokens,
      isDiceRolled: false,
      isRolling: false,
    );
  }
}
