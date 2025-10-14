import 'package:flutter/material.dart';
import 'package:app_trip/widgets/custom_navigation.dart';
import 'package:app_trip/widgets/logo.dart';

class MainLayout extends StatelessWidget {
  final Widget child;
  final int currentIndex;
  final ValueChanged<int> onTabSelected;

  const MainLayout({
    super.key,
    required this.child,
    required this.currentIndex,
    required this.onTabSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      /// HEADER
      appBar: AppBar(
        backgroundColor: Colors.amber,
        elevation: 2,
        title: Row(
          children: const [
            SizedBox(height: 45, width: 45, child: Logo()),
            SizedBox(width: 10),
            Text(
              "I love travel",
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
            SizedBox(width: 8),
            Icon(Icons.favorite, color: Colors.black),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pushNamed(context, '/login'),
            child: const Text(
              "Login",
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),

      /// CONTENU SPÉCIFIQUE DE CHAQUE PAGE
      body: child,

      /// FOOTER (Navigation)
      bottomNavigationBar: CustomNavigation(
        selectedIndex: currentIndex,
        onDestinationSelected: onTabSelected,
      ),
    );
  }
}
