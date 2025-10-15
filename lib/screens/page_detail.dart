import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class CardExamplePage extends StatelessWidget {
  final String city;

  const CardExamplePage({super.key, required this.city});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(city)),
      body: Center(
        child: ReviewCard(city: city),
      ),
    );
  }
}

class ReviewCard extends StatefulWidget {
  final String city;

  const ReviewCard({super.key, required this.city});

  @override
  State<ReviewCard> createState() => _ReviewCardState();
}

class _ReviewCardState extends State<ReviewCard> {
  int _rating = 0;
  final TextEditingController _commentController = TextEditingController();
  final List<Map<String, dynamic>> _reviews = [];

  void _submitReview() async {
    String commentaire = _commentController.text.trim();
    if (_rating == 0 || commentaire.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please provide a rating and comment")),
      );
      return;
    }

    FocusScope.of(context).unfocus();

    try {
      await FirebaseFirestore.instance.collection('reviews').add({
        'city': widget.city,
        'rating': _rating,
        'comment': commentaire,
        'timestamp': FieldValue.serverTimestamp(),
      });

      setState(() {
        _reviews.add({"rating": _rating, "comment": commentaire});
        _commentController.clear();
        _rating = 0;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Thank you for your feedback!")),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error saving review: $e")),
      );
    }
  }
  void _loadReviews() async {
    final snapshot = await FirebaseFirestore.instance
        .collection('reviews')
        .where('city', isEqualTo: widget.city)
        .orderBy('timestamp', descending: true)
        .get();

    setState(() {
      _reviews.clear();
      _reviews.addAll(snapshot.docs.map((doc) => doc.data()).toList());
    });
  }

  @override
  void initState() {
    super.initState();
    _loadReviews();
  }


  double _averageRating() {
    if (_reviews.isEmpty) return 0.0;
    double sum = _reviews.fold(0.0, (total, item) => total + item["rating"]);
    return sum / _reviews.length;
  }

  String getCityImage(String city) {
    final Map<String, String> cityImages = {
      'Paris': 'https://images.unsplash.com/photo-1502602898657-3e91760cbb34?crop=entropy&cs=tinysrgb&fit=max&w=640',
      'Tokyo': 'https://images.unsplash.com/photo-1549693578-d683be217e58?crop=entropy&cs=tinysrgb&fit=max&w=640',
      'New York': 'https://images.unsplash.com/photo-1549924231-f129b911e442?crop=entropy&cs=tinysrgb&fit=max&w=640',
      'Rio de Janeiro': 'https://images.unsplash.com/photo-1509395176047-4a66953fd231?crop=entropy&cs=tinysrgb&fit=max&w=640',
      'Rome': 'https://images.unsplash.com/photo-1509537256240-cc5f3673c9ff?crop=entropy&cs=tinysrgb&fit=max&w=640',
      'Sydney': 'https://images.unsplash.com/photo-1506482913430-8b6d6f3087c1?crop=entropy&cs=tinysrgb&fit=max&w=640',
      'Barcelona': 'https://images.unsplash.com/photo-1504198453319-5ce911bafcde?crop=entropy&cs=tinysrgb&fit=max&w=640',
      'London': 'https://images.unsplash.com/photo-1535916707207-2a45a6c4f89e?crop=entropy&cs=tinysrgb&fit=max&w=640',
      'Los Angeles': 'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?crop=entropy&cs=tinysrgb&fit=max&w=640',
      'Dubai': 'https://images.unsplash.com/photo-1504280390367-361c6d9f38b0?crop=entropy&cs=tinysrgb&fit=max&w=640',
      'Bangkok': 'https://images.unsplash.com/photo-1501594907352-04cda38ebc29?crop=entropy&cs=tinysrgb&fit=max&w=640',
      'Lisbon': 'https://images.unsplash.com/photo-1508057198894-247b23fe5ade?crop=entropy&cs=tinysrgb&fit=max&w=640',
      'Buenos Aires': 'https://images.unsplash.com/photo-1516035069371-29a1b2189c82?crop=entropy&cs=tinysrgb&fit=max&w=640',
      'Cape Town': 'https://images.unsplash.com/photo-1506973035872-a4e13bc31439?crop=entropy&cs=tinysrgb&fit=max&w=640'
    };

    return cityImages[city] ??
        'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?crop=entropy&cs=tinysrgb&fit=max&w=640';
  }

  Widget buildStars(int rating, {double size = 20}) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(
        5,
            (i) => Icon(
          i < rating ? Icons.star : Icons.star_border,
          color: Colors.amber,
          size: size,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [ Card(
            color:Colors.white,
            margin: const EdgeInsets.all(15),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15)),
            elevation: 8,
            clipBehavior: Clip.hardEdge,
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: Column(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.network(getCityImage(widget.city)),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    "Discover ${widget.city} !",
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  if (_reviews.isNotEmpty)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        buildStars(_averageRating().round()),
                        const SizedBox(width: 10),
                        Text("${_averageRating().toStringAsFixed(
                            1)} / 5 (${_reviews.length} avis)"),
                      ],
                    ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(5, (index) {
                      return IconButton(
                        icon: Icon(
                          index < _rating ? Icons.star : Icons.star_border,
                          color: Colors.amber,
                        ),
                        onPressed: () {
                          setState(() {
                            _rating = index + 1;
                          });
                        },
                      );
                    }),
                  ),
                  TextField(
                    controller: _commentController,
                    decoration: const InputDecoration(
                      labelText: "Insert a comment",
                      border: OutlineInputBorder(),
                    ),
                    maxLines: 2,
                  ),
                  const SizedBox(height: 10),
                  ElevatedButton(
                    onPressed: _submitReview,
                    style: ElevatedButton.styleFrom(
    backgroundColor: Colors.amber,
    foregroundColor: Colors.black),
                    child: const Text("Send"),
                  ),
    ],
              ),
            ),
        ), if (_reviews.isNotEmpty) ...[
        const Text(
              "Avis des utilisateurs :",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _reviews.length,
              itemBuilder: (context, index) {
                final review = _reviews[index];
                return ListTile(
                  leading: buildStars(review["rating"], size: 20),
                  title: Text(review["comment"]),
                );
              },
            ),
          ],
        ],
      ),
    );
  }
}
