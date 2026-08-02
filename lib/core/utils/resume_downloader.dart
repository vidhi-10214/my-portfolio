import 'package:flutter/services.dart';

import '../constants/app_assets.dart';
import 'resume_downloader_io.dart'
    if (dart.library.js_interop) 'resume_downloader_web.dart';

/// Delivers the bundled résumé, mirroring the site's blob download.
///
/// On web this triggers a real browser download; on Android, iOS and macOS the
/// PDF is written to disk and handed to the system viewer.
abstract final class ResumeDownloader {
  static Future<void> download() async {
    final bytes = await rootBundle.load(AppAssets.resumePdf);
    await saveAndOpenResume(
      bytes.buffer.asUint8List(),
      AppAssets.resumeFileName,
    );
  }
}
