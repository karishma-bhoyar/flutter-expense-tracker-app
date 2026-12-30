import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_expense_tracker_app/app/routes/app_router.dart';
import 'package:flutter_expense_tracker_app/core/di/injection.dart';
import 'package:flutter_expense_tracker_app/core/storage/token_storage.dart';
import 'package:flutter_expense_tracker_app/core/theme/app_colors.dart';
import 'package:flutter_expense_tracker_app/core/theme/app_text_styles.dart';
import 'package:flutter_expense_tracker_app/features/shared/widgets/app_wallet_logo.dart';

@RoutePage()
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateNext();
  }

  Future<void> _navigateNext() async {
    await Future<void>.delayed(const Duration(milliseconds: 1500));
    String? token;
    try {
      token = await sl<TokenStorage>().getToken();
    } catch (_) {
      token = null;
    }

    if (!mounted) return;
    if (token != null && token.isNotEmpty) {
      context.router.replaceAll([const DashboardRoute()]);
    } else {
      context.router.replaceAll([const LoginRoute()]);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final titleColor = isDark ? AppColors.white : AppColors.textPrimary;
    final subtitleColor = isDark
        ? Colors.grey.shade400
        : AppColors.textSecondary;

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkScaffold : AppColors.background,
      body: Stack(
        children: [
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            height: 140,
            child: CustomPaint(
              painter: _BottomWavePainter(
                color: isDark
                    ? AppColors.primary.withValues(alpha: 0.14)
                    : AppColors.waveLavender,
              ),
            ),
          ),
          SafeArea(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const AppWalletLogo(size: 82),
                    const SizedBox(height: 22),
                    Text(
                      'Expense Tracker',
                      style: AppTextStyles.heading.copyWith(
                        fontSize: 25,
                        color: titleColor,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Track your expenses easily',
                      style: AppTextStyles.subtitle.copyWith(
                        color: subtitleColor,
                      ),
                    ),
                    const SizedBox(height: 30),
                    SizedBox(
                      height: 30,
                      width: 30,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.8,
                        color: AppColors.primary,
                        backgroundColor: isDark
                            ? AppColors.darkBorder
                            : AppColors.lightPurple,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BottomWavePainter extends CustomPainter {
  final Color color;

  const _BottomWavePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;
    final path = Path()
      ..moveTo(0, size.height * 0.45)
      ..quadraticBezierTo(
        size.width * 0.25,
        size.height * 0.72,
        size.width * 0.55,
        size.height * 0.42,
      )
      ..quadraticBezierTo(
        size.width * 0.82,
        size.height * 0.16,
        size.width,
        size.height * 0.35,
      )
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _BottomWavePainter oldDelegate) =>
      oldDelegate.color != color;
}
