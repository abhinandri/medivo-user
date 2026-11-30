import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:user_app/user/presentation/screens/privacy_security_screen.dart';
import 'package:user_app/user/presentation/screens/user_login_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  static const Color _primary = Color(0xFF00C2E8);
  static const Color _background = Color(0xFFF4F9FF);
  static const Color _textDark = Color(0xFF0D1B2E);
  static const Color _textMid = Color(0xFF4A6080);
  static const Color _divider = Color(0xFFE4EEF7);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _background,
      appBar: AppBar(
        title: const Text(
          'Settings',
          style: TextStyle(color: _textDark, fontWeight: FontWeight.bold),
        ),
        backgroundColor: _background,
        elevation: 0,
        iconTheme: const IconThemeData(color: _textDark),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _buildSectionTitle('Preferences'),
          const SizedBox(height: 12),
          _buildSettingsCard([
            _SettingsItem(
              icon: Icons.notifications_none_rounded,
              title: 'Notifications',
              subtitle: 'Reminders and updates',
              onTap: () {
                _showComingSoon(context, 'Notifications');
              },
            ),
            _SettingsItem(
              icon: Icons.lock_outline_rounded,
              title: 'Privacy & Security',
              subtitle: 'Password and data',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => PrivacySecurityScreen(),
                  ),
                );
              },
            ),
            // _SettingsItem(
            //   icon: Icons.help_outline_rounded,
            //   title: 'Help & Support',
            //   subtitle: 'FAQs and contact us',
            //   onTap: () {
            //     _showComingSoon(context, 'Help & Support');
            //   },
            //   showDivider: false,
            // ),
          ]),
          const SizedBox(height: 28),
          _buildSectionTitle('About'),
          const SizedBox(height: 12),
          _buildSettingsCard([
            _SettingsItem(
              icon: Icons.info_outline_rounded,
              title: 'About Medivo',
              subtitle: 'App information',
              onTap: () {
                showAboutDialog(
                  context: context,
                  applicationName: 'Medivo',
                  applicationVersion: '1.0.0',
                  applicationLegalese: 'Healthcare appointment app',
                );
              },
              showDivider: false,
            ),
          ]),
          const SizedBox(height: 28),
          _buildSettingsCard([
            _SettingsItem(
              icon: Icons.logout_rounded,
              title: 'Logout',
              subtitle: 'Sign out of your account',
              iconColor: Colors.red,
              titleColor: Colors.red,
              showDivider: false,
              onTap: () async {
                final shouldLogout = await showDialog<bool>(
                  context: context,
                  builder: (dialogContext) => AlertDialog(
                    title: const Text('Logout'),
                    content: const Text('Are you sure you want to logout?'),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(dialogContext, false),
                        child: const Text('Cancel'),
                      ),
                      TextButton(
                        onPressed: () => Navigator.pop(dialogContext, true),
                        child: const Text('Logout'),
                      ),
                    ],
                  ),
                );

                if (shouldLogout != true || !context.mounted) return;

                await FirebaseAuth.instance.signOut();

                if (!context.mounted) return;

                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(
                    builder: (context) => const UserLoginScreen(),
                  ),
                  (route) => false,
                );
              },
            ),
          ]),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        color: _textDark,
        fontSize: 16,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _buildSettingsCard(List<_SettingsItem> items) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _divider),
      ),
      child: Column(
        children: items.map((item) {
          return Column(
            children: [
              ListTile(
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 6,
                ),
                leading: Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: _primary.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(item.icon, color: item.iconColor ?? _primary),
                ),
                title: Text(
                  item.title,
                  style: TextStyle(
                    color: item.titleColor ?? _textDark,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                subtitle: Text(
                  item.subtitle,
                  style: const TextStyle(color: _textMid, fontSize: 12),
                ),
                trailing: const Icon(
                  Icons.chevron_right_rounded,
                  color: _textMid,
                ),
                onTap: item.onTap,
              ),
              if (item.showDivider)
                const Divider(
                  height: 1,
                  indent: 72,
                  endIndent: 16,
                  color: _divider,
                ),
            ],
          );
        }).toList(),
      ),
    );
  }

  void _showComingSoon(BuildContext context, String feature) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$feature functionality will be added next.')),
    );
  }
}

class _SettingsItem {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final bool showDivider;
  final Color? iconColor;
  final Color? titleColor;

  const _SettingsItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.showDivider = true,
    this.iconColor,
    this.titleColor,
  });
}
