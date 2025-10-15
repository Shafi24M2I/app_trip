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

  /// Collection pour chaque ville
  late final CollectionReference<Map<String, dynamic>> _reviewsRef;

  @override
  void initState() {
    super.initState();
    /// Cache local
    FirebaseFirestore.instance.settings = const Settings(persistenceEnabled: true);
    _reviewsRef = FirebaseFirestore.instance
        .collection('cities')
        .doc(widget.city)
        .collection('reviews');
  }

  Future<void> _submitReview() async {
    String commentaire = _commentController.text.trim();
    if (_rating == 0 || commentaire.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please provide a rating and comment")),
      );
      return;
    }

    try {
      await _reviewsRef.add({
        'rating': _rating,
        'comment': commentaire,
        'timestamp': FieldValue.serverTimestamp(),
      });

      _commentController.clear();
      setState(() => _rating = 0);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Thank you for your feedback!")),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error saving review: $e")),
      );
    }
  }

  String getCityImage(String city) {
    final Map<String, String> cityImages = {
      'Paris': 'https://images.unsplash.com/photo-1502602898657-3e91760cbb34?auto=format&fit=crop&w=640&q=80',
      'Tokyo': 'https://images.unsplash.com/photo-1549693578-d683be217e58?auto=format&fit=crop&w=640&q=80',
      'New York': 'https://images.unsplash.com/photo-1549924231-f129b911e442?auto=format&fit=crop&w=640&q=80',
      'Rio de Janeiro': 'https://images.unsplash.com/photo-1509395176047-4a66953fd231?auto=format&fit=crop&w=640&q=80',
    };

    return cityImages[city] ??
        'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?auto=format&fit=crop&w=640&q=80';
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
        children: [
          Card(
            color: Colors.white,
            margin: const EdgeInsets.all(15),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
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
                    "Discover ${widget.city}!",
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),

                  /// Notes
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

                  /// Commentaires
                  TextField(
                    controller: _commentController,
                    decoration: const InputDecoration(
                      labelText: "Insert a comment",
                      border: OutlineInputBorder(),
                    ),
                    maxLines: 2,
                  ),
                  const SizedBox(height: 10),

                  /// Button send
                  ElevatedButton(
                    onPressed: _submitReview,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.amber,
                      foregroundColor: Colors.black,
                    ),
                    child: const Text("Send"),
                  ),
                ],
              ),
            ),
          ),

          /// Pour montrer les commentaires
          StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
            stream: _reviewsRef.orderBy('timestamp', descending: true).snapshots(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Padding(
                  padding: EdgeInsets.all(16.0),
                  child: CircularProgressIndicator(),
                );
              }

              if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                return const Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Text("No reviews yet."),
                );
              }

              final reviews = snapshot.data!.docs;

              return Column(
                children: [
                  const Text(
                    "User reviews:",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: reviews.length,
                    itemBuilder: (context, index) {
                      final review = reviews[index].data();
                      return ListTile(
                        leading: buildStars(review["rating"], size: 20),
                        title: Text(review["comment"]),
                      );
                    },
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
