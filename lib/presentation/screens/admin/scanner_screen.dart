import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import '../../../data/services/qr_service.dart';
import '../../../data/models/client_model.dart';

class ScannerScreen extends StatefulWidget {
  const ScannerScreen({super.key});

  @override
  State<ScannerScreen> createState() => _ScannerScreenState();
}

class _ScannerScreenState extends State<ScannerScreen> {
  Client? client;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Scan")),
      body: Column(
        children: [
          Expanded(
            child: MobileScanner(
              onDetect: (barcodeCapture) {
                final List<Barcode> barcodes = barcodeCapture.barcodes;

                for (final barcode in barcodes) {
                  final String? code = barcode.rawValue;

                  if (code != null && code.contains("restaurant://")) {
                    setState(() {
                      client = QRService.parse(code);
                    });
                  }
                }
              },
            ),
          ),

          if (client != null)
            Column(
              children: [
                Text("Ism: ${client!.name}"),
                Text("Yosh: ${client!.age}"),
                Text("Jins: ${client!.gender}"),
                const Text("✅ Bizning mijoz"),
              ],
            )
        ],
      ),
    );
  }
}