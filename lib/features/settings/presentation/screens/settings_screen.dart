import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_firebase_scalable_app/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:flutter_firebase_scalable_app/features/auth/presentation/bloc/auth_bloc_state.dart';
import 'package:flutter_firebase_scalable_app/features/settings/domain/entities/user_profile_entity.dart';
import 'package:flutter_firebase_scalable_app/features/settings/presentation/bloc/profile_bloc.dart';
import 'package:flutter_firebase_scalable_app/features/settings/presentation/bloc/profile_bloc_state.dart';
import 'package:flutter_firebase_scalable_app/features/settings/presentation/theme_cubit.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  @override
  void initState() {
    super.initState();
    final authState = context.read<AuthBloc>().state;
    if (authState is Authenticated) {
      context.read<ProfileBloc>().add(LoadProfile(authState.user.id));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildProfileSection(),
          const Divider(),
          _buildAppearanceSection(),
          const Divider(),
          _buildNotificationSection(),
        ],
      ),
    );
  }

  Widget _buildProfileSection() {
    return BlocBuilder<ProfileBloc, ProfileState>(
      builder: (context, state) {
        if (state is ProfileLoading) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is ProfileLoaded) {
          final profile = state.profile;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Profile',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              ListTile(
                title: Text(profile.displayName ?? 'No Name'),
                subtitle: Text(profile.email),
                leading: const CircleAvatar(child: Icon(Icons.person)),
                trailing: IconButton(
                  icon: const Icon(Icons.edit),
                  onPressed: () => _showEditProfileDialog(profile),
                ),
              ),
            ],
          );
        } else if (state is ProfileError) {
          return Center(child: Text(state.message));
        }
        return const SizedBox.shrink();
      },
    );
  }

  Widget _buildAppearanceSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Appearance',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        BlocBuilder<ThemeCubit, ThemeMode>(
          builder: (context, themeMode) {
            return ListTile(
              title: const Text('Theme Mode'),
              subtitle: Text(themeMode.name.toUpperCase()),
              trailing: Switch(
                value: themeMode == ThemeMode.dark,
                onChanged: (_) => context.read<ThemeCubit>().toggleTheme(),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildNotificationSection() {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Notifications',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 8),
        ListTile(
          title: Text('Push Notifications'),
          subtitle: Text('Manage your preferences'),
          trailing: Icon(Icons.chevron_right),
        ),
      ],
    );
  }

  void _showEditProfileDialog(UserProfileEntity profile) {
    final nameController = TextEditingController(text: profile.displayName);
    final bioController = TextEditingController(text: profile.bio);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Edit Profile'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: 'Name'),
            ),
            TextField(
              controller: bioController,
              decoration: const InputDecoration(labelText: 'Bio'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final updatedProfile = UserProfileEntity(
                id: profile.id,
                email: profile.email,
                displayName: nameController.text,
                bio: bioController.text,
                photoUrl: profile.photoUrl,
              );
              this.context.read<ProfileBloc>().add(
                UpdateProfile(updatedProfile),
              );
              Navigator.pop(context);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }
}
