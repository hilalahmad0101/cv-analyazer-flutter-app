import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:smartcvanalyazer/core/constants/app_colors.dart';
import '../../data/models/cv_analysis_model.dart';

class AnalysisDetailsPage extends StatelessWidget {
  final CVAnalysis analysis;

  const AnalysisDetailsPage({super.key, required this.analysis});

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final String uploadDateStr = analysis.date != null
        ? "${analysis.date!.day}/${analysis.date!.month}/${analysis.date!.year}"
        : "Recently";

    return Scaffold(
      backgroundColor: isDark
          ? AppColors.backgroundDark
          : AppColors.backgroundLight,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: GestureDetector(
            onTap: () => Navigator.of(context).pop(),
            child: Container(
              decoration: BoxDecoration(
                color: isDark ? AppColors.slate800 : Colors.white,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.arrow_back_ios_new, size: 16),
            ),
          ),
        ),
        title: const Text(
          'Analysis Details',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          children: [
            const SizedBox(height: 24),
            // Header
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(
                            Icons.description,
                            color: AppColors.primary,
                            size: 16,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              analysis.fileName ?? "Untitled Document",
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Uploaded on $uploadDateStr',
                        style: TextStyle(
                          fontSize: 12,
                          color: isDark
                              ? AppColors.slate500
                              : AppColors.slate400,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF10B981).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    analysis.status.toUpperCase(),
                    style: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF10B981),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 40),
            _buildLargeScoreIndicator(analysis.score, isDark),
            const SizedBox(height: 40),

            // Skills Card
            _buildDetailCard(
              title: 'Skills Match',
              subtitle: '${analysis.skills.length} Core skills identified',
              percentage: '80%', // Static in mock
              icon: Icons.bolt,
              iconColor: Colors.blue,
              isDark: isDark,
              extra: Wrap(
                spacing: 8,
                runSpacing: 8,
                children: analysis.skills
                    .map((skill) => _buildTag(skill, isDark))
                    .toList(),
              ),
            ),
            const SizedBox(height: 16),

            // Keywords
            _buildDetailCard(
              title: 'Key Terms',
              subtitle: 'Detected in industry context',
              percentage: '92%',
              icon: Icons.vpn_key_outlined,
              iconColor: Colors.purple,
              isDark: isDark,
              extra: Wrap(
                spacing: 8,
                runSpacing: 8,
                children: analysis.keywords
                    .map((kw) => _buildTag(kw, isDark))
                    .toList(),
              ),
            ),
            const SizedBox(height: 16),

            // ATS Readability
            _buildDetailCard(
              title: 'ATS Readability',
              subtitle: analysis.atsReadability,
              percentage: '100%',
              icon: Icons.visibility_outlined,
              iconColor: const Color(0xFF10B981),
              isDark: isDark,
            ),

            const SizedBox(height: 40),

            // Suggestions Title
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Expert Recommendations',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 16),

            // Suggestions List
            ...analysis.suggestions
                .map((s) => _buildSuggestionItem(s, isDark))
                .toList(),

            const SizedBox(height: 48),
          ],
        ),
      ),
    );
  }

  Widget _buildSuggestionItem(Map<String, String> suggestion, bool isDark) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? AppColors.slate900 : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.primary.withOpacity(0.1)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.lightbulb_outline,
            color: AppColors.primary,
            size: 20,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  suggestion['type'] ?? 'Suggestion',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  suggestion['message'] ?? '',
                  style: TextStyle(fontSize: 13, color: AppColors.slate500),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLargeScoreIndicator(int score, bool isDark) {
    return Column(
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            SizedBox(
              width: 200,
              height: 200,
              child: CustomPaint(
                painter: _LargeScoreCirclePainter(
                  score: score,
                  color: AppColors.primary,
                  backgroundColor: isDark
                      ? AppColors.slate800
                      : AppColors.slate200,
                ),
              ),
            ),
            Column(
              children: [
                Text(
                  '$score',
                  style: const TextStyle(
                    fontSize: 64,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'SCORE',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 2,
                    color: AppColors.slate500,
                  ),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 24),
        const Text(
          'Your profile analysis is complete.',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: AppColors.slate500,
          ),
        ),
      ],
    );
  }

  Widget _buildDetailCard({
    required String title,
    required String subtitle,
    required String percentage,
    required IconData icon,
    required Color iconColor,
    required bool isDark,
    Widget? extra,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? AppColors.slate900 : Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.primary.withOpacity(0.05)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                height: 48,
                width: 48,
                decoration: BoxDecoration(
                  color: iconColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(icon, color: iconColor),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    Text(
                      subtitle,
                      style: TextStyle(fontSize: 12, color: AppColors.slate500),
                    ),
                  ],
                ),
              ),
              Text(
                percentage,
                style: TextStyle(
                  color: iconColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ],
          ),
          if (extra != null) ...[const SizedBox(height: 16), extra],
        ],
      ),
    );
  }

  Widget _buildTag(String label, bool isDark) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: isDark ? AppColors.slate800 : AppColors.backgroundLight,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w500),
      ),
    );
  }
}

class _LargeScoreCirclePainter extends CustomPainter {
  final int score;
  final Color color;
  final Color backgroundColor;

  _LargeScoreCirclePainter({
    required this.score,
    required this.color,
    required this.backgroundColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final double strokeWidth = 14.0;
    final Offset center = Offset(size.width / 2, size.height / 2);
    final double radius = (size.width - strokeWidth) / 2;

    final Paint bgPaint = Paint()
      ..color = backgroundColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;

    canvas.drawCircle(center, radius, bgPaint);

    final Paint scorePaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    final double sweepAngle = (score / 100) * 2 * math.pi;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,
      sweepAngle,
      false,
      scorePaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
