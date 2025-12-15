import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../viewmodels/product_viewmodel.dart';
import '../../viewmodels/sales_viewmodel.dart';
import '../../models/sale.dart';

class RecordSalePage extends StatefulWidget {
  const RecordSalePage({super.key});

  @override
  State<RecordSalePage> createState() => _RecordSalePageState();
}

class _RecordSalePageState extends State<RecordSalePage> {
  int? _productId;
  final _qty = TextEditingController(text: '1');
  final _price = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final pvm = Provider.of<ProductViewModel>(context);
    final svm = Provider.of<SalesViewModel>(context, listen: false);
    final products = pvm.products;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7F8),

      // ================= APP BAR =================
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        centerTitle: true,
        title: const Text(
          'Catat Penjualan',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
      ),

      // ================= BODY =================
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // ================= FORM CARD =================
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: const [
                  BoxShadow(color: Colors.black12, blurRadius: 10),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Detail Penjualan",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 16),

                  // ================= PRODUCT =================
                  DropdownButtonFormField<int>(
                    value: _productId,
                    items: products
                        .map(
                          (p) => DropdownMenuItem<int>(
                            value: p['id'] as int,
                            child: Text(p['name']),
                          ),
                        )
                        .toList(),
                    onChanged: (v) => setState(() => _productId = v),
                    decoration: _inputDecoration("Produk"),
                  ),

                  const SizedBox(height: 16),

                  // ================= QTY =================
                  TextFormField(
                    controller: _qty,
                    keyboardType: TextInputType.number,
                    decoration: _inputDecoration("Jumlah"),
                  ),

                  const SizedBox(height: 16),

                  // ================= PRICE =================
                  TextFormField(
                    controller: _price,
                    keyboardType: TextInputType.number,
                    decoration: _inputDecoration("Harga Jual"),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // ================= BUTTON =================
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFFB703),
                  foregroundColor: Colors.black,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                onPressed: () async {
                  if (_productId == null) return;

                  final sale = Sale(
                    productId: _productId!,
                    quantity: int.parse(_qty.text),
                    price: double.parse(_price.text),
                  );

                  try {
                    await svm.recordSale(sale);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Penjualan berhasil disimpan')),
                    );
                    Navigator.pop(context);
                  } catch (e) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(e.toString())),
                    );
                  }
                },
                child: const Text(
                  "Simpan Penjualan",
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
    );
  }

  // ================= INPUT DECORATION =================
  InputDecoration _inputDecoration(String label) {
    return InputDecoration(
      labelText: label,
      filled: true,
      fillColor: const Color(0xFFF5F7F8),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),
    );
  }
}
