import 'package:app_trip/screens/signup_page.dart';
import 'package:app_trip/widgets/ville_card.dart';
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

  bool isLoading = false;

  /// Liste de villes
  final List<_CityInfo> cities = [
    _CityInfo(
      name: 'Paris',
      description: 'Arte, gastronomia e a icônica Torre Eiffel.',
      imageUrl: 'https://images.unsplash.com/photo-1502602898657-3e91760cbb34?w=1200',
    ),
    _CityInfo(
      name: 'Tokyo',
      description: 'Futurista e tradicional: templos e cultura pop.',
      imageUrl: 'https://images.unsplash.com/photo-1549693578-d683be217e58?w=1200',
    ),
    _CityInfo(
      name: 'New York',
      description: 'Times Square, Central Park e muita energia.',
      imageUrl: 'https://images.unsplash.com/photo-1549924231-f129b911e442?w=1200',
    ),
    _CityInfo(
      name: 'Rio de Janeiro',
      description: 'Praias, Pão de Açúcar e Cristo Redentor.',
      imageUrl: 'https://images.unsplash.com/photo-1509395176047-4a66953fd231?w=1200',
    ),
    _CityInfo(
      name: 'Rome',
      description: 'Coliseu, história e sabores italianos.',
      imageUrl: 'https://images.unsplash.com/photo-1509537256240-cc5f3673c9ff?w=1200',
    ),
    _CityInfo(
      name: 'Sydney',
      description: 'Opera House, praias e lifestyle australiano.',
      imageUrl: 'https://images.unsplash.com/photo-1506482913430-8b6d6f3087c1?w=1200',
    ),
  ];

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
                padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
                itemCount: isLoading ? 5 : cities.length,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  if (isLoading) {
                    return const BigCityCardSkeleton();
                  }
                  final city = cities[index];
                  return
                    Center(
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 560), // 480–600
                          child:
                          VilleCard(
                            imageUrl: city.imageUrl,
                            name: city.name,
                            description: city.description,
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => CardExamplePage(city: city.name),
                                ),
                              );
                            },
                          ),
                        )
                    );
                },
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

class _CityInfo {
  final String name;
  final String description;
  final String imageUrl;

  _CityInfo({
    required this.name,
    required this.description,
    required this.imageUrl,
  });
}

