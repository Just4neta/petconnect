import 'package:flutter/material.dart';

class PetBreedScreen extends StatefulWidget {
  const PetBreedScreen({super.key});

  @override
  State<PetBreedScreen> createState() => _PetBreedScreenState();
}

class _PetBreedScreenState extends State<PetBreedScreen> {
  final List<String> _breeds = [
    'Abyssinian', 'Aegean', 'American Bobtail', 'American Curl',
    'American Ringtail', 'American Shorthair', 'American Wirehair',
    'Arabian Mau', 'Asian - Malayan', 'Asian Longhair - Tiffany',
    'Australian Mist', 'Balinese', 'Bambino', 'Bengal'
  ];
  String? _selectedBreed;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('What breed is your pet?'),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search pet breed here',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ),
          
          // Breed List
          Expanded(
            child: ListView.builder(
              itemCount: _breeds.length,
              itemBuilder: (context, index) {
                final breed = _breeds[index];
                final isSelected = _selectedBreed == breed;
                
                return ListTile(
                  title: Text(breed),
                  trailing: isSelected ? const Icon(Icons.check, color: Colors.blue) : null,
                  onTap: () {
                    setState(() {
                      _selectedBreed = breed;
                    });
                  },
                );
              },
            ),
          ),
          
          // Next Button
          Padding(
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _selectedBreed != null ? () {
                  Navigator.pushNamed(context, '/pet-weight');
                } : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'Next',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}