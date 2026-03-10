import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:smartcvanalyazer/core/constants/app_colors.dart';
import 'package:smartcvanalyazer/core/theme/theme_manager.dart';
import 'package:smartcvanalyazer/core/services/auth_service.dart';
import 'package:smartcvanalyazer/core/services/firestore_service.dart';
import 'package:smartcvanalyazer/features/auth/presentation/pages/login_page.dart';
import 'package:smartcvanalyazer/features/profile/presentation/pages/update_profile_page.dart';
import 'package:smartcvanalyazer/features/legal/presentation/pages/privacy_policy_page.dart';

class SettingsTab extends StatefulWidget {
  const SettingsTab({super.key});

  @override
  State<SettingsTab> createState() => _SettingsTabState();
}

class _SettingsTabState extends State<SettingsTab> {
  bool _pushNotifications = true;

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final authService = Provider.of<AuthService>(context);

    if (!authService.isAuthenticated) {
      return const Center(child: Text('Please log in'));
    }

    return SingleChildScrollView(
      child: Column(
        children: [
          const SizedBox(height: 24),
          // Profile Section (Streamed)
          StreamBuilder<DocumentSnapshot>(
            stream: FirestoreService().getUserProfile(authService.user!.uid),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }
              final data = snapshot.data?.data() as Map<String, dynamic>? ?? {};
              return _buildProfileSection(
                isDark,
                data['fullName'] ?? 'User Name',
                data['jobTitle'] ?? 'Professional Member',
                data['profileImageUrl'],
              );
            },
          ),
          const SizedBox(height: 32),

          // Account Management
          _buildSectionHeader('Account Management'),
          _buildMenuContainer([
            _buildMenuItem(
              icon: Icons.person_outline,
              label: 'Update Profile',
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => const UpdateProfilePage(),
                  ),
                );
              },
            ),
            _buildMenuItem(
              icon: Icons.description_outlined,
              label: 'My CV Documents',
              onTap: () {},
            ),
            _buildMenuItem(
              icon: Icons.payments_outlined,
              label: 'Subscription Plan',
              isLast: true,
              onTap: () {},
            ),
          ], isDark),

          const SizedBox(height: 32),

          // App Settings
          _buildSectionHeader('App Settings'),
          _buildMenuContainer([
            _buildToggleItem(
              icon: Icons.notifications_none,
              label: 'Push Notifications',
              value: _pushNotifications,
              onChanged: (v) => setState(() => _pushNotifications = v),
            ),
            _buildToggleItem(
              icon: isDark ? Icons.dark_mode : Icons.light_mode,
              label: 'Dark Mode',
              value: isDark,
              onChanged: (v) => ThemeManager().toggleTheme(v),
              isLast: true,
            ),
          ], isDark),

          const SizedBox(height: 32),

          // Legal & Support
          _buildSectionHeader('Legal & Support'),
          _buildMenuContainer([
            _buildMenuItem(
              icon: Icons.security_outlined,
              label: 'Privacy Policy',
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => const PrivacyPolicyPage(),
                  ),
                );
              },
              iconColor: AppColors.slate400,
              iconBgColor: isDark
                  ? AppColors.slate800
                  : AppColors.backgroundLight,
            ),
            _buildMenuItem(
              icon: Icons.gavel_outlined,
              label: 'Terms of Service',
              isLast: true,
              onTap: () {},
              iconColor: AppColors.slate400,
              iconBgColor: isDark
                  ? AppColors.slate800
                  : AppColors.backgroundLight,
            ),
          ], isDark),

          const SizedBox(height: 32),

          // Logout Button
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: ElevatedButton(
              onPressed: () =>
                  _showLogoutConfirmation(context, isDark, authService),
              style: ElevatedButton.styleFrom(
                backgroundColor: isDark
                    ? const Color(0xFF450A0A)
                    : const Color(0xFFFEF2F2),
                foregroundColor: Colors.red,
                elevation: 0,
                minimumSize: const Size(double.infinity, 56),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: BorderSide(
                    color: isDark
                        ? const Color(0xFF7F1D1D)
                        : const Color(0xFFFEE2E2),
                  ),
                ),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.logout, size: 20),
                  SizedBox(width: 8),
                  Text('Logout', style: TextStyle(fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'SmartCV Analyzer v2.4.0',
            style: TextStyle(fontSize: 12, color: AppColors.slate400),
          ),
          const SizedBox(height: 120), // Spacer for bottom nav
        ],
      ),
    );
  }

  void _showLogoutConfirmation(
    BuildContext context,
    bool isDark,
    AuthService auth,
  ) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) {
        return Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: isDark ? AppColors.slate900 : Colors.white,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 48,
                height: 6,
                decoration: BoxDecoration(
                  color: isDark ? AppColors.slate700 : AppColors.slate200,
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
              const SizedBox(height: 32),
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  color: Colors.red.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.logout, color: Colors.red, size: 32),
              ),
              const SizedBox(height: 24),
              const Text(
                'Logout Confirmation',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              const Text(
                'Are you sure you want to log out of SmartCV Analyzer?',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 15,
                  color: AppColors.slate500,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 32),
              Column(
                children: [
                  ElevatedButton(
                    onPressed: () async {
                      await auth.signOut();
                      if (mounted) {
                        Navigator.of(context).pushAndRemoveUntil(
                          MaterialPageRoute(
                            builder: (context) => const LoginPage(),
                          ),
                          (route) => false,
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      foregroundColor: Colors.white,
                      minimumSize: const Size(double.infinity, 56),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: const Text(
                      'Logout',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    style: TextButton.styleFrom(
                      backgroundColor: isDark
                          ? AppColors.slate800
                          : AppColors.slate100,
                      foregroundColor: isDark
                          ? Colors.white
                          : AppColors.slate900,
                      minimumSize: const Size(double.infinity, 56),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: const Text(
                      'Cancel',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildProfileSection(
    bool isDark,
    String name,
    String title,
    String? imageUrl,
  ) {
    return Column(
      children: [
        Stack(
          children: [
            Container(
              width: 96,
              height: 96,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isDark ? AppColors.slate800 : Colors.white,
                  width: 4,
                ),
              ),
              child: ClipOval(
                child: imageUrl != null
                    ? Image.network(imageUrl, fit: BoxFit.cover)
                    : const Icon(
                        Icons.person,
                        size: 48,
                        color: AppColors.slate400,
                      ),
              ),
            ),
            Positioned(
              bottom: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: isDark ? AppColors.slate800 : Colors.white,
                    width: 2,
                  ),
                ),
                child: const Icon(Icons.edit, color: Colors.white, size: 14),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Text(
          name,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        Text(
          title,
          style: const TextStyle(fontSize: 14, color: AppColors.slate500),
        ),
      ],
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 24, bottom: 8),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          title.toUpperCase(),
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
            color: AppColors.slate500,
          ),
        ),
      ),
    );
  }

  Widget _buildMenuContainer(List<Widget> children, bool isDark) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24),
      decoration: BoxDecoration(
        color: isDark ? AppColors.slate900.withOpacity(0.5) : Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: isDark ? AppColors.slate800 : AppColors.slate100,
        ),
      ),
      child: Column(children: children),
    );
  }

  Widget _buildMenuItem({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    Color? iconColor,
    Color? iconBgColor,
    bool isLast = false,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: isLast
          ? const BorderRadius.vertical(bottom: Radius.circular(24))
          : null,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: iconBgColor ?? AppColors.primary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    icon,
                    color: iconColor ?? AppColors.primary,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(
                    label,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                const Icon(
                  Icons.chevron_right,
                  color: AppColors.slate400,
                  size: 20,
                ),
              ],
            ),
          ),
          if (!isLast)
            Padding(
              padding: const EdgeInsets.only(left: 60),
              child: Divider(
                height: 1,
                color: Theme.of(context).brightness == Brightness.dark
                    ? AppColors.slate800
                    : AppColors.slate100,
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildToggleItem({
    required IconData icon,
    required String label,
    required bool value,
    required ValueChanged<bool> onChanged,
    bool isLast = false,
  }) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: AppColors.primary, size: 20),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  label,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              Switch.adaptive(
                value: value,
                onChanged: onChanged,
                activeColor: AppColors.primary,
              ),
            ],
          ),
        ),
        if (!isLast)
          Padding(
            padding: const EdgeInsets.only(left: 60),
            child: Divider(
              height: 1,
              color: Theme.of(context).brightness == Brightness.dark
                  ? AppColors.slate800
                  : AppColors.slate100,
            ),
          ),
      ],
    );
  }
}
