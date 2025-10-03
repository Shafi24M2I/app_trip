import 'package:flutter/material.dart';
import 'package:app_trip/widgets/custom_navigation.dart';
import 'package:app_trip/widgets/logo.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  int currentPageIndex = 0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      bottomNavigationBar: CustomNavigation(
        selectedIndex: currentPageIndex,
        onDestinationSelected: (index) {
          setState(() {
            currentPageIndex = index;
          });
        },
      ),

      body: <Widget>[
        /// Homepage
        Column(
          children: [
            Container(
              height: 75,
              color: Colors.orange,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  SizedBox(
                    height: 70,
                    width: 70,
                    child: const Logo(),
                  ),
                  const SizedBox(width: 16),
                  Text(
                    "I love travel",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
              const SizedBox(width: 8),
              const Icon(
                Icons.favorite,
                color: Colors.black87,
              ),
                ],
              ),
            ),
            Expanded(
              child: Card(
                shadowColor: Colors.transparent,
                margin: const EdgeInsets.all(8.0),
                child: SizedBox.expand(
                  child: Center(
                    child: Text('Home', style: theme.textTheme.titleLarge),
                  ),
                ),
              ),
            ),
          ],
        ),

        /// Profil
        Card(
          shadowColor: Colors.transparent,
          margin: const EdgeInsets.all(8.0),
          child: SizedBox.expand(
            child: Center(
              child: Text('Profil', style: theme.textTheme.titleLarge),
            ),
          ),
        ),

        /// S’inscrire
        Card(
          shadowColor: Colors.transparent,
          margin: const EdgeInsets.all(8.0),
          child: SizedBox.expand(
            child: Center(
              child: Text('S’inscrire', style: theme.textTheme.titleLarge),
            ),
          ),
        ),
      ][currentPageIndex],
    );
  }
}
