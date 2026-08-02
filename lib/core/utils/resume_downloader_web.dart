import 'dart:js_interop';
import 'dart:typed_data';

import 'package:web/web.dart' as web;

/// Web implementation: the same object-URL + anchor click the original
/// `downloadResume()` used.
Future<void> saveAndOpenResume(Uint8List bytes, String fileName) async {
  final blob = web.Blob(
    <JSUint8Array>[bytes.toJS].toJS,
    web.BlobPropertyBag(type: 'application/pdf'),
  );
  final url = web.URL.createObjectURL(blob);

  final anchor = web.document.createElement('a') as web.HTMLAnchorElement
    ..href = url
    ..download = fileName;
  web.document.body!.appendChild(anchor);
  anchor.click();

  await Future<void>.delayed(const Duration(seconds: 1));
  web.URL.revokeObjectURL(url);
  anchor.remove();
}
