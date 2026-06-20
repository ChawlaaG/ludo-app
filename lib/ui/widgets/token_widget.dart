import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:ludo_app/game/player.dart';
import 'package:ludo_app/ui/theme/app_colors.dart';

class TokenWidget extends StatelessWidget {
  final PlayerType playerType;
  final bool isDimmed;
  final VoidCallback? onTap;

  const TokenWidget({
    super.key,
    required this.playerType,
    this.isDimmed = false,
    this.onTap,
  });

  Color _getPlayerColor(PlayerType playerType) {
    switch (playerType) {
      case PlayerType.red:
        return AppColors.redPlayer;
      case PlayerType.green:
        return AppColors.greenPlayer;
      case PlayerType.yellow:
        return AppColors.yellowPlayer;
      case PlayerType.blue:
        return AppColors.bluePlayer;
    }
  }

  Color _getNeonColor(PlayerType playerType) {
    switch (playerType) {
      case PlayerType.red:
        return AppColors.redPlayer;
      case PlayerType.green:
        return AppColors.greenPlayer;
      case PlayerType.yellow:
        return AppColors.yellowPlayer;
      case PlayerType.blue:
        return AppColors.bluePlayerNeon;
    }
  }

  @override
  Widget build(BuildContext context) {
    Color color = _getPlayerColor(playerType);
    Color neonColor = _getNeonColor(playerType);

    return GestureDetector(
      onTap: onTap,
      child: Transform(
        transform: Matrix4.identity()
          ..setEntry(3, 2, 0.001) // Perspective
          ..rotateX(-0.5), // Tilt back slightly
        alignment: Alignment.center,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: 24,
          height: 24,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: color,
            boxShadow: [
              BoxShadow(
                color: neonColor.withValues(alpha: isDimmed ? 0.2 : 0.8),
                blurRadius: isDimmed ? 2 : 10,
                spreadRadius: isDimmed ? 0 : 2,
                offset: const Offset(0, 4), // Shadow offset for 3D feel
              ),
            ],
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.8),
              width: 2,
            ),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                color.withValues(alpha: 0.8),
                color,
                color.withValues(alpha: 0.6),
              ],
            ),
          ),
          child: Container(
            margin: const EdgeInsets.all(4),
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.black26,
            ),
          ),
        ),
      ).animate(target: isDimmed ? 0 : 1).scale(duration: 300.ms, curve: Curves.easeInOut),
    );
  }
}
