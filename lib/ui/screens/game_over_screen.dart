import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:ludo_app/game/player.dart';
import 'package:ludo_app/ui/theme/app_colors.dart';

class GameOverScreen extends StatelessWidget {
  final PlayerType winner;
  final VoidCallback onRestart;

  const GameOverScreen({
    super.key,
    required this.winner,
    required this.onRestart,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black.withValues(alpha: 0.8),
      body: Center(
        child: Container(
          padding: const EdgeInsets.all(32),
          margin: const EdgeInsets.all(32),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: AppColors.glassBorder, width: 2),
            boxShadow: [
              BoxShadow(
                color: _getWinnerColor(winner).withValues(alpha: 0.5),
                blurRadius: 50,
                spreadRadius: 10,
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.emoji_events, size: 80, color: Colors.amber)
                  .animate(onPlay: (c) => c.repeat())
                  .shimmer(duration: 1200.ms),
              const SizedBox(height: 24),
              Text(
                "GAME OVER",
                style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                "${winner.name.toUpperCase()} WINS!",
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: _getWinnerColor(winner),
                ),
              ).animate().scale(duration: 500.ms, curve: Curves.elasticOut),
              const SizedBox(height: 40),
              ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pop(); // Close dialog
                  onRestart();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
                ),
                child: const Text("PLAY AGAIN"),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Color _getWinnerColor(PlayerType type) {
    switch (type) {
      case PlayerType.red: return AppColors.redPlayer;
      case PlayerType.green: return AppColors.greenPlayer;
      case PlayerType.yellow: return AppColors.yellowPlayer;
      case PlayerType.blue: return AppColors.bluePlayerNeon;
    }
  }
}
