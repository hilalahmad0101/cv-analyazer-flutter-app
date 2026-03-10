import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:smartcvanalyazer/core/constants/app_colors.dart';
import 'package:smartcvanalyazer/core/services/auth_service.dart';
import 'package:smartcvanalyazer/features/splash/presentation/widgets/logo_widget.dart';
import 'package:smartcvanalyazer/features/splash/presentation/widgets/loading_indicator_widget.dart';
import 'package:smartcvanalyazer/features/auth/presentation/pages/login_page.dart';
import 'package:smartcvanalyazer/features/dashboard/presentation/pages/dashboard_page.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    _checkAuthAndNavigate();
  }

  void _checkAuthAndNavigate() async {
    // Show splash for at least 3 seconds
    await Future.delayed(const Duration(seconds: 3));

    if (!mounted) return;

    final authService = Provider.of<AuthService>(context, listen: false);

    if (authService.isAuthenticated) {
      // User is already logged in, go to Dashboard
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => const DashboardPage()),
      );
    } else {
      // User is not logged in, go to Login
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => const LoginPage()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    bool isLight = Theme.of(context).brightness == Brightness.light;

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: isLight
                ? [
                    AppColors.primary.withOpacity(0.08),
                    AppColors.backgroundLight,
                    AppColors.purple600.withOpacity(0.05),
                  ]
                : [
                    AppColors.backgroundDark,
                    AppColors.backgroundDark,
                    AppColors.primary.withOpacity(0.15),
                  ],
          ),
        ),
        child: Stack(
          children: [
            _buildDecorativeCircle(
              context,
              top: -60,
              right: -60,
              size: 250,
              color: AppColors.primary.withOpacity(0.05),
            ),
            _buildDecorativeCircle(
              context,
              bottom: -40,
              left: -40,
              size: 300,
              color: AppColors.purple600.withOpacity(0.05),
            ),
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24.0,
                  vertical: 48.0,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Spacer(),
                    const LogoWidget(),
                    const Spacer(),
                    const LoadingIndicatorWidget(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDecorativeCircle(
    BuildContext context, {
    double? top,
    double? right,
    double? bottom,
    double? left,
    required double size,
    required Color color,
  }) {
    return Positioned(
      top: top,
      right: right,
      bottom: bottom,
      left: left,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(shape: BoxShape.circle, color: color),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 70, sigmaY: 70),
          child: Container(color: Colors.transparent),
        ),
      ),
    );
  }
}
