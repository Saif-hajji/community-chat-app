import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import '../providers/group_provider.dart';
import '../models/group_model.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_theme.dart';

class CreateGroupScreen extends ConsumerStatefulWidget {
  const CreateGroupScreen({super.key});

  @override
  ConsumerState<CreateGroupScreen> createState() => _CreateGroupScreenState();
}

class _CreateGroupScreenState extends ConsumerState<CreateGroupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();
  bool _isPublic = false;
  int _maxMembers = 200;
  double _radius = 5.0;
  bool _isLoading = false;
  List<String> _selectedMembers = [];

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Create Group'),
        actions: [
          TextButton(
            onPressed: _isLoading ? null : _createGroup,
            child: const Text('Create'),
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: AppConstants.defaultPadding,
          children: [
            const SizedBox(height: 32),

            // Group Name
            TextFormField(
              controller: _nameController,
              decoration: InputDecoration(
                labelText: 'Group Name',
                prefixIcon: const Icon(Icons.group),
                border: OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(AppConstants.borderRadius),
                ),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Please enter a group name';
                }
                if (value!.length < 3) {
                  return 'Group name must be at least 3 characters';
                }
                return null;
              },
            ),

            const SizedBox(height: 24),

            // Description
            TextFormField(
              controller: _descriptionController,
              maxLines: 3,
              decoration: InputDecoration(
                labelText: 'Description (Optional)',
                prefixIcon: const Icon(Icons.description),
                border: OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(AppConstants.borderRadius),
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Group Type
            SwitchListTile(
              title: const Text('Public Group'),
              subtitle: const Text('Anyone can find and join this group'),
              value: _isPublic,
              onChanged: (value) {
                setState(() {
                  _isPublic = value;
                });
              },
            ),

            if (_isPublic) ...[
              const SizedBox(height: 16),

              // Max Members
              ListTile(
                leading: const Icon(Icons.people),
                title: Text('Max Members: $_maxMembers'),
                trailing: Slider(
                  value: _maxMembers.toDouble(),
                  min: 10,
                  max: 500,
                  divisions: 49,
                  label: '$_maxMembers',
                  onChanged: (value) {
                    setState(() {
                      _maxMembers = value.round();
                    });
                  },
                ),
              ),

              const SizedBox(height: 16),

              // Geographic Radius
              ListTile(
                leading: const Icon(Icons.location_on),
                title: Text('Joining Radius: ${_radius.round()} km'),
                trailing: Slider(
                  value: _radius,
                  min: 1.0,
                  max: 50.0,
                  divisions: 49,
                  label: '${_radius.round()} km',
                  onChanged: (value) {
                    setState(() {
                      _radius = value;
                    });
                  },
                ),
              ),
            ],

            const SizedBox(height: 32),

            // Add Members
            ListTile(
              leading: const Icon(Icons.person_add),
              title: const Text('Add Members'),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: _showMemberSelector,
            ),

            if (_selectedMembers.isNotEmpty) ...[
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Theme.of(context)
                      .colorScheme
                      .primaryContainer
                      .withOpacity(0.1),
                  borderRadius:
                      BorderRadius.circular(AppConstants.borderRadius),
                ),
                child: Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: _selectedMembers.map((member) {
                    return Chip(
                      label: Text(member),
                      onDeleted: () {
                        setState(() {
                          _selectedMembers.remove(member);
                        });
                      },
                    );
                  }).toList(),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Future<void> _createGroup() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      await ref.read(groupsProvider.notifier).createGroup(
            name: _nameController.text.trim(),
            description: _descriptionController.text.trim().isEmpty
                ? null
                : _descriptionController.text.trim(),
            isPublic: _isPublic,
            maxMembers: _maxMembers,
            radius: _isPublic ? _radius : null,
            memberIds: _selectedMembers,
          );

      if (mounted) {
        Navigator.pop(context);
        _showSuccess('Group created successfully');
      }
    } catch (e) {
      _showError('Failed to create group: $e');
    } finally {
      setState(() => _isLoading = false);
    }
  }

  void _showMemberSelector() {
    // TODO: Implement member selection from friends list
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: AppConstants.defaultPadding,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Select Members',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            const Text('Member selection coming soon...'),
          ],
        ),
      ),
    );
  }

  void _showSuccess(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Theme.of(context).colorScheme.primary,
      ),
    );
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Theme.of(context).colorScheme.error,
      ),
    );
  }
}
