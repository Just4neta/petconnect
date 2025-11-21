import 'package:flutter/material.dart'; 

class EnterAddressDetailScreen extends StatefulWidget {
  final String initialAddress;
  final bool isEditing;
  final int? addressIndex;

  const EnterAddressDetailScreen({
    super.key,
    required this.initialAddress,
    this.isEditing = false,
    this.addressIndex,
  });

  @override
  State<EnterAddressDetailScreen> createState() => _EnterAddressDetailScreenState();
}

class _EnterAddressDetailScreenState extends State<EnterAddressDetailScreen> {
  final TextEditingController _completeAddressController = TextEditingController();
  final TextEditingController _houseNoController = TextEditingController();
  final TextEditingController _floorController = TextEditingController();
  final TextEditingController _howToReachController = TextEditingController();
  bool _isDefault = false;

  @override
  void initState() {
    super.initState();
    _completeAddressController.text = widget.initialAddress;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.isEditing ? 'Edit Address' : 'Enter Address Detail',
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Your Location
            _buildSectionHeader('Your Location'),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey[300]!),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  const Icon(Icons.location_on, color: Colors.red, size: 20),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      widget.initialAddress,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.grey,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Complete Address
            _buildSectionHeader('Complete address*'),
            _buildTextField(
              controller: _completeAddressController,
              hintText: 'Enter complete address',
            ),
            const SizedBox(height: 20),

            // House No/Flat No/Floor/Building
            _buildSectionHeader('House no./Flat no./Floor/Building*'),
            _buildTextField(
              controller: _houseNoController,
              hintText: 'e.g., Lot 132A, Apartment 15-2',
            ),
            const SizedBox(height: 20),

            // Floor (Optional)
            _buildSectionHeader('Floor (Optional)'),
            _buildTextField(
              controller: _floorController,
              hintText: 'e.g., 15th Floor',
            ),
            const SizedBox(height: 20),

            // How to Reach (Optional)
            _buildSectionHeader('How to reach (Optional)'),
            _buildTextField(
              controller: _howToReachController,
              hintText: 'e.g., Near 7-Eleven, behind the mosque',
              maxLines: 3,
            ),
            const SizedBox(height: 20),

            // Set as Default
            Row(
              children: [
                Checkbox(
                  value: _isDefault,
                  onChanged: (value) {
                    setState(() {
                      _isDefault = value!;
                    });
                  },
                ),
                const Text(
                  'Set as default',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 30),

            // Save Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _saveAddress,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  widget.isEditing ? 'Update Address' : 'Save Address',
                  style: const TextStyle(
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

  Widget _buildSectionHeader(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hintText,
    int maxLines = 1,
  }) {
    return TextField(
      controller: controller,
      maxLines: maxLines,
      decoration: InputDecoration(
        hintText: hintText,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Colors.grey[300]!),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Colors.blue),
        ),
      ),
    );
  }

  void _saveAddress() {
    if (_completeAddressController.text.isEmpty || _houseNoController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please fill in all required fields'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // Here you would typically save to your backend/database
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(widget.isEditing ? 'Address updated!' : 'Address saved!'),
        backgroundColor: Colors.green,
      ),
    );

    Navigator.of(context).pop();
  }

  @override
  void dispose() {
    _completeAddressController.dispose();
    _houseNoController.dispose();
    _floorController.dispose();
    _howToReachController.dispose();
    super.dispose();
  }
}