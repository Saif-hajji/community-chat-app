import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_theme.dart';
import 'data_management_screen.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  bool _isDarkMode = false;
  bool _notificationsEnabled = true;
  bool _soundEnabled = true;
  bool _vibrationEnabled = true;
  String _selectedLanguage = 'English';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: ListView(
        padding: AppConstants.defaultPadding,
        children: [
          // Appearance
          _buildSection(
            title: 'Appearance',
            children: [
              ListTile(
                leading: const Icon(Icons.dark_mode),
                title: const Text('Dark Mode'),
                trailing: Switch(
                  value: _isDarkMode,
                  onChanged: (value) {
                    setState(() {
                      _isDarkMode = value;
                    });
                    // TODO: Apply theme change
                  },
                ),
              ),
              ListTile(
                leading: const Icon(Icons.language),
                title: const Text('Language'),
                subtitle: Text(_selectedLanguage),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: _showLanguageSelector,
              ),
            ],
          ),
          
          const SizedBox(height: 24),
          
          // Notifications
          _buildSection(
            title: 'Notifications',
            children: [
              ListTile(
                leading: const Icon(Icons.notifications),
                title: const Text('Enable Notifications'),
                trailing: Switch(
                  value: _notificationsEnabled,
                  onChanged: (value) {
                    setState(() {
                      _notificationsEnabled = value;
                    });
                    // TODO: Update notification settings
                  },
                ),
              ),
              ListTile(
                leading: const Icon(Icons.volume_up),
                title: const Text('Sound'),
                trailing: Switch(
                  value: _soundEnabled,
                  onChanged: (value) {
                    setState(() {
                      _soundEnabled = value;
                    });
                    // TODO: Update sound settings
                  },
                ),
              ),
              ListTile(
                leading: const Icon(Icons.vibration),
                title: const Text('Vibration'),
                trailing: Switch(
                  value: _vibrationEnabled,
                  onChanged: (value) {
                    setState(() {
                      _vibrationEnabled = value;
                    });
                    // TODO: Update vibration settings
                  },
                ),
              ),
            ],
          ),
          
          const SizedBox(height: 24),
          
          // Privacy & Security
          _buildSection(
            title: 'Privacy & Security',
            children: [
              ListTile(
                leading: const Icon(Icons.lock),
                title: const Text('Change Password'),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: _showChangePassword,
              ),
              ListTile(
                leading: const Icon(Icons.security),
                title: const Text('Two-Factor Authentication'),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: _showTwoFactorAuth,
              ),
              ListTile(
                leading: const Icon(Icons.block),
                title: const Text('Blocked Users'),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: _showBlockedUsers,
              ),
            ],
          ),
          
          const SizedBox(height: 24),
          
          // Data & Storage
          _buildSection(
            title: 'Data & Storage',
            children: [
              ListTile(
                leading: const Icon(Icons.storage),
                title: const Text('Data Management'),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const DataManagementScreen(),
                    ),
                  );
                },
              ),
              ListTile(
                leading: const Icon(Icons.download),
                title: const Text('Download My Data'),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: _downloadMyData,
              ),
              ListTile(
                leading: const Icon(Icons.backup),
                title: const Text('Backup & Restore'),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: _showBackupRestore,
              ),
            ],
          ),
          
          const SizedBox(height: 24),
          
          // About
          _buildSection(
            title: 'About',
            children: [
              ListTile(
                leading: const Icon(Icons.info),
                title: const Text('About'),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: _showAbout,
              ),
              ListTile(
                leading: const Icon(Icons.help),
                title: const Text('Help & Support'),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: _showHelp,
              ),
              ListTile(
                leading: const Icon(Icons.privacy_tip),
                title: const Text('Privacy Policy'),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: _showPrivacyPolicy,
              ),
              ListTile(
                leading: const Icon(Icons.description),
                title: const Text('Terms of Service'),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: _showTermsOfService,
              ),
            ],
          ),
          
          const SizedBox(height: 24),
          
          // Danger Zone
          _buildSection(
            title: 'Danger Zone',
            children: [
              ListTile(
                leading: Icon(
                  Icons.delete_forever,
                  color: Theme.of(context).colorScheme.error,
                ),
                title: Text(
                  'Delete Account',
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.error,
                  ),
                ),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: _showDeleteAccount,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSection({
    required String title,
    required List<Widget> children,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 16, bottom: 8),
          child: Text(
            title,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
        ),
        Card(
          child: Column(
            children: children,
          ),
        ),
      ],
    ).animate().slideY();
  }

  void _showLanguageSelector() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Select Language'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildLanguageOption('English', '🇺🇸'),
            _buildLanguageOption('العربية', '🇹🇳'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
        ],
      ),
    );
  }

  Widget _buildLanguageOption(String language, String flag) {
    return ListTile(
      leading: Text(
        flag,
        style: const TextStyle(fontSize: 24),
      ),
      title: Text(language),
      trailing: _selectedLanguage == language
          ? Icon(
              Icons.check,
              color: Theme.of(context).colorScheme.primary,
            )
          : null,
      onTap: () {
        setState(() {
          _selectedLanguage = language;
        });
        Navigator.pop(context);
        // TODO: Apply language change
      },
    );
  }

  void _showChangePassword() {
    // TODO: Implement change password
  }

  void _showTwoFactorAuth() {
    // TODO: Implement 2FA
  }

  void _showBlockedUsers() {
    // TODO: Show blocked users
  }

  void _showStorageUsage() {
    // TODO: Show storage usage
  }

  void _downloadMyData() {
    // TODO: Download user data
  }

  void _showBackupRestore() {
    // TODO: Show backup/restore options
  }

  void _showAbout() {
    showAboutDialog(
      context: context,
      applicationName: 'Community Messenger',
      applicationVersion: '1.0.0',
      applicationIcon: const Icon(Icons.chat),
      children: [
        const Text('A secure messaging platform for local communities'),
      ],
    );
  }

  void _showHelp() {
    // TODO: Show help & support
  }

  void _showPrivacyPolicy() {
    // TODO: Show privacy policy
  }

  void _showTermsOfService() {
    // TODO: Show terms of service
  }

  void _showDeleteAccount() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Account'),
        content: const Text(
          'Are you sure you want to delete your account? This action cannot be undone and will permanently delete all your messages, contacts, and data.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              // TODO: Delete account
            },
            style: TextButton.styleFrom(
              foregroundColor: Theme.of(context).colorScheme.error,
            ),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }
}