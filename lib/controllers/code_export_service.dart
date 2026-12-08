import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:gal/gal.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

class CodeExportService {
  static Future<File> renderPng(GlobalKey key) async {
    final b = key.currentContext!.findRenderObject() as RenderRepaintBoundary;
    final ui.Image img = await b.toImage(pixelRatio: 4);
    final ByteData? bytes = await img.toByteData(format: ui.ImageByteFormat.png);
    final dir = await getTemporaryDirectory();
    return File('${dir.path}/code_${DateTime.now().millisecondsSinceEpoch}.png')
        .writeAsBytes(bytes!.buffer.asUint8List());
  }

  static Future<void> saveToGallery(GlobalKey key) async => Gal.putImage((await renderPng(key)).path);
  static Future<void> sharePng(GlobalKey key) async => Share.shareXFiles([XFile((await renderPng(key)).path)]);
  static Future<void> copy(String text) => Clipboard.setData(ClipboardData(text: text));
}
