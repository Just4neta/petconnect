import 'package:flutter/material.dart';
// Remove the incorrect import

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header with Quote
              _buildQuoteSection(),
              const SizedBox(height: 24),
              
              // Location Section
              _buildLocationSection(context),
              const SizedBox(height: 24),
              
              // Nearby Sitters Header
              _buildSittersHeader(),
              const SizedBox(height: 16),
              
              // Sitters List
              _buildSittersList(),
              const SizedBox(height: 24),
              
              // Pets Community
              _buildPetsCommunity(),
              const SizedBox(height: 24),
              
              // ADD SERVICE REQUEST BUTTON HERE
              _buildServiceRequestButton(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildQuoteSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.blue[50],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '"A dog will teach you unconditional love. If you can have that in your life, things won\'t be too bad."',
            style: TextStyle(
              fontSize: 16,
              fontStyle: FontStyle.italic,
              color: Colors.grey[700],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '— Robert Wagner',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Colors.grey[600],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLocationSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'My Location',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.grey[800],
              ),
            ),
            IconButton(
              onPressed: () {
                Navigator.pushNamed(context, '/my-addresses');
              },
              icon: Icon(Icons.edit_location_alt, color: Colors.blue[600]),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey[300]!),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              Icon(Icons.location_on, color: Colors.red[600]),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  'Lot 132A Jalan Kuala, Klang, 45800, Selangor',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[700],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSittersHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Sitters Nearby',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.grey[800],
          ),
        ),
        Text(
          'See More >',
          style: TextStyle(
            fontSize: 14,
            color: Colors.blue[600],
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildSittersList() {
    final sitters = [
      const PetSitter(
        id: '1',
        name: 'Maisarah Pet Care',
        serviceType: 'Sitting',
        price: 50,
        rating: 4.8,
        reviewCount: 180,
        imageUrl: '',
        distance: 1.2,
      ),
      const PetSitter(
        id: '2',
        name: 'Pew Paradise Pet SL.',
        serviceType: 'Daycare',
        price: 0,
        rating: 4.9,
        reviewCount: 25,
        imageUrl: '',
        distance: 2.1,
      ),
      const PetSitter(
        id: '3',
        name: 'Pet Boarding Ange',
        serviceType: 'Boarding',
        price: 30,
        rating: 4.7,
        reviewCount: 85,
        imageUrl: '',
        distance: 0.8,
      ),
    ];

    return Column(
      children: sitters.map((sitter) => _buildSitterCard(sitter)).toList(),
    );
  }

  Widget _buildSitterCard(PetSitter sitter) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[300]!),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(Icons.pets, color: Colors.grey[500]),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  sitter.name,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  sitter.serviceType,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[600],
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    _buildRatingStars(sitter.rating),
                    const SizedBox(width: 8),
                    Text(
                      '(${sitter.reviewCount})',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[500],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          if (sitter.price > 0)
            Text(
              'MYR ${sitter.price}+',
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildRatingStars(double rating) {
    return Row(
      children: List.generate(5, (index) {
        return Icon(
          Icons.star,
          size: 16,
          color: index < rating.floor() ? Colors.amber : Colors.grey[300],
        );
      }),
    );
  }

  Widget _buildPetsCommunity() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[300]!),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Pets Community',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.grey[800],
            ),
          ),
          Text(
            'See More >',
            style: TextStyle(
              fontSize: 14,
              color: Colors.blue[600],
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildServiceRequestButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {
          Navigator.pushNamed(context, '/service-request');
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.orange,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: const Text(
          'Make Service Request',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}

// Simple PetSitter class definition
class PetSitter {
  final String id;
  final String name;
  final String serviceType;
  final int price;
  final double rating;
  final int reviewCount;
  final String imageUrl;
  final double distance;

  const PetSitter({
    required this.id,
    required this.name,
    required this.serviceType,
    required this.price,
    required this.rating,
    required this.reviewCount,
    required this.imageUrl,
    required this.distance,
  });
}