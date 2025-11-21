import 'package:flutter/material.dart';

class IDVerificationSelectionScreen extends StatelessWidget {
  const IDVerificationSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.blue),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text(
          'ID Verification',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Color(0xFF2c3e50),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'We need to make sure you are the right person',
              style: TextStyle(
                fontSize: 16,
                color: Color(0xFF7f8c8d),
              ),
            ),
            const SizedBox(height: 30),
            const Text(
              'Select verification type',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Color(0xFF2c3e50),
              ),
            ),
            const SizedBox(height: 20),
            
            // Malaysia Citizen Option
            _buildVerificationCard(
              context,
              'Malaysia Citizen',
              'Verify using MyKad, MyPR or MyTentera',
              Icons.credit_card,
              Colors.blue,
              () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const MalaysiaCitizenVerificationScreen(),
                  ),
                );
              },
            ),
            const SizedBox(height: 16),
            
            // Foreign Passport Option
            _buildVerificationCard(
              context,
              'Foreign Passport',
              'Verify using passport for foreigners',
              Icons.public,
              Colors.green,
              () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const PassportVerificationScreen(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildVerificationCard(
    BuildContext context,
    String title,
    String subtitle,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: color, size: 24),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF2c3e50),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Color(0xFF7f8c8d),
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios, size: 16, color: Color(0xFF7f8c8d)),
            ],
          ),
        ),
      ),
    );
  }
}

class MalaysiaCitizenVerificationScreen extends StatelessWidget {
  const MalaysiaCitizenVerificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Malaysia Citizen Verification'),
      ),
      body: const Center(
        child: Text('Malaysia Citizen Verification Screen'),
      ),
    );
  }
}

class PassportVerificationScreen extends StatelessWidget {
  const PassportVerificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Passport Verification'),
      ),
      body: const Center(
        child: Text('Passport Verification Screen'),
      ),
    );
  }
}