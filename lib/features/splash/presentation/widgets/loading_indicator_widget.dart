import 'package:flutter/material.dart';
import 'package:smartcvanalyazer/core/constants/app_colors.dart';

class LoadingIndicatorWidget extends StatelessWidget {
  final double progress;

  const LoadingIndicatorWidget({super.key, this.progress = 0.65});

  @override
  Widget build(BuildContext context) {
    bool isLight = Theme.of(context).brightness == Brightness.light;

    return Container(
      width: 300,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'INITIALIZING AI ENGINE',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.5,
                  color: isLight ? AppColors.slate500 : AppColors.slate400,
                ),
              ),
              Text(
                '${(progress * 100).toInt()}%',
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          // Progress Bar
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 6,
              backgroundColor: isLight
                  ? AppColors.slate200
                  : AppColors.slate700,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'POWERED BY SMART-CV OPTIMIZATION ENGINE v2.0',
            style: TextStyle(
              fontSize: 9,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.5,
              color: isLight ? AppColors.slate400 : AppColors.slate500,
            ),
          ),
        ],
      ),
    );
  }
}
