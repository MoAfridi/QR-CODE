import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_barcode_scanner/flutter_barcode_scanner.dart';

class ScannerQrCode extends StatefulWidget {
  const ScannerQrCode({super.key});

  @override
  State<ScannerQrCode> createState() => _ScannerQrCodeState();
}

class _ScannerQrCodeState extends State<ScannerQrCode> {
  String qrResult = "scanner Data will Apper here";
  Future<void> scanQR() async {
    try{
      final qrCode = await FlutterBarcodeScanner.scanBarcode(
        '#ff6666',
        'Cancel',
        true,
        ScanMode.QR,
      );
      if(!mounted)return;
      setState(() {
        this.qrResult = qrCode.toString();
      });
    } on PlatformException {
      setState(() {
        qrResult = "failed to scan qr code";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Qr Scanner'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 30),
            Text(qrResult, style: const TextStyle(color: Colors.black)),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: scanQR,
              child: const Text("Scan Code"),
            ),
          ],
        ),
      ),
    );
  }
}
