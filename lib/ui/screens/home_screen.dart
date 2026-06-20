import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:ludo_app/ui/screens/game_screen.dart';
import 'package:ludo_app/ui/theme/app_colors.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColors.background, AppColors.surface],
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Logo / Title
              Text(
                "LUDO",
                style: Theme.of(context).textTheme.displayLarge?.copyWith(
                  fontWeight: FontWeight.w900,
                  color: AppColors.primary,
                  letterSpacing: 8,
                  shadows: [
                    BoxShadow(
                      color: AppColors.primary.withValues(alpha: 0.5),
                      blurRadius: 20,
                      spreadRadius: 5,
                    ),
                  ],
                ),
              ).animate().fadeIn(duration: 800.ms).scale(delay: 200.ms),
              
              Text(
                "PREMIUM",
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: AppColors.textSecondary,
                  letterSpacing: 4,
                ),
              ).animate().fadeIn(delay: 500.ms).slideY(begin: 0.5, end: 0),

              const SizedBox(height: 80),

              // Play Button
              _buildMenuButton(
                context,
                label: "PLAY GAME",
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (context) => const GameScreen()),
                  );
                },
                color: AppColors.primary,
              ).animate().fadeIn(delay: 800.ms).slideY(begin: 0.5, end: 0),

              const SizedBox(height: 20),

              // Settings Button (Placeholder)
              _buildMenuButton(
                context,
                label: "SETTINGS",
                onTap: () {},
                color: AppColors.surface,
                isOutlined: true,
              ).animate().fadeIn(delay: 1000.ms).slideY(begin: 0.5, end: 0),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMenuButton(
    BuildContext context, {
    required String label,
    required VoidCallback onTap,
    required Color color,
    bool isOutlined = false,
  }) {
    return Container(
      width: 200,
      height: 60,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        boxShadow: isOutlined
            ? []
            : [
                BoxShadow(
                  color: color.withValues(alpha: 0.4),
                  blurRadius: 20,
                  offset: const Offset(0, 5),
                ),
              ],
      ),
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: isOutlined ? Colors.transparent : color,
          foregroundColor: isOutlined ? AppColors.textPrimary : Colors.white,
          side: isOutlined ? const BorderSide(color: AppColors.glassBorder, width: 2) : null,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
          elevation: 0,
        ),
        child: Text(
          label,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.5,
          ),
        ),
      ),
    );
  }
}
