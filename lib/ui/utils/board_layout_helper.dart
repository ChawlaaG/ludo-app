import 'dart:ui';
import 'package:ludo_app/game/player.dart';

class BoardLayoutHelper {
  // Maps path index (0-51) to (x, y) grid coordinates (0-14)
  // This is a simplified mapping, needs to be accurate for Ludo path
  static Offset getCoordinates(int position, PlayerType playerType) {
    // TODO: Implement exact mapping for 52 steps + home stretch
    // For now, returning center to avoid crash
    return const Offset(7, 7);
  }
  
  // Helper to get exact pixel offset for a token
  static Offset getTokenOffset(Size boardSize, int position, PlayerType playerType) {
    double cellSize = boardSize.width / 15;
    Offset gridPos = _getGridPosition(position, playerType);
    return Offset(gridPos.dx * cellSize, gridPos.dy * cellSize);
  }

  static Offset _getGridPosition(int position, PlayerType playerType) {
    // This is the hard part: mapping 0-51 to x,y
    // Let's define the path for Red (starting at 0)
    // 0 is at (1, 6)
    
    // Hardcoding the path for Red (Standard Ludo Path)
    // 0-4: (1,6) -> (5,6)
    // 5: (6,5)
    // ... this is tedious to hardcode but necessary for correct UI
    
    // Let's use a list of points for the main path (52 steps) starting from Red's start
    // Red start is usually at index 0 of the common path?
    // Actually, let's define the path as a list of 52 coordinates.
    
    final List<Offset> mainPath = [
      // Red Home Strip (bottom row, left to right) -> No, standard ludo path:
      // Starts at (1, 6)
      const Offset(1, 6), const Offset(2, 6), const Offset(3, 6), const Offset(4, 6), const Offset(5, 6),
      const Offset(6, 5), const Offset(6, 4), const Offset(6, 3), const Offset(6, 2), const Offset(6, 1), const Offset(6, 0),
      const Offset(7, 0), const Offset(8, 0),
      const Offset(8, 1), const Offset(8, 2), const Offset(8, 3), const Offset(8, 4), const Offset(8, 5),
      const Offset(9, 6), const Offset(10, 6), const Offset(11, 6), const Offset(12, 6), const Offset(13, 6), const Offset(14, 6),
      const Offset(14, 7), const Offset(14, 8),
      const Offset(13, 8), const Offset(12, 8), const Offset(11, 8), const Offset(10, 8), const Offset(9, 8),
      const Offset(8, 9), const Offset(8, 10), const Offset(8, 11), const Offset(8, 12), const Offset(8, 13), const Offset(8, 14),
      const Offset(7, 14), const Offset(6, 14),
      const Offset(6, 13), const Offset(6, 12), const Offset(6, 11), const Offset(6, 10), const Offset(6, 9),
      const Offset(5, 8), const Offset(4, 8), const Offset(3, 8), const Offset(2, 8), const Offset(1, 8), const Offset(0, 8),
      const Offset(0, 7), const Offset(0, 6) // Loop back
    ];
    
    // Adjust for player offset
    // Red starts at index 0
    // Green starts at index 13
    // Yellow starts at index 26
    // Blue starts at index 39
    
    int offset = 0;
    switch (playerType) {
      case PlayerType.red: offset = 0; break;
      case PlayerType.green: offset = 13; break;
      case PlayerType.yellow: offset = 26; break;
      case PlayerType.blue: offset = 39; break;
    }
    
    // Handle Home Base (-1)
    if (position == -1) {
       switch (playerType) {
        case PlayerType.red: return const Offset(2, 2); // Center of Red Base
        case PlayerType.green: return const Offset(11, 2);
        case PlayerType.yellow: return const Offset(11, 11);
        case PlayerType.blue: return const Offset(2, 11);
      }
    }

    // Handle Home Stretch (> 50)
    if (position > 50) {
      int stepsIntoHome = position - 50; // 1 to 6
      // Red Home Stretch: (1, 7) -> (6, 7)
      if (playerType == PlayerType.red) return Offset(1.0 + stepsIntoHome, 7);
      // Green Home Stretch: (7, 1) -> (7, 6)
      if (playerType == PlayerType.green) return Offset(7, 1.0 + stepsIntoHome);
      // Yellow Home Stretch: (13, 7) -> (8, 7)
      if (playerType == PlayerType.yellow) return Offset(13.0 - stepsIntoHome, 7);
      // Blue Home Stretch: (7, 13) -> (7, 8)
      if (playerType == PlayerType.blue) return Offset(7, 13.0 - stepsIntoHome);
    }
    
    int effectiveIndex = (position + offset) % 52;
    return mainPath[effectiveIndex];
  }
}
