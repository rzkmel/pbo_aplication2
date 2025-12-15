import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../viewmodels/product_viewmodel.dart';

class ProductFormPage extends StatefulWidget {
  const ProductFormPage({super.key});

  @override
  State<ProductFormPage> createState() => _ProductFormPageState();
}

class _ProductFormPageState extends State<ProductFormPage> {
  final _formKey = GlobalKey<FormState>();

  final _name = TextEditingController();
  final _price = TextEditingController();
  final _stock = TextEditingController(text: '0');

  String _type = 'snack';

  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<ProductViewModel>(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7F8),

      // ================= APP BAR =================
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        title: const Text(
          'Tambah Produk',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
      ),

      // ================= BODY =================
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(22),
            boxShadow: const [
              BoxShadow(color: Colors.black12, blurRadius: 10),
            ],
          ),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _label("Nama Produk"),
                _input(
                  controller: _name,
                  hint: "Contoh: Mochi Coklat",
                  validator: (v) => v!.isEmpty ? "Wajib diisi" : null,
                ),

                const SizedBox(height: 16),

                _label("Harga Dasar"),
                _input(
                  controller: _price,
                  hint: "10000",
                  keyboard: TextInputType.number,
                  prefix: const Text("Rp "),
                  validator: (v) =>
                      double.tryParse(v ?? '') == null ? "Angka tidak valid" : null,
                ),

                const SizedBox(height: 16),

                _label("Stok"),
                _input(
                  controller: _stock,
                  keyboard: TextInputType.number,
                  validator: (v) =>
                      int.tryParse(v ?? '') == null ? "Angka tidak valid" : null,
                ),

                const SizedBox(height: 16),

                _label("Jenis Produk"),
                DropdownButtonFormField<String>(
                  value: _type,
                  decoration: _dropdownDecoration(),
                  items: const [
                    DropdownMenuItem(value: 'snack', child: Text('Snack')),
                    DropdownMenuItem(value: 'handmade', child: Text('Handmade')),
                    DropdownMenuItem(value: 'digital', child: Text('Digital')),
                  ],
                  onChanged: (v) => setState(() => _type = v!),
                ),

                const SizedBox(height: 28),

                // ================= SAVE BUTTON =================
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFFFB703),
                      foregroundColor: Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      elevation: 2,
                    ),
                    onPressed: () async {
                      if (!_formKey.currentState!.validate()) return;

                      final map = {
                        'name': _name.text,
                        'type': _type,
                        'base_price': double.parse(_price.text),
                        'stock': int.parse(_stock.text),
                        'category': null,
                      };

                      await vm.add(map);
                      Navigator.pop(context);
                    },
                    child: const Text(
                      "Simpan Produk",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ================= HELPERS =================
  Widget _label(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontWeight: FontWeight.w600,
        fontSize: 13,
      ),
    );
  }

  Widget _input({
    required TextEditingController controller,
    String? hint,
    TextInputType keyboard = TextInputType.text,
    Widget? prefix,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboard,
      validator: validator,
      decoration: InputDecoration(
        hintText: hint,
        prefix: prefix,
        filled: true,
        fillColor: const Color(0xFFF5F7F8),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  InputDecoration _dropdownDecoration() {
    return InputDecoration(
      filled: true,
      fillColor: const Color(0xFFF5F7F8),
      contentPadding:
          const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),
    );
  }
}
