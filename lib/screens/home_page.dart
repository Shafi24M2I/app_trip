import 'package:app_trip/widgets/custom_navigation.dart';
import 'package:app_trip/widgets/logo.dart';
import 'package:flutter/material.dart';
import 'package:app_trip/services/auth_service.dart';
import 'package:app_trip/screens/page_detail.dart';
import 'package:app_trip/screens/profile_page.dart';
import 'package:app_trip/screens/signup_page.dart';
import 'package:app_trip/widgets/main_layout.dart';
import 'package:app_trip/widgets/ville_card.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  int currentPageIndex = 0;

  bool isLoading = false;

  final user = AuthService.instance.currentUser;

  /// Liste de villes
  final List<_CityInfo> cities = [
    _CityInfo(
      name: 'Paris',
      description: 'Arte, gastronomia e a icônica Torre Eiffel.',
      imageUrl: 'https://images.unsplash.com/photo-1502602898657-3e91760cbb34?auto=format&fit=crop&w=640&q=80',
    ),
    _CityInfo(
      name: 'Tokyo',
      description: 'Futurista e tradicional: templos e cultura pop.',
      imageUrl: 'https://images.unsplash.com/photo-1549693578-d683be217e58?auto=format&fit=crop&w=640&q=80',
    ),
    _CityInfo(
      name: 'New York',
      description: 'Times Square, Central Park e muita energia.',
      imageUrl: 'https://images.unsplash.com/photo-1549924231-f129b911e442?auto=format&fit=crop&w=640&q=80',
    ),
    _CityInfo(
      name: 'Rio de Janeiro',
      description: 'Praias, Pão de Açúcar e Cristo Redentor.',
      imageUrl: 'https://images.unsplash.com/photo-1519125323398-675f0ddb6308?auto=format&fit=crop&w=640&q=80', // ✅ nouvelle image
    ),
    _CityInfo(
      name: 'Sydney',
      description: 'Opera House, praias e lifestyle australiano.',
      imageUrl: 'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?auto=format&fit=crop&w=640&q=80', // ✅ nouvelle image
    ),
    _CityInfo(
      name: 'San Francisco',
      description: 'Golden Gate, colinas e clima descontraído.',
      imageUrl: 'https://images.unsplash.com/photo-1501594907352-04cda38ebc29?auto=format&fit=crop&w=640&q=80',
    ),
    _CityInfo(
      name: 'Bangkok',
      description: 'Templos, mercados e vida noturna vibrante.',
      imageUrl: 'https://images.unsplash.com/photo-1512917774080-9991f1c4c750?auto=format&fit=crop&w=640&q=80', // ✅ nouvelle image
    ),
    _CityInfo(
      name: 'Cape Town',
      description: 'Montanhas, praias e vinhedos.',
      imageUrl: 'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?auto=format&fit=crop&w=640&q=80', // ✅ ok
    ),
    _CityInfo(
      name: 'Singapore',
      description: 'Cidade moderna, jardins e Marina Bay.',
      imageUrl: 'https://images.unsplash.com/photo-1503264116251-35a269479413?auto=format&fit=crop&w=640&q=80',
    ),
    _CityInfo(
      name: 'Los Angeles',
      description: 'Hollywood, praias e lifestyle americano.',
      imageUrl: 'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?auto=format&fit=crop&w=640&q=80',
    ),
    _CityInfo(
      name: 'Seoul',
      description: 'Tecnologia, palácios e cultura pop.',
      imageUrl: 'https://images.unsplash.com/photo-1549693578-d683be217e58?auto=format&fit=crop&w=640&q=80',
    ),
  ];


  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final currentUser = AuthService.instance.currentUser;

    final userName = currentUser?.displayName ??
        currentUser?.email?.split('@').first ??
        'Voyageur';
    final pages = [
      _buildHomeContent(),
      const ProfilePage(),
      const SignUpPage(),
    ];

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
              height: 80,
              color: Colors.amber,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const SizedBox(height: 70, width: 70, child: Logo()),
                      const SizedBox(width: 16),
                      Text(
                        "Bonjour, $userName ",
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                  if (currentUser != null)
                    ElevatedButton.icon(
                      onPressed: () async {
                        await AuthService.instance.signOut();
                        if (mounted) {
                          Navigator.pushNamedAndRemoveUntil(
                              context, '/login', (_) => false);
                        }
                      },
                      icon: const Icon(Icons.logout, size: 18),
                      label: const Text("Logout"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black87,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 10,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                    )
                  else
                    ElevatedButton(
                      onPressed: () {
                        setState(() => currentPageIndex = 2);
                        Navigator.pushNamed(context, '/login');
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

            /// Searchbar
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
                  return Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 560),
                      child: VilleCard(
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
                    ),
                  );
                },
              ),
            ),
          ],
        ),

        /// Profile
        const ProfilePage(),

        /// Signup
        const SignUpPage(),
      ][currentPageIndex],
    );
  }

  Widget _buildHomeContent() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: SearchBar(
            hintText: "Search...",
            leading: const Icon(Icons.search),
            onSubmitted: (text) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Search: $text')),
              );
            },
          ),
        ),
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
              return Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxWidth: 560,
                  ), // 480–600
                  child: VilleCard(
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
                ),
              );
            },
          ),
        ),
      ],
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
