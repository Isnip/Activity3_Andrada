// Exercise 5: Form with different input types - TextField, Checkbox, and Switch
import 'package:flutter/material.dart';

class ProfileSettingsScreen extends StatefulWidget {
  const ProfileSettingsScreen({super.key});

  @override
  State<ProfileSettingsScreen> createState() => _ProfileSettingsScreenState();
}

class _ProfileSettingsScreenState extends State<ProfileSettingsScreen> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _bioController = TextEditingController();
  
  // Exercise 5: Different input types
  bool _notificationsEnabled = true;
  bool _darkModeEnabled = false;
  bool _locationEnabled = false;
  bool _acceptTerms = false;
  bool _acceptMarketing = false;
  bool _acceptNewsletter = true;

  @override
  void dispose() {
    _usernameController.dispose();
    _bioController.dispose();
    super.dispose();
  }

  void _saveSettings() {
    if (_formKey.currentState!.validate()) {
      if (!_acceptTerms) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Please accept the terms and conditions'),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Settings saved successfully!'),
          backgroundColor: Colors.green,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile Settings'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Icon(
                  Icons.settings,
                  size: 80,
                  color: Theme.of(context).colorScheme.primary,
                ),
                const SizedBox(height: 24),
                Text(
                  'Customize Your Profile',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 32),
                // Exercise 5: TextField input
                TextFormField(
                  controller: _usernameController,
                  decoration: const InputDecoration(
                    labelText: 'Username',
                    hintText: 'Enter your username',
                    prefixIcon: Icon(Icons.person),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter a username';
                    }
                    if (value.length < 3) {
                      return 'Username must be at least 3 characters';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _bioController,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    labelText: 'Bio',
                    hintText: 'Tell us about yourself',
                    prefixIcon: Icon(Icons.description),
                    alignLabelWithHint: true,
                  ),
                ),
                const SizedBox(height: 32),
                Text(
                  'App Preferences',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 16),
                // Exercise 5: Switch inputs
                Card(
                  child: Column(
                    children: [
                      SwitchListTile(
                        title: const Text('Enable Notifications'),
                        subtitle: const Text('Receive order and reservation updates'),
                        value: _notificationsEnabled,
                        onChanged: (bool value) {
                          setState(() {
                            _notificationsEnabled = value;
                          });
                        },
                        secondary: const Icon(Icons.notifications),
                      ),
                      const Divider(height: 1),
                      SwitchListTile(
                        title: const Text('Dark Mode'),
                        subtitle: const Text('Use dark theme'),
                        value: _darkModeEnabled,
                        onChanged: (bool value) {
                          setState(() {
                            _darkModeEnabled = value;
                          });
                        },
                        secondary: const Icon(Icons.dark_mode),
                      ),
                      const Divider(height: 1),
                      SwitchListTile(
                        title: const Text('Location Services'),
                        subtitle: const Text('Find nearby restaurants'),
                        value: _locationEnabled,
                        onChanged: (bool value) {
                          setState(() {
                            _locationEnabled = value;
                          });
                        },
                        secondary: const Icon(Icons.location_on),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  'Privacy & Terms',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 16),
                // Exercise 5: Checkbox inputs
                Card(
                  child: Column(
                    children: [
                      CheckboxListTile(
                        title: const Text('Accept Terms & Conditions'),
                        subtitle: const Text('Required to use the app'),
                        value: _acceptTerms,
                        onChanged: (bool? value) {
                          setState(() {
                            _acceptTerms = value ?? false;
                          });
                        },
                        secondary: const Icon(Icons.gavel),
                        controlAffinity: ListTileControlAffinity.leading,
                      ),
                      const Divider(height: 1),
                      CheckboxListTile(
                        title: const Text('Marketing Communications'),
                        subtitle: const Text('Receive promotional offers'),
                        value: _acceptMarketing,
                        onChanged: (bool? value) {
                          setState(() {
                            _acceptMarketing = value ?? false;
                          });
                        },
                        secondary: const Icon(Icons.campaign),
                        controlAffinity: ListTileControlAffinity.leading,
                      ),
                      const Divider(height: 1),
                      CheckboxListTile(
                        title: const Text('Newsletter Subscription'),
                        subtitle: const Text('Weekly food and recipe updates'),
                        value: _acceptNewsletter,
                        onChanged: (bool? value) {
                          setState(() {
                            _acceptNewsletter = value ?? false;
                          });
                        },
                        secondary: const Icon(Icons.email),
                        controlAffinity: ListTileControlAffinity.leading,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 32),
                ElevatedButton(
                  onPressed: _saveSettings,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Save Settings',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
