import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../../../data/services/storage_service.dart';
import '../../../data/services/qr_service.dart';

class QRScreen extends StatefulWidget {
  const QRScreen({super.key});

  @override
  State<QRScreen> createState() => _QRScreenState();
}

class _QRScreenState extends State<QRScreen> {
  String qrData = "";

  Future<void> load() async {
    final client = await StorageService.getClient();

    // ❗ null bo‘lsa crash bo‘lmasin
    if (client == null) return;

    qrData = QRService.generate(client);

    if (!mounted) return;
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    load();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("QR Code")),
      body: Center(
        child: qrData.isEmpty
            ? const CircularProgressIndicator() // loading
            : Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: QrImageView(
                  data: qrData,
                  size: 220,
                ),
              ),
      ),
    );
  }
}