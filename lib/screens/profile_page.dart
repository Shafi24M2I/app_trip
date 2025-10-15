import 'package:flutter/material.dart';
import '../services/auth_service.dart';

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
    final user = AuthService.instance.currentUser;
    return Theme(
      data: localTheme,
      child: Scaffold(
        body: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          children: <Widget>[
            const SizedBox(height: 16),
            Center(
              child: ProfilePic(
                image:
                    user?.photoURL ??
                    "https://i.postimg.cc/cCsYDjvj/user-2.png",
              ),
            ),
            const SizedBox(height: 8),
            Text(
              user?.displayName ?? user?.email?.split('@').first ?? 'Guest',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 4),
            Text(
              user?.email ?? '',
              textAlign: TextAlign.center,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: Colors.black54),
            ),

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
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text('OK'),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            ///Permissions
            const SizedBox(height: 12),
            Card(
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.location_on_outlined),
                    title: const Text('Location (GPS)'),
                    subtitle: Text(
                      _gpsGranted ? 'Accepted (mock)' : 'Denied (mock)',
                    ),
                    trailing: TextButton(
                      style: TextButton.styleFrom(
                        foregroundColor: Colors.black,
                      ),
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
                    subtitle: Text(
                      _cameraGranted ? 'Accepted (mock)' : 'Denied (mock)',
                    ),
                    trailing: TextButton(
                      style: TextButton.styleFrom(
                        foregroundColor: Colors.black,
                      ),
                      onPressed: () {
                        setState(
                          () => _cameraGranted = !_cameraGranted,
                        ); // mock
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

            /// Logout
            const SizedBox(height: 24),
            FilledButton.tonal(
              onPressed: () async {
                await AuthService.instance.signOut();

                if (context.mounted) {
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    '/login',
                    (route) => false,
                  );
                }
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
              const SnackBar(content: Text('Change photo')),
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
