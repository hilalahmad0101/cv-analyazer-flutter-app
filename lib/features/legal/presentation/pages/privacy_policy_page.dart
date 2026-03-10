import 'package:flutter/material.dart';
import 'package:smartcvanalyazer/core/constants/app_colors.dart';

class PrivacyPolicyPage extends StatelessWidget {
  const PrivacyPolicyPage({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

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
          'Privacy Policy',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Section
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Icon(
                    Icons.verified_user_outlined,
                    color: AppColors.primary,
                    size: 32,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'SmartCV Privacy',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Last Updated: October 2023',
                        style: TextStyle(
                          fontSize: 13,
                          color: AppColors.slate500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Container(
              height: 4,
              width: 80,
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'At SmartCV Analyzer, your career privacy is our top priority. We are committed to protecting the professional and personal information you entrust to our AI-powered platform.',
              style: TextStyle(
                fontSize: 15,
                height: 1.6,
                color: isDark ? AppColors.slate400 : AppColors.slate600,
              ),
            ),
            const SizedBox(height: 40),

            // Data Collection
            _buildSection(
              title: 'Data Collection',
              icon: Icons.storage_outlined,
              content:
                  'SmartCV Analyzer collects information that you provide directly to us when you upload your CV, create an account, or communicate with our support team. This includes:',
              isDark: isDark,
              extra: Column(
                children: [
                  const SizedBox(height: 16),
                  _buildListItem('Full name and contact information', isDark),
                  _buildListItem(
                    'Professional work history and education',
                    isDark,
                  ),
                  _buildListItem(
                    'Skills, certifications, and project details',
                    isDark,
                  ),
                  _buildListItem(
                    'Social media profile links (e.g., LinkedIn)',
                    isDark,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),

            // How We Use Data
            _buildSectionHeader(
              'How We Use Your Data',
              Icons.psychology_outlined,
            ),
            const SizedBox(height: 12),
            Text(
              'We process your data using proprietary AI models to provide career optimization services, including:',
              style: TextStyle(
                fontSize: 14,
                height: 1.5,
                color: isDark ? AppColors.slate400 : AppColors.slate600,
              ),
            ),
            const SizedBox(height: 16),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 1,
              childAspectRatio: 5,
              mainAxisSpacing: 12,
              children: [
                _buildGridItem('CV content analysis & scoring'),
                _buildGridItem('Keyword optimization'),
                _buildGridItem('Personalized career coaching'),
                _buildGridItem('Job market alignment checks'),
              ],
            ),

            const SizedBox(height: 40),

            // Data Protection
            _buildSectionHeader('Data Protection', Icons.security_outlined),
            const SizedBox(height: 12),
            Text(
              'Your documents are encrypted using AES-256 standards both at rest and in transit. We do not sell your personal data to third-party advertisers. Our AI models are trained on anonymized datasets to ensure your specific identity is never exposed during the learning process.',
              style: TextStyle(
                fontSize: 14,
                height: 1.6,
                color: isDark ? AppColors.slate400 : AppColors.slate600,
              ),
            ),

            const SizedBox(height: 32),

            // Your Rights
            _buildSectionHeader('Your Rights', Icons.person_search_outlined),
            const SizedBox(height: 12),
            Text(
              'Under GDPR and CCPA, you have the right to access, correct, or delete your personal information at any time. You can request a full data export or account deletion directly through the application settings.',
              style: TextStyle(
                fontSize: 14,
                height: 1.6,
                color: isDark ? AppColors.slate400 : AppColors.slate600,
              ),
            ),

            const SizedBox(height: 48),

            // Footer
            const Divider(),
            const SizedBox(height: 32),
            Center(
              child: Column(
                children: [
                  Text(
                    'Have questions about our privacy practices?',
                    style: TextStyle(color: AppColors.slate500, fontSize: 13),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.mail_outline, size: 20),
                    label: const Text('Contact Privacy Team'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 16,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      elevation: 8,
                      shadowColor: AppColors.primary.withOpacity(0.3),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 48),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, IconData icon) {
    return Row(
      children: [
        Icon(icon, color: AppColors.primary, size: 24),
        const SizedBox(width: 8),
        Text(
          title,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  Widget _buildSection({
    required String title,
    required IconData icon,
    required String content,
    required bool isDark,
    Widget? extra,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader(title, icon),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: isDark ? AppColors.slate900.withOpacity(0.5) : Colors.white,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: isDark ? AppColors.slate800 : AppColors.slate100,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                content,
                style: TextStyle(
                  fontSize: 14,
                  height: 1.5,
                  color: isDark ? AppColors.slate400 : AppColors.slate600,
                ),
              ),
              if (extra != null) extra,
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildListItem(String text, bool isDark) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Container(
            width: 4,
            height: 4,
            decoration: const BoxDecoration(
              color: AppColors.slate400,
              shape: BoxShape.circle,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            style: TextStyle(fontSize: 13, color: AppColors.slate500),
          ),
        ),
      ],
    );
  }

  Widget _buildGridItem(String text) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.primary.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.primary.withOpacity(0.1)),
      ),
      child: Row(
        children: [
          const Icon(Icons.check_circle, color: AppColors.primary, size: 16),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }
}
