import 'package:flutter/material.dart';

class ProfilAvatar extends StatelessWidget {
  const ProfilAvatar({
    super.key,
});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(500),
      child: Image(
        height: 75,
        width: 75,
        fit: BoxFit.cover,
        image: AssetImage("logo.png"),
      ),
    );
  }
}