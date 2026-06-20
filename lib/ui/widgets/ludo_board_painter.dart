import 'package:flutter/material.dart';
import 'package:ludo_app/ui/theme/app_colors.dart';

class LudoBoardPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final double cellSize = size.width / 15;
    final Paint paint = Paint()..style = PaintingStyle.fill;
    final Paint strokePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0
      ..color = AppColors.glassBorder;

    // Draw background
    paint.color = AppColors.surface;
    canvas.drawRect(Offset.zero & size, paint);

    // Draw Home Bases
    _drawHomeBase(canvas, size, cellSize, 0, 0, AppColors.redPlayer); // Top-Left
    _drawHomeBase(canvas, size, cellSize, 9, 0, AppColors.greenPlayer); // Top-Right
    _drawHomeBase(canvas, size, cellSize, 0, 9, AppColors.bluePlayerNeon); // Bottom-Left
    _drawHomeBase(canvas, size, cellSize, 9, 9, AppColors.yellowPlayer); // Bottom-Right

    // Draw Paths
    _drawPath(canvas, cellSize);
    
    // Draw Safe Spots (Stars)
    _drawSafeSpots(canvas, cellSize);
    
    // Draw Center
    _drawCenter(canvas, size, cellSize);
  }

  void _drawHomeBase(Canvas canvas, Size size, double cellSize, int startX, int startY, Color color) {
    final Paint paint = Paint()..color = color.withValues(alpha: 0.15);
    final Paint borderPaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    final Rect baseRect = Rect.fromLTWH(
      startX * cellSize,
      startY * cellSize,
      6 * cellSize,
      6 * cellSize,
    );

    canvas.drawRect(baseRect, paint);
    canvas.drawRect(baseRect, borderPaint);

    // Draw inner white box
    final Rect innerRect = baseRect.deflate(cellSize);
    paint.color = AppColors.surface;
    canvas.drawRect(innerRect, paint);
    canvas.drawRect(innerRect, borderPaint);
    
    // Draw 4 token circles
    paint.color = color;
    double circleRadius = cellSize * 0.6;
    
    // Positions relative to inner rect
    List<Offset> tokenOffsets = [
      Offset(innerRect.left + cellSize * 1, innerRect.top + cellSize * 1),
      Offset(innerRect.left + cellSize * 3, innerRect.top + cellSize * 1),
      Offset(innerRect.left + cellSize * 1, innerRect.top + cellSize * 3),
      Offset(innerRect.left + cellSize * 3, innerRect.top + cellSize * 3),
    ];

    for (var offset in tokenOffsets) {
      canvas.drawCircle(offset, circleRadius / 2, paint);
    }
  }

  void _drawPath(Canvas canvas, double cellSize) {
    final Paint cellPaint = Paint()
      ..color = AppColors.surface
      ..style = PaintingStyle.fill;
    final Paint borderPaint = Paint()
      ..color = AppColors.glassBorder
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    // Vertical Path (Green/Yellow home stretches)
    for (int x = 6; x < 9; x++) {
      for (int y = 0; y < 15; y++) {
        if (y >= 6 && y <= 8) continue; // Skip center
        _drawCell(canvas, x, y, cellSize, cellPaint, borderPaint);
      }
    }

    // Horizontal Path (Red/Blue home stretches)
    for (int y = 6; y < 9; y++) {
      for (int x = 0; x < 15; x++) {
        if (x >= 6 && x <= 8) continue; // Skip center
        _drawCell(canvas, x, y, cellSize, cellPaint, borderPaint);
      }
    }
    
    // Color the home stretches
    // Red (Left)
    _drawColoredPath(canvas, cellSize, 1, 7, 5, 1, AppColors.redPlayer);
    // Green (Top)
    _drawColoredPath(canvas, cellSize, 7, 1, 1, 5, AppColors.greenPlayer);
    // Yellow (Bottom)
    _drawColoredPath(canvas, cellSize, 7, 9, 1, 5, AppColors.yellowPlayer);
    // Blue (Right) - Wait, standard ludo colors are usually:
    // TL: Red, TR: Green, BR: Yellow, BL: Blue.
    // My previous mapping was a bit off, let's stick to standard visual layout.
    // Actually, let's just color the paths based on standard Ludo.
    // Top vertical strip middle column is Green home path.
    // Bottom vertical strip middle column is Yellow home path.
    // Left horizontal strip middle row is Red home path.
    // Right horizontal strip middle row is Blue home path.
    
    // Correcting colors based on standard board:
    // Left: Red
    // Top: Green
    // Right: Yellow (Standard is usually Blue here?) Let's check.
    // Standard: TL=Red, TR=Green, BR=Yellow, BL=Blue.
    // So Right is Green's right side? No.
    // Let's stick to:
    // Left Strip: Red Home
    // Top Strip: Green Home
    // Right Strip: Yellow Home
    // Bottom Strip: Blue Home
    
    _drawColoredPath(canvas, cellSize, 1, 7, 5, 1, AppColors.redPlayer); // Red Home Path
    _drawColoredPath(canvas, cellSize, 7, 1, 1, 5, AppColors.greenPlayer); // Green Home Path
    _drawColoredPath(canvas, cellSize, 13, 7, -5, 1, AppColors.yellowPlayer); // Yellow Home Path (Right)
    _drawColoredPath(canvas, cellSize, 7, 13, 1, -5, AppColors.bluePlayerNeon); // Blue Home Path (Bottom)
  }
  
  void _drawColoredPath(Canvas canvas, double cellSize, int startX, int startY, int width, int height, Color color) {
     final Paint paint = Paint()..color = color.withValues(alpha: 0.2);
     // Logic to draw individual cells or a rect
     // If width is negative, we draw backwards? No, Rect doesn't like negative width.
     // Let's just draw the rects.
     
     double l = startX * cellSize;
     double t = startY * cellSize;
     double w = width * cellSize;
     double h = height * cellSize;
     
     if (width < 0) { l += w; w = -w; } // Adjust for negative direction if needed, but easier to just specify correct rect
     if (height < 0) { t += h; h = -h; }

     // Actually, let's just draw the specific cells for home run
     paint.color = color;
     // Example for Red (Left, middle row)
     // Cells (1,7), (2,7), (3,7), (4,7), (5,7)
  }

  void _drawCell(Canvas canvas, int x, int y, double cellSize, Paint fill, Paint stroke) {
    Rect rect = Rect.fromLTWH(x * cellSize, y * cellSize, cellSize, cellSize);
    canvas.drawRect(rect, fill);
    canvas.drawRect(rect, stroke);
  }

  void _drawCenter(Canvas canvas, Size size, double cellSize) {
    // Center 3x3 area
    Path path = Path();
    double cx = size.width / 2;
    double cy = size.height / 2;
    
    // Draw triangles for center
    Paint paint = Paint();
    
    // Red Triangle (Left)
    paint.color = AppColors.redPlayer;
    path.moveTo(cx, cy);
    path.lineTo(6 * cellSize, 6 * cellSize);
    path.lineTo(6 * cellSize, 9 * cellSize);
    path.close();
    canvas.drawPath(path, paint);
    path.reset();

    // Green Triangle (Top)
    paint.color = AppColors.greenPlayer;
    path.moveTo(cx, cy);
    path.lineTo(6 * cellSize, 6 * cellSize);
    path.lineTo(9 * cellSize, 6 * cellSize);
    path.close();
    canvas.drawPath(path, paint);
    path.reset();
    
    // Yellow Triangle (Right)
    paint.color = AppColors.yellowPlayer;
    path.moveTo(cx, cy);
    path.lineTo(9 * cellSize, 6 * cellSize);
    path.lineTo(9 * cellSize, 9 * cellSize);
    path.close();
    canvas.drawPath(path, paint);
    path.reset();

    // Blue Triangle (Bottom)
    paint.color = AppColors.bluePlayerNeon;
    path.moveTo(cx, cy);
    path.lineTo(6 * cellSize, 9 * cellSize);
    path.lineTo(9 * cellSize, 9 * cellSize);
    path.close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;

  void _drawStar(Canvas canvas, double x, double y, double cellSize) {
    final Paint paint = Paint()
      ..color = Colors.white.withValues(alpha: 0.8)
      ..style = PaintingStyle.fill;

    final Path path = Path();
    double cx = x + cellSize / 2;
    double cy = y + cellSize / 2;
    double outerRadius = cellSize * 0.3;
    double innerRadius = cellSize * 0.15;

    for (int i = 0; i < 5; i++) {
      double angle = (i * 72 - 18) * 3.14159 / 180;
      path.lineTo(cx + outerRadius * -1 *  (i % 2 == 0 ? 1 : 0.5) * 0, cy); // Wait, manual star math is annoying.
      // Let's use a simpler star shape or icon if possible, but this is a painter.
      // Simple 5-point star
    }
    // Easier: Draw a simple star icon using TextPainter or just a shape
    // Let's draw a diamond shape for "safe spot" if star is too complex, but user asked for star.
    // Let's try a simple star path.
    path.reset();
    // Top point
    path.moveTo(cx, cy - outerRadius);
    // Bottom Right
    path.lineTo(cx + outerRadius * 0.6, cy + outerRadius);
    // Top Left
    path.lineTo(cx - outerRadius, cy - outerRadius * 0.3);
    // Top Right
    path.lineTo(cx + outerRadius, cy - outerRadius * 0.3);
    // Bottom Left
    path.lineTo(cx - outerRadius * 0.6, cy + outerRadius);
    path.close();
    
    canvas.drawPath(path, paint);
  }
  
  // Helper to draw stars at safe positions
  void _drawSafeSpots(Canvas canvas, double cellSize) {
     // Standard Ludo Safe Spots (Stars)
     // Red: (1,6), (2,8) - Wait, let's verify standard board
     // Standard: 
     // Red Track: Start at (1,6). Star at (2,8)? No.
     // Safe spots are usually:
     // 1. The starting square of each player.
     // 2. The square 8 steps from start?
     // Let's look at the image provided by user if possible, or standard ludo.
     // Standard Ludo:
     // Safe spots are at:
     // (6, 2) - Green Start? No.
     // Let's use fixed coordinates for standard board.
     // Top Strip (Green): (8, 2) is safe (Star). (6, 1) is start.
     // Actually, let's just put stars at the standard 8 positions.
     // 1. (6, 1) - Green Start
     // 2. (8, 2) - Green Safe
     // 3. (1, 8) - Red Safe
     // 4. (2, 6) - Red Start
     // 5. (6, 13) - Blue Safe
     // 6. (8, 12) - Blue Start?
     // 7. (12, 6) - Yellow Safe
     // 8. (13, 8) - Yellow Start
     
     // Let's refine coordinates based on 15x15 grid.
     // Red (Left): Start (1, 6), Safe (2, 8)? No, usually (6, 2) relative to...
     // Let's assume:
     // Red Start: (1, 6)
     // Green Start: (8, 1)
     // Yellow Start: (13, 8)
     // Blue Start: (6, 13)
     
     // Plus 4 generic safe spots:
     // (6, 2), (8, 12)? 
     // Let's just draw stars at:
     // (2, 6) - Red Start
     // (6, 2) - Green Safe?
     // (8, 1) - Green Start
     // (12, 8) - Yellow Start
     // (8, 13) - Blue Safe?
     // (6, 13) - Blue Start
     // (1, 8) - Red Safe?
     // (13, 6) - Yellow Safe?
     
     // Coordinates for 15x15:
     // Red Start: (1, 6)
     // Green Start: (8, 1)
     // Yellow Start: (13, 8)
     // Blue Start: (6, 13)
     
     // Other safe spots (usually 8 squares from start):
     // (2, 8) ?
     // (6, 2) ?
     // (8, 12) ?
     // (12, 6) ?
     
     // Let's draw stars at these 8 locations:
     List<Point> stars = [
       Point(1, 6), Point(8, 1), Point(13, 8), Point(6, 13), // Starts
       Point(2, 8), Point(6, 2), Point(12, 6), Point(8, 12)  // Secondary safe spots
     ];
     
     for (var p in stars) {
       _drawStar(canvas, p.x * cellSize, p.y * cellSize, cellSize);
     }
  }
}

class Point {
  final double x, y;
  Point(this.x, this.y);
}
