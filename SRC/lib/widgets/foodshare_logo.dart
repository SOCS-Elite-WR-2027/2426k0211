import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class FoodShareLogo extends StatelessWidget {
  final double size;
  final bool showText;
  final bool lightMode;

  const FoodShareLogo({
    super.key,
    this.size = 56,
    this.showText = false,
    this.lightMode = false,
  });

  @override
  Widget build(BuildContext context) {
    final badge = Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.primaryLight,
            AppColors.primaryGreen,
            AppColors.primaryDark,
          ],
        ),
        borderRadius: BorderRadius.circular(size * 0.28),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryGreen.withValues(alpha: 0.24),
            blurRadius: size * 0.25,
            offset: Offset(0, size * 0.08),
          ),
        ],
      ),
      child: CustomPaint(
        painter: _FoodShareMarkPainter(),
      ),
    );

    if (!showText) return badge;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        badge,
        SizedBox(width: size * 0.24),
        Flexible(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'FoodShare',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: size * 0.42,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.4,
                  color: lightMode ? Colors.white : AppColors.primaryDark,
                ),
              ),
              Text(
                'Share Food, Save Lives',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: size * 0.22,
                  fontWeight: FontWeight.w500,
                  color: lightMode
                      ? Colors.white.withValues(alpha: 0.85)
                      : AppColors.textMuted,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _FoodShareMarkPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final whitePaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final softMintPaint = Paint()
      ..color = const Color(0xFFC8E6C9)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    // 1. Fresh leaf above the bowl (representing fresh, safe food)
    final leafPath = Path()
      ..moveTo(w * 0.50, h * 0.16)
      ..quadraticBezierTo(w * 0.69, h * 0.19, w * 0.64, h * 0.37)
      ..quadraticBezierTo(w * 0.48, h * 0.41, w * 0.44, h * 0.28)
      ..quadraticBezierTo(w * 0.45, h * 0.20, w * 0.50, h * 0.16)
      ..close();
    canvas.drawPath(leafPath, softMintPaint);

    // Small companion sprout
    final sproutPath = Path()
      ..moveTo(w * 0.36, h * 0.24)
      ..quadraticBezierTo(w * 0.45, h * 0.24, w * 0.47, h * 0.37)
      ..quadraticBezierTo(w * 0.36, h * 0.37, w * 0.36, h * 0.24)
      ..close();
    canvas.drawPath(sproutPath, whitePaint);

    // 2. Sharing food bowl in the center
    final bowlPath = Path()
      ..moveTo(w * 0.24, h * 0.43)
      ..lineTo(w * 0.76, h * 0.43)
      ..quadraticBezierTo(w * 0.74, h * 0.66, w * 0.50, h * 0.67)
      ..quadraticBezierTo(w * 0.26, h * 0.66, w * 0.24, h * 0.43)
      ..close();
    canvas.drawPath(bowlPath, whitePaint);

    // 3. Helping hands cradling the bowl underneath
    final handStroke = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.065
      ..strokeCap = StrokeCap.round
      ..isAntiAlias = true;

    final leftHand = Path()
      ..moveTo(w * 0.18, h * 0.62)
      ..quadraticBezierTo(w * 0.26, h * 0.80, w * 0.48, h * 0.80);
    canvas.drawPath(leftHand, handStroke);

    final rightHand = Path()
      ..moveTo(w * 0.82, h * 0.62)
      ..quadraticBezierTo(w * 0.74, h * 0.80, w * 0.52, h * 0.80);
    canvas.drawPath(rightHand, handStroke);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
