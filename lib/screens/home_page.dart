import 'package:app_trip/screens/signup_page.dart';
import 'package:flutter/material.dart';
import 'package:app_trip/widgets/custom_navigation.dart';
import 'package:app_trip/widgets/logo.dart';
import 'package:app_trip/screens/page_detail.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  int currentPageIndex = 0;

  /// Liste de villes
  final List<String> entries = <String>[
    'Paris',
    'Tokyo',
    'New York',
    'Rio de Janeiro',
    'Roma',
    'Sydney',
    'Barcelona',
    'Londres',
    'Los Angeles',
    'Dubai',
    'Bangkok',
    'Lisboa',
    'Buenos Aires',
    'Cape Town',
  ];

  final List<int> colorCodes = <int>[600, 500, 400, 300, 200, 100];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      bottomNavigationBar: CustomNavigation(
        selectedIndex: currentPageIndex,
        onDestinationSelected: (index) {
          setState(() => currentPageIndex = index);
        },
      ),
      body: <Widget>[
        Column(
          children: [
            /// Header
            Container(
              height: 75,
              color: Colors.amber,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: const [
                      SizedBox(height: 70, width: 70, child: Logo()),
                      SizedBox(width: 16),
                      Text(
                        "I love travel",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: Colors.black87,
                        ),
                      ),
                      SizedBox(width: 8),
                      Icon(Icons.favorite, color: Colors.black87),
                    ],
                  ),
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        currentPageIndex = 2;
                        Navigator.pushNamed(context, '/login');
                      });
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black87,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    child: const Text(
                      "Login",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Searchbar
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 12, 12, 0),
              child: SearchAnchor(
                builder: (BuildContext context, SearchController controller) {
                  return SearchBar(
                    controller: controller,
                    hintText: "Search...",
                    leading: const Icon(Icons.search),
                    padding: const WidgetStatePropertyAll(
                      EdgeInsets.symmetric(horizontal: 16),
                    ),
                    onTap: controller.openView,
                    onChanged: (_) => controller.openView(),
                    onSubmitted: (text) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Search: $text')),
                      );
                      controller.closeView(text);
                    },
                  );
                },
                suggestionsBuilder: (context, controller) => const <Widget>[],
              ),
            ),
            const SizedBox(height: 14),

            /// Liste de villes
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.all(8),
                itemCount: entries.length,
                itemBuilder: (BuildContext context, int index) {
                  return InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              CardExamplePage(city: entries[index]),
                        ),
                      );
                    },
                    child: Container(
                      height: 50,
                      color:
                          Colors.amber[colorCodes[index % colorCodes.length]],
                      child: Center(
                        child: Text(
                          entries[index],
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  );
                },
                separatorBuilder: (BuildContext context, int index) =>
                    const Divider(height: 1),
              ),
            ),
          ],
        ),

        /// Profile
        Card(
          elevation: 0,
          margin: const EdgeInsets.all(8),
          child: ListTile(
            title: Text('Profile', style: theme.textTheme.titleLarge),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.pushNamed(context, '/profile'),

          ),
        ),

        /// Signup
        Card(
          elevation: 0,
          shadowColor: Colors.transparent,
          margin: const EdgeInsets.all(8.0),
          child: ListTile(
            title: Text('Signup', style: theme.textTheme.titleLarge),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.pushNamed(context, '/signup'),
          ),
        ),
      ][currentPageIndex],
    );
  }
}
