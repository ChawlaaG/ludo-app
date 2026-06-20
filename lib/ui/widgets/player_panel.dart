import 'package:flutter/material.dart';
import 'package:ludo_app/game/player.dart';
import 'package:ludo_app/ui/theme/app_colors.dart';
import 'package:ludo_app/ui/widgets/dice_widget.dart';

class PlayerPanel extends StatelessWidget {
  final PlayerType playerType;
  final bool isCurrentTurn;
  final int diceValue;
  final bool isRolling;
  final VoidCallback? onDiceTap;
  final String playerName;

  const PlayerPanel({
    super.key,
    required this.playerType,
    required this.isCurrentTurn,
    required this.diceValue,
    required this.isRolling,
    this.onDiceTap,
    required this.playerName,
  });

  @override
  Widget build(BuildContext context) {
    final color = _getPlayerColor(playerType);
    
    return Container(
      width: 120,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isCurrentTurn ? color : AppColors.glassBorder,
          width: isCurrentTurn ? 3 : 1,
        ),
        boxShadow: isCurrentTurn
            ? [
                BoxShadow(
                  color: color.withValues(alpha: 0.3),
                  blurRadius: 15,
                  spreadRadius: 2,
                )
              ]
            : [],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Avatar / Name
          Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.2),
                  shape: BoxShape.circle,
                  border: Border.all(color: color, width: 2),
                ),
                child: Icon(Icons.person, color: color, size: 20),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  playerName,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          
          // Dice
          DiceWidget(
            value: diceValue,
            isRolling: isRolling,
            onTap: isCurrentTurn ? onDiceTap : null,
            size: 50, // We'll need to update DiceWidget to accept size
            color: color, // And color
          ),
        ],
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
