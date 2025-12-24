import 'dart:typed_data';
import 'dart:ui';

import 'package:bookinzy/models/appointment_model.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'dart:ui' as ui;
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:share_plus/share_plus.dart';
import 'package:printing/printing.dart';

import 'package:pdf/widgets.dart' as pw;

Future<void> captureAndShareWidget(GlobalKey globalKey, AppointmentModel appointment) async {
  try {
    // Capture the widget as an image
    RenderRepaintBoundary boundary = globalKey.currentContext!.findRenderObject() as RenderRepaintBoundary;
    ui.Image image = await boundary.toImage(pixelRatio: 3.0);

    // Convert the image to bytes
    ByteData? byteData = await image.toByteData(format: ui.ImageByteFormat.png);
    Uint8List pngBytes = byteData!.buffer.asUint8List();

    // Save the image to the device
    final tempDir = await getTemporaryDirectory();
    final file = await File('${tempDir.path}/Bookinzy-Invoice-${appointment.id}-${DateFormat('yyyy-MM-dd-hh-mm-a','en').format(DateTime.now())}.png').create();
    await file.writeAsBytes(pngBytes);

    // Share the image
    await Share.shareXFiles([XFile(file.path)], text: 'Bookinzy-Invoice-${appointment.id}-${DateFormat('yyyy-MM-dd-hh-mm-a','en').format(DateTime.now())}');
  } catch (e) {
    print("Error capturing and sharing widget: $e");
  }
}

Future<void> _requestPermission() async {
  if (Platform.isAndroid) {
    PermissionStatus status = await Permission.storage.request();
    if (!status.isGranted) {
      // Permission denied, handle accordingly
      print("Permission denied");
      return;
    }
  }
}

Future<void> captureAndSaveWidget(GlobalKey globalKey, AppointmentModel appointment) async {
  try {
    // Request storage permission
    await _requestPermission();

    // Capture the widget as an image
    RenderRepaintBoundary boundary = globalKey.currentContext!.findRenderObject() as RenderRepaintBoundary;
    ui.Image image = await boundary.toImage(pixelRatio: 3.0);

    // Convert the image to bytes
    ByteData? byteData = await image.toByteData(format: ui.ImageByteFormat.png);
    Uint8List pngBytes = byteData!.buffer.asUint8List();

    // Save the image to the Downloads directory
    if (Platform.isAndroid) {
      final directory = Directory('/storage/emulated/0/Download'); // Downloads directory on Android
      if (!await directory.exists()) {
        await directory.create(recursive: true);
      }
      final file = File('${directory.path}/Bookinzy-Invoice-${appointment.id}-${DateFormat('yyyy-MM-dd-hh-mm-a','en').format(DateTime.now())}.png');
      await file.writeAsBytes(pngBytes);

      // Show a message indicating the image has been saved
      ScaffoldMessenger.of(globalKey.currentContext!).showSnackBar(
        SnackBar(content: Text("Invoice saved to Downloads directory")),
      );
    } else if (Platform.isIOS) {
      // Save to app's documents directory on iOS
      final appDir = await getApplicationDocumentsDirectory();
      final file = File('${appDir.path}/Bookinzy-Invoice-${appointment.id}-${DateFormat('yyyy-MM-dd-hh-mm-a','en').format(DateTime.now())}.png');
      await file.writeAsBytes(pngBytes);

      // You can also share the file on iOS
      await Share.shareXFiles([XFile(file.path)], text: 'Bookinzy-Invoice-${appointment.id}-${DateFormat('yyyy-MM-dd-hh-mm-a','en').format(DateTime.now())}.png');
      ScaffoldMessenger.of(globalKey.currentContext!).showSnackBar(
        SnackBar(content: Text("Invoice saved to app directory")),
      );
    }
  } catch (e) {
    print("Error capturing and saving widget: $e");
  }
}

Future<void> printWidget(GlobalKey globalKey, AppointmentModel appointment) async {
  try {
    // Request storage permission (for Android)
    await _requestPermission();

    // Capture the widget using RepaintBoundary
    RenderRepaintBoundary boundary = globalKey.currentContext!.findRenderObject() as RenderRepaintBoundary;
    var image = await boundary.toImage(pixelRatio: 3.0);

    // Now directly print the widget
    await Printing.layoutPdf(onLayout: ( format) async {
      final pdf = pw.Document();
      final img = await image.toByteData(format: ImageByteFormat.png);

      final imageBytes = img!.buffer.asUint8List();
      final pdfImage = pw.MemoryImage(imageBytes);

      pdf.addPage(
        pw.Page(
          build: (pw.Context context) {
            return pw.Image(pdfImage); // Add the image to the PDF
          },
        ),
      );

      return pdf.save(); // Return the PDF
    });

    print("Widget printed successfully.");
  } catch (e) {
    print("Error printing widget: $e");
  }
}