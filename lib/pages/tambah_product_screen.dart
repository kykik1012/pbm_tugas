import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/product_providers.dart';

class TambahProductScreen extends StatefulWidget {
  const TambahProductScreen({super.key});
  @override
  State<TambahProductScreen> createState() => _TambahProductScreenState();
}

class _TambahProductScreenState extends State<TambahProductScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final Color primaryGreen = const Color(0xFF1F4E3B);
  final Color secondaryGreen = const Color(0xFFDCEADD);
  final Color fieldFillColor = const Color(0xFFF0F4F2);
  @override
  void dispose() {
    _nameController.dispose();
    _priceController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final productProvider = Provider.of<ProductProvider>(context);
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
                        'FORMULIR',
                        style: TextStyle(color: Colors.amber.shade200, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1),
                      ),
                      const Text(
                        'Tambah Draft Produk',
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
                      const Text(
                        'Detail Produk',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF1A362B)),
                      ),
                      const SizedBox(height: 25),
                      
                      _buildLabelRow(Icons.local_offer_outlined, 'Nama Produk'),
                      const SizedBox(height: 8),
                      _buildTextField(
                        controller: _nameController,
                        placeholder: 'cth. Headset Gaming RGB',
                        maxLength: 60,
                      ),
                      const SizedBox(height: 20),
                      
                      _buildLabelRow(Icons.account_balance_wallet_outlined, 'Harga'),
                      const SizedBox(height: 8),
                      _buildTextField(
                        controller: _priceController,
                        placeholder: '0',
                        prefixText: 'Rp  ',
                        keyboardType: TextInputType.number,
                      ),
                      const SizedBox(height: 20),
                      
                      _buildLabelRow(Icons.description_outlined, 'Deskripsi Produk'),
                      const SizedBox(height: 8),
                      _buildTextField(
                        controller: _descriptionController,
                        placeholder: 'Tuliskan spesifikasi, kondisi, dan keunggulan...',
                        maxLength: 300,
                        maxLines: 5,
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
                onPressed: productProvider.isLoading ? null : _showConfirmDialog,
                icon: const Icon(Icons.save_as_outlined, color: Colors.white, size: 20),
                label: const Text('Simpan Draft', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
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
    int? maxLength,
    int maxLines = 1,
    String? prefixText,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextFormField(
      controller: controller,
      maxLength: maxLength,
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
        
        counterStyle: const TextStyle(color: Colors.grey, fontSize: 12),
      ),
    );
  }
  
  void _showConfirmDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Simpan Draft', style: TextStyle(fontWeight: FontWeight.bold)),
        content: const Text('Apakah data produk yang dimasukkan sudah benar?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Periksa Lagi')),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: primaryGreen),
            onPressed: () {
              Navigator.pop(context); 
              Navigator.pop(context); 
              
              
              Provider.of<ProductProvider>(context, listen: false).addDraft(
                _nameController.text,
                int.parse(_priceController.text),
                _descriptionController.text,
              );
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Memproses draf produk baru...')),
              );
            },
            child: const Text('Ya, Simpan', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}