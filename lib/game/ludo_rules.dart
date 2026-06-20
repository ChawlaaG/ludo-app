import 'player.dart';
import 'token.dart';

class LudoRules {
  // Board configuration
  static const int pathLength = 52;
  
  // Total steps a token takes to reach the center
  static const int totalSteps = 57; // 51 (path) + 6 (home stretch)

  // Starting positions for each player on the main path (0-51)
  static const Map<PlayerType, int> startPositions = {
    PlayerType.red: 0,
    PlayerType.green: 13,
    PlayerType.yellow: 26,
    PlayerType.blue: 39,
  };

  // Safe spots (Globe/Star positions)
  static const List<int> safeSpots = [0, 8, 13, 21, 26, 34, 39, 47];

  // Calculate the position relative to the player's start
  // Returns 0 to 56, where > 50 is home stretch
  static int getRelativePosition(Token token) {
    if (token.state == TokenState.home) return -1;
    if (token.state == TokenState.winning) return 999;
    
    int startPos = startPositions[token.playerType]!;
    int currentPos = token.position;
    
    // If the token is already in the home stretch (we need a way to track this)
    // For simplicity, let's assume token.position stores the absolute board position (0-51)
    // AND we need a separate field or logic for home stretch.
    // Actually, a better way for Ludo is to track "steps taken" instead of absolute position.
    // Let's assume token.position represents "steps taken" from 0 to 57.
    return token.position;
  }

  // Convert steps taken to absolute board position (0-51) for rendering
  static int getBoardPosition(Token token) {
    if (token.position == -1) return -1; // Home base
    if (token.position >= 51) return -1; // Home stretch (handled separately)
    
    int startPos = startPositions[token.playerType]!;
    return (startPos + token.position) % pathLength;
  }

  static bool canMove(Token token, int diceValue) {
    if (token.state == TokenState.winning) return false;
    
    if (token.state == TokenState.home) {
      return diceValue == 6;
    }

    // Check if move exceeds winning position
    if (token.position + diceValue > totalSteps) {
      return false;
    }

    return true;
  }

  static Token move(Token token, int diceValue) {
    if (!canMove(token, diceValue)) return token;

    if (token.state == TokenState.home) {
      // Move out of home to start position (step 0)
      return token.copyWith(
        position: 0,
        state: TokenState.path,
      );
    }

    int newPos = token.position + diceValue;
    TokenState newState = token.state;

    if (newPos == totalSteps) {
      newState = TokenState.winning;
    } else if (newPos > 50) {
      newState = TokenState.safe; // In home stretch
    }

    return token.copyWith(
      position: newPos,
      state: newState,
    );
  }
}

