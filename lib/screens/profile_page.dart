import 'package:flutter/material.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  bool _darkMode = false;
  bool _gpsGranted = false;
  bool _cameraGranted = true;

  bool _acceptedPrivacy = true;

  @override
  Widget build(BuildContext context) {
    final base = Theme.of(context);
    final localTheme = base.copyWith(
      brightness: _darkMode ? Brightness.dark : Brightness.light,
    );

    return Theme(
      data: localTheme,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Profile"),
          backgroundColor: Colors.black87,
          foregroundColor: Colors.white,
          actions: [
            IconButton(
              icon: const Icon(Icons.settings_outlined),
              onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Settings (mock)')),
              ),
            ),
          ],
        ),
        body: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          children: [
            const SizedBox(height: 16),
            const Center(
              child: ProfilePic(image: "https://i.postimg.cc/cCsYDjvj/user-2.png"),
            ),
            const SizedBox(height: 8),
            Text("Annette Black",
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 4),
            Text("@annette.me",
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.black54)),

            const SizedBox(height: 24),
            const Divider(),

            /// Preferences
            const SizedBox(height: 12),
            Card(
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.palette_outlined),
                    title: const Text('Theme'),
                    subtitle: Text(_darkMode ? 'Dark' : 'Light'),
                    trailing: Switch(
                      value: _darkMode,
                      onChanged: (v) => setState(() => _darkMode = v),
                    ),
                  ),
                  const Divider(height: 0),
                  ListTile(
                    leading: const Icon(Icons.edit_outlined),
                    title: const Text('Edit profile'),
                    subtitle: const Text('...'),
                    onTap: () => showDialog(
                      context: context,
                      builder: (_) => AlertDialog(
                        title: const Text('Edit profile'),
                        content: const Text('Mock functionality for now.'),
                        actions: [
                          TextButton(onPressed: () => Navigator.pop(context), child: const Text('OK')),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            ///Permssions
            const SizedBox(height: 12),
            Card(
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.location_on_outlined),
                    title: const Text('Location (GPS)'),
                    subtitle: Text(_gpsGranted ? 'Accepted (mock)' : 'Denied (mock)'),
                    trailing: TextButton(
                      style: TextButton.styleFrom(foregroundColor: Colors.black),
                      onPressed: () {
                        setState(() => _gpsGranted = !_gpsGranted); // mock
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Open settings (mock)')),
                        );
                      },
                      child: const Text('Open settings'),
                    ),
                  ),
                  const Divider(height: 0),
                  ListTile(
                    leading: const Icon(Icons.photo_camera_outlined),
                    title: const Text('Camera'),
                    subtitle: Text(_cameraGranted ? 'Accepted (mock)' : 'Denied (mock)'),
                    trailing: TextButton(
                      style: TextButton.styleFrom(foregroundColor: Colors.black),
                      onPressed: () {
                        setState(() => _cameraGranted = !_cameraGranted); // mock
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Open settings (mock)')),
                        );
                      },
                      child: const Text('Open settings'),
                    ),
                  ),
                ],
              ),
            ),

            /// RGPD & Privacy
            const SizedBox(height: 12),
            Card(
              child: Column(
                children: [
                  ///Route Privacy policy
                  ListTile(
                    leading: const Icon(Icons.privacy_tip_outlined),
                    title: const Text('Privacy policy'),
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const _PrivacyPage()),
                    ),
                  ),
                  const Divider(height: 0),
                  /// Status consent + manage
                  ListTile(
                    leading: Icon(
                      _acceptedPrivacy ? Icons.check_circle_outline : Icons.error_outline,
                      color: _acceptedPrivacy ? Colors.green : Colors.orange,
                    ),
                    title: const Text('Privacy consent'),
                    subtitle: Text(_acceptedPrivacy
                        ? 'Accepted (from onboarding)'
                        : 'Not accepted yet'),
                    trailing: TextButton(
                      style: TextButton.styleFrom(foregroundColor: Colors.black),
                      onPressed: () async {
                        final result = await Navigator.push<bool>(
                          context,
                          MaterialPageRoute(
                            builder: (_) => ConsentManagePage(initialAccepted: _acceptedPrivacy),
                          ),
                        );
                        if (result != null) {
                          setState(() => _acceptedPrivacy = result);
                        }
                      },
                      child: const Text('Manage'),
                    ),
                  ),
                ],
              ),
            ),

            /// Logout
            const SizedBox(height: 24),
            FilledButton.tonal(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Logout (mock)')),
                );
                /// Insérer FirebaseAuth.instance.signOut();
              },
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 14),
                textStyle: const TextStyle(fontWeight: FontWeight.w600),
                backgroundColor: Colors.amber,
              ),
              child: const Text('Logout'),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

class ProfilePic extends StatelessWidget {
  const ProfilePic({
    super.key,
    required this.image,
  });

  final String image;

  @override
  Widget build(BuildContext context) {
    final borderColor =
        Theme.of(context).textTheme.bodyLarge?.color?.withOpacity(0.08) ??
            Colors.black12;
    return Container(
      padding: const EdgeInsets.all(16.0),
      margin: const EdgeInsets.symmetric(vertical: 16.0),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: borderColor),
      ),
      child: Stack(
        alignment: Alignment.bottomRight,
        children: [
          CircleAvatar(radius: 50, backgroundImage: NetworkImage(image)),
          InkWell(
            onTap: () => ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Change photo (mock)')),
            ),
            child: CircleAvatar(
              radius: 13,
              backgroundColor: Theme.of(context).primaryColor,
              child: const Icon(Icons.add, color: Colors.white, size: 20),
            ),
          ),
        ],
      ),
    );
  }
}

/// Page privacy policy
class _PrivacyPage extends StatelessWidget {
  const _PrivacyPage();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Privacy policy')),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(24.0),
          child: Text('Policy content will be defined later.'),
        ),
      ),
    );
  }
}

/// Page mock for consent manage
class ConsentManagePage extends StatefulWidget {
  const ConsentManagePage({super.key, required this.initialAccepted});
  final bool initialAccepted;

  @override
  State<ConsentManagePage> createState() => _ConsentManagePageState();
}

class _ConsentManagePageState extends State<ConsentManagePage> {
  late bool _accepted;

  @override
  void initState() {
    super.initState();
    _accepted = widget.initialAccepted;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Manage consent')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
                  'Here you can review or revoke your consent.',
            ),
            const SizedBox(height: 16),
            SwitchListTile(
              title: const Text('I accept the Privacy Policy'),
              value: _accepted,
              onChanged: (v) => setState(() => _accepted = v),
            ),
            const Spacer(),
            Row(
              children: [
                OutlinedButton(
                  onPressed: () => Navigator.pop(context, widget.initialAccepted),
                  child: const Text('Cancel'),
                ),
                const SizedBox(width: 12),
                FilledButton(
                  onPressed: () => Navigator.pop(context, _accepted),
                  child: const Text('Save'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
