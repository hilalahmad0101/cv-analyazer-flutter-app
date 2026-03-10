import 'package:flutter/material.dart';
import 'package:smartcvanalyazer/core/constants/app_colors.dart';

class SocialLoginButton extends StatelessWidget {
  final VoidCallback onPressed;

  const SocialLoginButton({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        height: 52,
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF1E293B) : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isDark ? AppColors.slate700 : AppColors.slate200,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.network(
              'https://lh3.googleusercontent.com/aida-public/AB6AXuAF_Kh1RalQIaBvKBMZGCG4HykXG0RH7ql9_9aDpzd-qUM19f35dcHvYKW0UskOq3gYu7QG2hCUM0-ZLPOLSjg2RC7ghM1pFZPO6sbeM4yXokDtiHtZzOt_UkzQW8EG_cPy7N4S7FXMCh01pDEBbcKMVvtVVvHq-GkRJvh-n0rOd_nm6_mc1QT5d1Nnw3tHYLk3DWzH4mQyk0rXdalBOi30S0m6unySMIl32NCnL29PQebBUYijrAd8qK0cUg1ebmnlie4XolS4TL1j',
              width: 20,
              height: 20,
            ),
            const SizedBox(width: 12),
            Text(
              'Google',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: isDark ? Colors.white : AppColors.slate900,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
