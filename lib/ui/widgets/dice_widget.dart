import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:ludo_app/ui/theme/app_colors.dart';

class DiceWidget extends StatelessWidget {
  final int value;
  final bool isRolling;
  final VoidCallback? onTap;
  final double size;
  final Color? color;

  const DiceWidget({
    super.key,
    required this.value,
    this.isRolling = false,
    this.onTap,
    this.size = 60,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: isRolling
          ? _buildRollingDice()
          : _buildStaticDice(),
    );
  }

  Widget _buildRollingDice() {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color ?? AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: (color ?? AppColors.primary).withValues(alpha: 0.5),
            blurRadius: 20,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Center(
        child: Icon(Icons.casino, size: size * 0.6, color: Colors.white)
            .animate(onPlay: (c) => c.repeat())
            .rotate(duration: 300.ms, curve: Curves.easeInOut)
            .scale(begin: const Offset(0.8, 0.8), end: const Offset(1.1, 1.1), duration: 300.ms, curve: Curves.easeInOut),
      ),
    );
  }

  Widget _buildStaticDice() {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color ?? AppColors.primary, width: 2),
        boxShadow: [
          BoxShadow(
            color: (color ?? AppColors.primary).withValues(alpha: 0.5),
            blurRadius: 15,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Center(
        child: _buildDiceDots(value),
      ),
    ).animate(key: ValueKey(value)).scale(duration: 200.ms, curve: Curves.elasticOut);
  }

  Widget _buildDiceDots(int value) {
    // Simple text for now, can replace with dots layout
    return Text(
      value.toString(),
      style: const TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
    );
  }
}
