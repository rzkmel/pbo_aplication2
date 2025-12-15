// Placeholder for simulation_page.dart

import 'package:flutter/material.dart';
import '../../viewmodels/simulation_viewmodel.dart';

class SimulationPage extends StatefulWidget {
  @override
  State<SimulationPage> createState() => _SimulationPageState();
}

class _SimulationPageState extends State<SimulationPage> {
  final vm = SimulationViewModel();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Profit Simulation')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(labelText: 'Harga Jual'),
              keyboardType: TextInputType.number,
              onChanged: (v) =>
                  setState(() => vm.price = double.tryParse(v) ?? 0),
            ),
            TextField(
              decoration: InputDecoration(
                labelText: 'Biaya Produksi (per item)',
              ),
              keyboardType: TextInputType.number,
              onChanged: (v) =>
                  setState(() => vm.cost = double.tryParse(v) ?? 0),
            ),
            TextField(
              decoration: InputDecoration(labelText: 'Jumlah Produksi'),
              keyboardType: TextInputType.number,
              onChanged: (v) =>
                  setState(() => vm.quantity = int.tryParse(v) ?? 1),
            ),
            SizedBox(height: 20),
            Text('Pendapatan: ${vm.revenue}'),
            Text('Total Biaya: ${vm.totalCost}'),
            Text('Profit: ${vm.profit}'),
          ],
        ),
      ),
    );
  }
}
