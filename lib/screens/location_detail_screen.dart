import 'package:flutter/material.dart';

class LocationDetailScreen extends StatelessWidget {
  final String title;
  final String image;
  final double rating;
  final String description;

  const LocationDetailScreen({
    super.key,
    required this.title,
    required this.image,
    this.rating = 4.5,
    this.description =
        'Lorem ipsum dolor sit amet, consectetur adipiscing elit. '
        'Sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // ===== APP BAR =====
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Location Detail',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        centerTitle: true,
      ),

      // ===== BODY =====
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _heroImage(),
          const SizedBox(height: 16),
          _titleRow(),
          const SizedBox(height: 8),
          _ratingSection(),
          const SizedBox(height: 12),
          _priceRange(),
          const SizedBox(height: 16),
          _descriptionSection(),
          const SizedBox(height: 24),
          _actionButtons(context),
        ],
      ),
    );
  }

  // ================= HERO IMAGE =================
  Widget _heroImage() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Image.asset(
        image,
        height: 220,
        width: double.infinity,
        fit: BoxFit.cover,
      ),
    );
  }

  // ================= TITLE + WEATHER =================
  Widget _titleRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontFamily: 'Poppins',
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        Row(
          children: const [
            Icon(Icons.cloud, size: 18, color: Colors.grey),
            SizedBox(width: 4),
            Text(
              'Cloudy',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 12,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ],
    );
  }

  // ================= RATING =================
  Widget _ratingSection() {
    return Row(
      children: [
        ...List.generate(
          5,
          (index) => Icon(
            index < rating.floor() ? Icons.star : Icons.star_border,
            color: Colors.amber,
            size: 18,
          ),
        ),
        const SizedBox(width: 8),
        Text(
          rating.toString(),
          style: const TextStyle(
            fontFamily: 'Poppins',
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  // ================= PRICE RANGE =================
  Widget _priceRange() {
    return const Text(
      'Rp.100.000 - Rp.1.000.000',
      style: TextStyle(
        fontFamily: 'Poppins',
        fontWeight: FontWeight.w600,
      ),
    );
  }

  // ================= DESCRIPTION =================
  Widget _descriptionSection() {
    return Text(
      description,
      style: const TextStyle(
        fontFamily: 'Poppins',
        fontSize: 14,
        color: Colors.black87,
        height: 1.5,
      ),
    );
  }

  // ================= BUTTONS =================
  Widget _actionButtons(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton(
            onPressed: () => Navigator.pop(context),
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text(
              'Back',
              style: TextStyle(fontFamily: 'Poppins'),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: ElevatedButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Location added to plan')),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF0096D6),
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text(
              'Add Plan',
              style: TextStyle(
                fontFamily: 'Poppins',
                color: Colors.white,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
