import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:path_provider/path_provider.dart';

mixin ScreenShotManager {
  Future<String> capture(GlobalKey imageKey) async {
    try {
      final boundary =
          imageKey.currentContext?.findRenderObject() as RenderRepaintBoundary;
      final image = await boundary.toImage(pixelRatio: 3.0);
      final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
      final pngBytes = byteData!.buffer.asUint8List();

      final directory = (await getApplicationDocumentsDirectory()).path;
      final imgPath = '$directory.png';
      final imgFile = File(imgPath);
      await imgFile.writeAsBytes(pngBytes);

      return imgPath;
    } on IOException catch (error) {
      if (kDebugMode) debugPrint('IOException: $error');

      return '';
    } catch (error) {
      if (kDebugMode) debugPrint('Unknown exception: $error');

      return '';
    }
  }
}
