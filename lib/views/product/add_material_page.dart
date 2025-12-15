// Placeholder for add_material_page.dart

// Form untuk menambahkan material ke produk (handmade/snack)
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../services/product_service.dart';
import '../../viewmodels/product_viewmodel.dart';

class AddMaterialPage extends StatefulWidget {
  final int productId;
  const AddMaterialPage({required this.productId, Key? key}) : super(key: key);

  @override
  State<AddMaterialPage> createState() => _AddMaterialPageState();
}

class _AddMaterialPageState extends State<AddMaterialPage> {
  final _nameCtrl = TextEditingController();
  final _qtyCtrl = TextEditingController(text: '1');
  final _priceCtrl = TextEditingController(text: '0');

  final _service = ProductService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tambah Material')),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            TextField(
              controller: _nameCtrl,
              decoration: const InputDecoration(labelText: 'Nama Material'),
            ),
            TextField(
              controller: _qtyCtrl,
              decoration: const InputDecoration(labelText: 'Jumlah'),
              keyboardType: TextInputType.number,
            ),
            TextField(
              controller: _priceCtrl,
              decoration: const InputDecoration(labelText: 'Harga per unit'),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () async {
                final name = _nameCtrl.text;
                final qty = int.tryParse(_qtyCtrl.text) ?? 1;
                final price = double.tryParse(_priceCtrl.text) ?? 0.0;
                await _service.addMaterial(widget.productId, name, qty, price);
                // reload product list from VM
                await Provider.of<ProductViewModel>(
                  context,
                  listen: false,
                ).load();
                Navigator.pop(context);
              },
              child: const Text('Simpan Material'),
            ),
          ],
        ),
      ),
    );
  }
}
