import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/submit_providers.dart';

class SubmitScreen extends StatefulWidget {
  const SubmitScreen({super.key});

  @override
  State<SubmitScreen> createState() => _SubmitScreenState();
}

class _SubmitScreenState extends State<SubmitScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _githubController = TextEditingController();
  final Color primaryGreen = const Color(0xFF1F4E3B);
  final Color fieldFillColor = const Color(0xFFF0F4F2);

  @override
  void dispose() {
    _nameController.dispose();
    _priceController.dispose();
    _descriptionController.dispose();
    _githubController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    final submissionProvider = Provider.of<SubmissionProvider>(context);
    return Scaffold(
      backgroundColor: primaryGreen, 
      body: SafeArea(
        child: Column(
          children: [
            
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.15),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.arrow_back, color: Colors.white, size: 20),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'FINALISASI',
                        style: TextStyle(color: Colors.amber.shade200, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1),
                      ),
                      const Text(
                        'Submit Tugas Akhir',
                        style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            
            Expanded(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 30),
                      
                      const Text('Data Produk', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF1A362B))),
                      const SizedBox(height: 20),
                      
                      _buildLabelRow(Icons.shopping_bag_outlined, 'Nama Produk'),
                      const SizedBox(height: 8),
                      _buildTextField(controller: _nameController, placeholder: 'cth. Headset Gaming RGB'),
                      const SizedBox(height: 20),
                      _buildLabelRow(Icons.account_balance_wallet_outlined, 'Harga'),
                      const SizedBox(height: 8),
                      _buildTextField(controller: _priceController, placeholder: '0', prefixText: 'Rp  ', keyboardType: TextInputType.number),
                      const SizedBox(height: 20),
                      _buildLabelRow(Icons.description_outlined, 'Deskripsi Produk'),
                      const SizedBox(height: 8),
                      _buildTextField(controller: _descriptionController, placeholder: 'Tuliskan deskripsi lengkap produk...', maxLines: 3),
                      const SizedBox(height: 30),
                      
                      const Text('Repository Tugas', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF1A362B))),
                      const SizedBox(height: 20),
                      
                      _buildLabelRow(Icons.link, 'Link GitHub'),
                      const SizedBox(height: 8),
                      _buildTextField(controller: _githubController, placeholder: 'https://github.com/username/repo'),
                      const SizedBox(height: 20),
                      if (submissionProvider.errorMessage.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 16),
                          child: Text(submissionProvider.errorMessage, style: const TextStyle(color: Colors.red)),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),

      
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        color: Colors.white,
        child: Row(
          children: [
            Expanded(
              flex: 1,
              child: TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Batal', style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              flex: 3,
              child: ElevatedButton.icon(
                onPressed: submissionProvider.isLoading ? null : _handleSubmit,
                icon: const Icon(Icons.send_rounded, color: Colors.white, size: 20),
                label: const Text('Submit Final', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryGreen,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildLabelRow(IconData icon, String label) {
    return Row(
      children: [
        Icon(icon, size: 18, color: primaryGreen),
        const SizedBox(width: 8),
        Text(label, style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: primaryGreen)),
      ],
    );
  }
  
  Widget _buildTextField({
    required TextEditingController controller,
    required String placeholder,
    int maxLines = 1,
    String? prefixText,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        hintText: placeholder,
        hintStyle: const TextStyle(color: Colors.grey, fontSize: 14),
        prefixText: prefixText,
        prefixStyle: TextStyle(color: primaryGreen, fontWeight: FontWeight.bold),
        filled: true,
        fillColor: fieldFillColor,
        contentPadding: const EdgeInsets.all(16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
  
  void _handleSubmit() {
    final name = _nameController.text.trim();
    final priceText = _priceController.text.trim();
    final desc = _descriptionController.text.trim();
    final github = _githubController.text.trim();
    if (name.isEmpty || priceText.isEmpty || desc.isEmpty || github.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Semua kolom wajib diisi!')));
      return;
    }
    if (!github.contains('github.com')) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Link GitHub tidak valid!')));
      return;
    }
    int? price = int.tryParse(priceText);
    if (price == null) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Harga harus berupa angka!')));
      return;
    }
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Konfirmasi Submit', style: TextStyle(fontWeight: FontWeight.bold)),
        content: const Text('Apakah Anda yakin ingin submit tugas ini? Data dan link GitHub akan dikirim ke asisten praktikum.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Periksa Lagi', style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: primaryGreen,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            onPressed: () async {
              
              Navigator.pop(context); 
              Navigator.pop(context); 
              
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Sedang mengirimkan tugas ke asisten praktikum...')),
              );
              
              await Provider.of<SubmissionProvider>(context, listen: false).submitTask(name, price, desc, github);
            },
            child: const Text('Ya, Submit', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}