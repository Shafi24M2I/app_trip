import 'package:app_trip/screens/page_detail.dart';
import 'package:app_trip/screens/profile_page.dart';
import 'package:app_trip/screens/signup_page.dart';
import 'package:app_trip/widgets/main_layout.dart';
import 'package:app_trip/widgets/ville_card.dart';
import 'package:flutter/material.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  int currentPageIndex = 0;
  bool isLoading = false;

  final List<_CityInfo> cities = [
    _CityInfo(
      name: 'Paris',
      description: 'Arte, gastronomia e a icônica Torre Eiffel.',
      imageUrl:
      'https://images.unsplash.com/photo-1502602898657-3e91760cbb34?w=1200',
    ),
    _CityInfo(
      name: 'Tokyo',
      description: 'Futurista e tradicional: templos e cultura pop.',
      imageUrl:
      'https://images.unsplash.com/photo-1549693578-d683be217e58?w=1200',
    ),
    _CityInfo(
      name: 'New York',
      description: 'Times Square, Central Park e muita energia.',
      imageUrl:
      'https://images.unsplash.com/photo-1549924231-f129b911e442?w=1200',
    ),
    _CityInfo(
      name: 'Rio de Janeiro',
      description: 'Praias, Pão de Açúcar e Cristo Redentor.',
      imageUrl:
      'https://images.unsplash.com/photo-1509395176047-4a66953fd231?w=1200',
    ),
    _CityInfo(
      name: 'Rome',
      description: 'Coliseu, história e sabores italianos.',
      imageUrl:
      'https://images.unsplash.com/photo-1509537256240-cc5f3673c9ff?w=1200',
    ),
    _CityInfo(
      name: 'Sydney',
      description: 'Opera House, praias e lifestyle australiano.',
      imageUrl:
      'https://images.unsplash.com/photo-1506482913430-8b6d6f3087c1?w=1200',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final pages = [
      _buildHomeContent(),
      const ProfilePage(),
      const SignUpPage(),
    ];

    return MainLayout(
      currentIndex: currentPageIndex,
      onTabSelected: (index) => setState(() => currentPageIndex = index),
      child: pages[currentPageIndex],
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