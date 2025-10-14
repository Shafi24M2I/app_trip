import 'package:app_trip/screens/login_page.dart';
import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import 'package:firebase_auth/firebase_auth.dart';

class Logout extends StatelessWidget {
  final _auth = AuthService.instance;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.logout),
      onPressed: () => _auth.signOut(),
    );
  }
}

