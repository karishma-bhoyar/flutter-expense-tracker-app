import 'package:flutter/material.dart';
import 'package:flutter_expense_tracker_app/core/theme/app_colors.dart';

class AppWalletLogo extends StatelessWidget {
  final double size;
  final bool showContainer;

  const AppWalletLogo({
    super.key,
    this.size = 72,
    this.showContainer = false,
  });

  @override
  Widget build(BuildContext context) {
    final wallet = SizedBox(
      width: size,
      height: size * 0.84,
      child: CustomPaint(painter: _WalletPainter()),
    );

    if (!showContainer) {
      return wallet;
    }

    return Container(
      width: size + 24,
      height: size + 24,
      decoration: BoxDecoration(
        color: AppColors.avatarBackground.withValues(alpha: 0.75),
        borderRadius: BorderRadius.circular(22),
      ),
      alignment: Alignment.center,
      child: wallet,
    );
  }
}

class _WalletPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Back flap
    final flapPath = Path()
      ..moveTo(w * 0.14, h * 0.24)
      ..lineTo(w * 0.74, h * 0.04)
      ..quadraticBezierTo(w * 0.84, h * 0.01, w * 0.86, h * 0.12)
      ..lineTo(w * 0.88, h * 0.30)
      ..lineTo(w * 0.14, h * 0.30)
      ..close();

    final flapPaint = Paint()..color = const Color(0xFF8368F4);
    canvas.drawPath(flapPath, flapPaint);

    // Main wallet body
    final bodyRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(0, h * 0.22, w * 0.94, h * 0.76),
      Radius.circular(w * 0.18),
    );
    final bodyPaint = Paint()
      ..shader = const LinearGradient(
        colors: [Color(0xFF6E50EB), Color(0xFF5437CC)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ).createShader(bodyRect.outerRect);
    canvas.drawRRect(bodyRect, bodyPaint);

    // Right clasp strap
    final claspRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(w * 0.64, h * 0.44, w * 0.36, h * 0.30),
      Radius.circular(w * 0.12),
    );
    final claspPaint = Paint()..color = const Color(0xFF8D75F7);
    canvas.drawRRect(claspRect, claspPaint);

    // Clasp button dot
    final dotPaint = Paint()..color = Colors.white;
    canvas.drawCircle(
      Offset(w * 0.77, h * 0.59),
      w * 0.06,
      dotPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
