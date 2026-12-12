import 'dart:convert';
import 'dart:typed_data';

import 'package:alzefr_dash/core/utils/image_file_extension.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image_picker/image_picker.dart';

/// 1x1 transparent PNG.
final Uint8List _pngBytes = base64Decode(
  'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mP8z8BQDwAEhQGAhKmMIQAAAABJRU5ErkJggg==',
);

void main() {
  group('imageFileExtension', () {
    test('reads it from the file name', () {
      expect(imageFileExtension(XFile('/tmp/harbor/Sea.PNG')), 'png');
    });

    test('falls back to the mime type when the name has no extension', () {
      final webFile = XFile.fromData(_pngBytes, mimeType: 'image/webp');
      expect(imageFileExtension(webFile), 'webp');
    });

    test('reports unknown types instead of guessing', () {
      expect(
        () => imageFileExtension(XFile.fromData(_pngBytes, name: 'blob-42')),
        throwsA(isA<FormatException>()),
      );
    });
  });
}
