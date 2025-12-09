import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../auth/providers/auth_provider.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_theme.dart';

class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    final userAsync = ref.watch(authProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        actions: [
          IconButton(
            onPressed: _showSettings,
            icon: const Icon(Icons.settings),
          ),
        ],
      ),
      body: userAsync.when(
        data: (user) {
          if (user == null) {
            return const Center(child: Text('Please log in'));
          }

          return SingleChildScrollView(
            padding: AppConstants.defaultPadding,
            child: Column(
              children: [
                const SizedBox(height: 32),

                // Profile picture
                _buildProfilePicture(user),

                const SizedBox(height: 24),

                // User info
                _buildUserInfo(user),

                const SizedBox(height: 32),

                // Stats
                _buildStats(),

                const SizedBox(height: 32),

                // Actions
                _buildActions(),
              ],
            ),
          );
        },
        loading: () => const Center(
          child: CircularProgressIndicator(),
        ),
        error: (error, stack) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.error_outline,
                size: 64,
                color: Theme.of(context).colorScheme.error,
              ),
              const SizedBox(height: 16),
              Text(
                'Failed to load profile',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              Text(
                error.toString(),
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Theme.of(context).colorScheme.error,
                    ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfilePicture(user) {
    return GestureDetector(
      onTap: _changeProfilePicture,
      child: Stack(
        children: [
          CircleAvatar(
            radius: 60,
            backgroundColor:
                Theme.of(context).colorScheme.primary.withOpacity(0.1),
            backgroundImage: user.avatarUrl != null
                ? CachedNetworkImageProvider(user.avatarUrl!)
                : null,
            child: user.avatarUrl == null
                ? Icon(
                    Icons.person,
                    size: 60,
                    color: Theme.of(context).colorScheme.primary,
                  )
                : null,
          ),
          Positioned(
            bottom: 0,
            right: 0,
            child: Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.camera_alt,
                color: Colors.white,
                size: 20,
              ),
            ),
          ),
        ],
      ),
    ).animate().scale();
  }

  Widget _buildUserInfo(user) {
    return Card(
      child: Padding(
        padding: AppConstants.defaultPadding,
        child: Column(
          children: [
            // Display name
            ListTile(
              leading: const Icon(Icons.person),
              title: Text(user.displayName),
              subtitle: const Text('Display Name'),
              trailing: IconButton(
                onPressed: () => _editField('display_name', user.displayName),
                icon: const Icon(Icons.edit),
              ),
            ),

            const Divider(),

            // Username
            ListTile(
              leading: const Icon(Icons.alternate_email),
              title: Text(user.username ?? 'Not set'),
              subtitle: const Text('Username'),
              trailing: user.username != null
                  ? IconButton(
                      onPressed: () => _editField('username', user.username!),
                      icon: const Icon(Icons.edit),
                    )
                  : IconButton(
                      onPressed: () => _setUsername(),
                      icon: const Icon(Icons.add),
                    ),
            ),

            const Divider(),

            // Bio
            ListTile(
              leading: const Icon(Icons.info),
              title: Text(user.bio ?? 'No bio'),
              subtitle: const Text('Bio'),
              trailing: IconButton(
                onPressed: () => _editField('bio', user.bio ?? ''),
                icon: const Icon(Icons.edit),
              ),
            ),

            const Divider(),

            // Phone number
            ListTile(
              leading: const Icon(Icons.phone),
              title: Text(user.phoneNumber),
              subtitle: const Text('Phone Number'),
            ),
          ],
        ),
      ),
    ).animate().slideY();
  }

  Widget _buildStats() {
    return Card(
      child: Padding(
        padding: AppConstants.defaultPadding,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildStatItem('Messages', '0'),
            _buildStatItem('Friends', '0'),
            _buildStatItem('Groups', '0'),
          ],
        ),
      ),
    ).animate().slideY(delay: 200.ms);
  }

  Widget _buildStatItem(String label, String value) {
    return Column(
      children: [
        Text(
          value,
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.primary,
              ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color:
                    Theme.of(context).colorScheme.onBackground.withOpacity(0.7),
              ),
        ),
      ],
    );
  }

  Widget _buildActions() {
    return Column(
      children: [
        // Safety number
        Card(
          child: ListTile(
            leading: Icon(
              Icons.security,
              color: Theme.of(context).colorScheme.primary,
            ),
            title: const Text('Safety Number'),
            subtitle: const Text('Verify encryption keys'),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: _showSafetyNumber,
          ),
        ).animate().slideY(delay: 300.ms),

        const SizedBox(height: 16),

        // Privacy settings
        Card(
          child: ListTile(
            leading: Icon(
              Icons.privacy_tip,
              color: Theme.of(context).colorScheme.primary,
            ),
            title: const Text('Privacy Settings'),
            subtitle: const Text('Manage your privacy preferences'),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: _showPrivacySettings,
          ),
        ).animate().slideY(delay: 400.ms),

        const SizedBox(height: 16),

        // Logout
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: _logout,
            style: ElevatedButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
            child: const Text('Logout'),
          ),
        ).animate().slideY(delay: 500.ms),
      ],
    );
  }

  void _changeProfilePicture() {
    // TODO: Implement profile picture change
  }

  void _editField(String field, String currentValue) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Edit ${field.replaceAll('_', ' ')}'),
        content: TextField(
          controller: TextEditingController(text: currentValue),
          decoration: InputDecoration(
            labelText: field.replaceAll('_', ' '),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppConstants.borderRadius),
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              // TODO: Save field
              Navigator.pop(context);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void _setUsername() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Set Username'),
        content: TextField(
          decoration: InputDecoration(
            labelText: 'Username',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppConstants.borderRadius),
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              // TODO: Save username
              Navigator.pop(context);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void _showSafetyNumber() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Safety Number'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.security,
              size: 64,
              color: Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(height: 16),
            Text(
              'Your safety number allows you to verify the identity of your contacts.',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                '12345 67890 12345 67890 12345 67890', // TODO: Generate actual safety number
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontFamily: 'monospace',
                    ),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
          TextButton(
            onPressed: () {
              // TODO: Copy to clipboard
              Navigator.pop(context);
            },
            child: const Text('Copy'),
          ),
        ],
      ),
    );
  }

  void _showPrivacySettings() {
    // TODO: Navigate to privacy settings
  }

  void _showSettings() {
    // TODO: Navigate to settings
  }

  void _logout() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ref.read(authProvider.notifier).logout();
            },
            style: TextButton.styleFrom(
              foregroundColor: Theme.of(context).colorScheme.error,
            ),
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }
}
