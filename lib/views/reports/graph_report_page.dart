// graph_report_page.dart (FIXED)

import 'package:flutter/material.dart';

class GraphReportPage extends StatelessWidget {
  const GraphReportPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final dummy = [
      {'label': 'Mon', 'value': 100.0},
      {'label': 'Tue', 'value': 150.0},
      {'label': 'Wed', 'value': 80.0},
      {'label': 'Thu', 'value': 200.0},
      {'label': 'Fri', 'value': 120.0},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Graph Report (Placeholder)')),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: dummy
              .map(
                (d) => ListTile(
                  title: Text(d['label'] as String),
                  trailing: Text((d['value'] as double).toString()),
                ),
              )
              .toList(),
        ),
      ),
    );
  }
}
