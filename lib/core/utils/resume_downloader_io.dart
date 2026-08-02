import 'dart:io';
import 'dart:typed_data';

import 'package:path_provider/path_provider.dart';
import 'package:url_launcher/url_launcher.dart';

/// Native implementation: write the PDF next to the app's documents and open
/// it with the platform viewer.
Future<void> saveAndOpenResume(Uint8List bytes, String fileName) async {
  final directory = await getApplicationDocumentsDirectory();
  final file = File('${directory.path}/$fileName');
  await file.writeAsBytes(bytes, flush: true);
  await launchUrl(Uri.file(file.path), mode: LaunchMode.externalApplication);
}
