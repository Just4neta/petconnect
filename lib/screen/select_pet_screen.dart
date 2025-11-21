import 'package:flutter/material.dart';

class SelectPetScreen extends StatefulWidget {
  const SelectPetScreen({super.key});

  @override
  State<SelectPetScreen> createState() => _SelectPetScreenState();
}

class _SelectPetScreenState extends State<SelectPetScreen> {
  String? _selectedPetType;
  final List<Map<String, dynamic>> _pets = [
    {'name': 'Mochi', 'type': 'Asian - Malayan', 'image': ''},
  ];

  final List<Map<String, dynamic>> _petTypes = [
    {'name': 'Cat', 'icon': Icons.pets, 'color': Colors.orange},
    {'name': 'Dog', 'icon': Icons.pets, 'color': Colors.brown},
    {'name': 'Rabbit', 'icon': Icons.pets, 'color': Colors.grey},
    {'name': 'Guinea Pig', 'icon': Icons.pets, 'color': Colors.orange},
    {'name': 'Ferret', 'icon': Icons.pets, 'color': Colors.brown},
    {'name': 'Bird', 'icon': Icons.pets, 'color': Colors.green},
    {'name': 'Dantila', 'icon': Icons.pets, 'color': Colors.purple},
    {'name': 'Athaxe', 'icon': Icons.pets, 'color': Colors.blue},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Select your pets'),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Existing Pets
            _buildExistingPets(),
            const SizedBox(height: 20),
            
            // Add Another Pet
            _buildAddPetButton(),
            const SizedBox(height: 30),
            
            // Pet Type Selection
            _buildPetTypeGrid(),
            const Spacer(),
            
            // Next Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _selectedPetType != null ? () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const PetBreedScreen()),
                  );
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
          ],
        ),
      ),
    );
  }

  Widget _buildExistingPets() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var pet in _pets)
          Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey[300]!),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Container(
                  width: 50,
                  height: 50,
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
                        pet['name'],
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        pet['type'],
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.edit, color: Colors.blue),
                ),
              ],
            ),
          ),
      ],
    );
  }

  Widget _buildAddPetButton() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[300]!, style: BorderStyle.solid),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Icon(Icons.add_circle_outline, color: Colors.grey[500], size: 40),
          const SizedBox(height: 8),
          Text(
            'Add Another Pet',
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Tap here to add pet',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[500],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPetTypeGrid() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Select your pets',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.9,
          ),
          itemCount: _petTypes.length,
          itemBuilder: (context, index) {
            final petType = _petTypes[index];
            final isSelected = _selectedPetType == petType['name'];
            
            return GestureDetector(
              onTap: () {
                setState(() {
                  _selectedPetType = petType['name'];
                });
              },
              child: Container(
                decoration: BoxDecoration(
                  color: isSelected ? Colors.blue[50] : Colors.grey[50],
                  border: Border.all(
                    color: isSelected ? Colors.blue : Colors.grey[300]!,
                    width: isSelected ? 2 : 1,
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      petType['icon'],
                      color: petType['color'],
                      size: 30,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      petType['name'],
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: isSelected ? Colors.blue : Colors.grey[700],
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}

class PetBreedScreen extends StatelessWidget {
  const PetBreedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Select Breed'),
      ),
      body: const Center(
        child: Text('Breed selection screen'),
      ),
    );
  }
}