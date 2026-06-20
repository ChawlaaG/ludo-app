import 'dart:ui';
import 'package:ludo_app/ui/theme/app_colors.dart';

enum PlayerType { red, green, yellow, blue }

class Player {
  final PlayerType type;
  final Color color;
  final Color neonColor;

  const Player({
    required this.type,
    required this.color,
    required this.neonColor,
  });

  static const Player red = Player(
    type: PlayerType.red,
    color: AppColors.redPlayer,
    neonColor: AppColors.redPlayer, // Can adjust for neon
  );

  static const Player green = Player(
    type: PlayerType.green,
    color: AppColors.greenPlayer,
    neonColor: AppColors.greenPlayer,
  );

  static const Player yellow = Player(
    type: PlayerType.yellow,
    color: AppColors.yellowPlayer,
    neonColor: AppColors.yellowPlayer,
  );

  static const Player blue = Player(
    type: PlayerType.blue,
    color: AppColors.bluePlayer,
    neonColor: AppColors.bluePlayerNeon,
  );
}
