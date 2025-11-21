import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class PassportVerificationScreen extends StatefulWidget {
  const PassportVerificationScreen({super.key});

  @override
  State<PassportVerificationScreen> createState() => _PassportVerificationScreenState();
}

class _PassportVerificationScreenState extends State<PassportVerificationScreen> {
  String? _selectedNationality;
  String? _selectedVisaType;
  String? _selectedGender;
  XFile? _uploadedFile;
  
  final List<String> nationalities = [
    'Indonesia', 'Bangladesh', 'Nepal', 'Pakistan', 'India',
    'China', 'Philippines', 'Myanmar', 'Thailand', 'Vietnam'
  ];
  final List<String> visaTypes = ['Student', 'Employment', 'MM2H', 'Other'];
  final List<String> genders = ['Male', 'Female', 'Prefer not to tell'];

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _passportNumberController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.blue),
          onPressed: () => Navigator.of(context).pop(),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Passport Verification',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Color(0xFF2c3e50),
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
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
            const SizedBox(height: 24),
            
            // Passport Form
            _buildCard(
              'Full Name same as Passport',
              [
                _buildTextField('Name', _nameController),
                const SizedBox(height: 16),
                _buildTextField('Passport Number', _passportNumberController),
                const SizedBox(height: 16),
                _buildDropdown('Nationality', _selectedNationality, nationalities, (value) {
                  setState(() => _selectedNationality = value);
                }),
                const SizedBox(height: 16),
                _buildDropdown('Type of Visa', _selectedVisaType, visaTypes, (value) {
                  setState(() => _selectedVisaType = value);
                }),
                const SizedBox(height: 16),
                _buildGenderSection(),
                const SizedBox(height: 16),
                _buildAddressField(),
              ],
            ),
            const SizedBox(height: 16),
            
            // Upload Section
            _buildCard(
              'Upload Documents',
              [
                _buildUploadSection(
                  'Upload Passport photo page',
                  _uploadedFile,
                  onTap: _pickImage,
                ),
              ],
            ),
            const SizedBox(height: 24),
            
            // Submit Button
            _buildSubmitButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildCard(String title, List<Widget> children) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Color(0xFF2c3e50),
              ),
            ),
          ),
          const Divider(height: 1, color: Color(0xFFf0f0f0)),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(children: children),
          ),
        ],
      ),
    );
  }

  Widget _buildTextField(String label, TextEditingController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w500,
            color: Color(0xFF2c3e50),
          ),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: const Color(0xFFe0e0e0)),
            borderRadius: BorderRadius.circular(8),
          ),
          child: TextField(
            controller: controller,
            decoration: InputDecoration(
              hintText: 'Enter $label',
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAddressField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Malaysia Address',
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w500,
            color: Color(0xFF2c3e50),
          ),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: const Color(0xFFe0e0e0)),
            borderRadius: BorderRadius.circular(8),
          ),
          child: TextField(
            controller: _addressController,
            maxLines: 3,
            decoration: const InputDecoration(
              hintText: 'Enter your address in Malaysia',
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDropdown(String label, String? value, List<String> items, ValueChanged<String?> onChanged) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w500,
            color: Color(0xFF2c3e50),
          ),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: const Color(0xFFe0e0e0)),
            borderRadius: BorderRadius.circular(8),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: value,
              isExpanded: true,
              hint: const Text('Please Choose'),
              items: items.map((String item) {
                return DropdownMenuItem<String>(
                  value: item,
                  child: Text(item),
                );
              }).toList(),
              onChanged: onChanged,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildGenderSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Gender',
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w500,
            color: Color(0xFF2c3e50),
          ),
        ),
        const SizedBox(height: 8),
        Column(
          children: genders.map((gender) {
            return RadioListTile<String>(
              title: Text(gender),
              value: gender,
              groupValue: _selectedGender,
              onChanged: (value) {
                setState(() => _selectedGender = value);
              },
              contentPadding: EdgeInsets.zero,
              dense: true,
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildUploadSection(String label, XFile? file, {required VoidCallback onTap}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w500,
            color: Color(0xFF2c3e50),
          ),
        ),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: onTap,
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
            decoration: BoxDecoration(
              border: Border.all(
                color: file != null ? Colors.blue : const Color(0xFFe0e0e0),
                width: 2,
                style: BorderStyle.solid,
              ),
              borderRadius: BorderRadius.circular(8),
              color: file != null ? const Color(0xFFf8fafc) : Colors.white,
            ),
            child: Column(
              children: [
                Icon(
                  file != null ? Icons.check_circle : Icons.cloud_upload,
                  size: 40,
                  color: file != null ? Colors.green : const Color(0xFF7f8c8d),
                ),
                const SizedBox(height: 12),
                Text(
                  file != null ? file.name : 'Tap to upload',
                  style: const TextStyle(
                    color: Color(0xFF7f8c8d),
                    fontSize: 15,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSubmitButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: _submitVerification,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blue,
          padding: const EdgeInsets.symmetric(vertical: 18),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          elevation: 4,
        ),
        child: const Text(
          'Submit Verification',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  Future<void> _pickImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() {
        _uploadedFile = image;
      });
    }
  }

  void _submitVerification() {
    if (_nameController.text.isEmpty || _passportNumberController.text.isEmpty || _selectedNationality == null) {
      _showSnackBar('Please fill all required fields');
      return;
    }
    
    _showSnackBar('Passport verification submitted successfully!');
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _passportNumberController.dispose();
    _addressController.dispose();
    super.dispose();
  }
}