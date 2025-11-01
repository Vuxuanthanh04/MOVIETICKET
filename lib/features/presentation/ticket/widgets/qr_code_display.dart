import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

class QrCodeDisplay extends StatelessWidget {
  final String ticketData;
  const QrCodeDisplay({super.key, required this.ticketData});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: QrImageView(
        data: ticketData,
        version: QrVersions.auto,
        size: 200.0,
        backgroundColor: Colors.white,
      ),
    );
  }
}
