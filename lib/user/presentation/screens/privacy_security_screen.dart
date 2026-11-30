
import 'package:flutter/material.dart';

class PrivacySecurityScreen extends StatelessWidget {
  const PrivacySecurityScreen({super.key});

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
          'Privacy & Security',
          style: TextStyle(
            color: _textDark,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: _background,
        elevation: 0,
        iconTheme: const IconThemeData(color: _textDark),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'Account Security',
            style: TextStyle(
              color: _textDark,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: _divider),
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              leading: Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: _primary.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.lock_reset_rounded,
                  color: _primary,
                ),
              ),
              title: const Text(
                'Reset Password',
                style: TextStyle(
                  color: _textDark,
                  fontWeight: FontWeight.w600,
                ),
              ),
              subtitle: const Text(
                'Reset your password from the Login screen.',
                style: TextStyle(
                  color: _textMid,
                  fontSize: 12,
                ),
              ),
              trailing: const Icon(
                Icons.chevron_right_rounded,
                color: _textMid,
              ),
              onTap: () {
                showDialog<void>(
                  context: context,
                  builder: (dialogContext) => AlertDialog(
                    title: const Text('Reset Password'),
                    content: const Text(
                      'Log out of your account and select '
                      '"Forgot Password?" on the Login screen '
                      'to receive a password-reset email.',
                    ),
                    actions: [
                      TextButton(
                        onPressed: () =>
                            Navigator.pop(dialogContext),
                        child: const Text('Got it'),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 28),
          const Text(
            'Privacy',
            style: TextStyle(
              color: _textDark,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: _divider),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.privacy_tip_outlined,
                  color: _primary,
                  size: 28,
                ),
                SizedBox(height: 12),
                Text(
                  'Your Privacy',
                  style: TextStyle(
                    color: _textDark,
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Medivo uses account and appointment information '
                  'to provide healthcare booking services. '
                  'Please keep your login credentials private.',
                  style: TextStyle(
                    color: _textMid,
                    fontSize: 13,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
