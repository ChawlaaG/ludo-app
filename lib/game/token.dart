import 'player.dart';

enum TokenState { home, path, safe, winning }

class Token {
  final String id;
  final PlayerType playerType;
  final int position; // 0-51 for main path, special handling for home stretch
  final TokenState state;
  final int homeIndex; // 0-3 for the 4 tokens

  const Token({
    required this.id,
    required this.playerType,
    this.position = -1, // -1 means in home base
    this.state = TokenState.home,
    required this.homeIndex,
  });

  Token copyWith({
    int? position,
    TokenState? state,
  }) {
    return Token(
      id: id,
      playerType: playerType,
      position: position ?? this.position,
      state: state ?? this.state,
      homeIndex: homeIndex,
    );
  }
}
