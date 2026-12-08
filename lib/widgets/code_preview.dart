import 'package:barcode_widget/barcode_widget.dart';
import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../core/localization/l10n_ext.dart';
import '../models/code_item_model.dart';

/// Always white background + black code for reliable camera readability.
class CodePreview extends StatelessWidget {
  const CodePreview(
      {super.key, required this.data, required this.format, this.boundaryKey});
  final String data;
  final CodeFormatEnum format;
  final GlobalKey? boundaryKey;
  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      key: boundaryKey,
      child: Container(
        color: Colors.white,
        padding: const EdgeInsets.all(20),
        child: format == CodeFormatEnum.qr
            ? QrImageView(
                data: data,
                size: 240,
                backgroundColor: Colors.white,
                eyeStyle: const QrEyeStyle(
                    color: Colors.black, eyeShape: QrEyeShape.square),
                dataModuleStyle: const QrDataModuleStyle(
                    color: Colors.black,
                    dataModuleShape: QrDataModuleShape.square))
            : BarcodeWidget(
                barcode: Barcode.code128(),
                data: data,
                width: 280,
                height: 110,
                color: Colors.black,
                backgroundColor: Colors.white,
                errorBuilder: (_, __) => SizedBox(
                    width: 240,
                    height: 110,
                    child: Center(
                        child: Text(context.l10n.invalidData,
                            textAlign: TextAlign.center,
                            style: const TextStyle(color: Colors.black))))),
      ),
    );
  }
}
