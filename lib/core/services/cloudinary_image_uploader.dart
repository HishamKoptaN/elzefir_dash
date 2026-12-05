import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';
import 'package:injectable/injectable.dart';

import '../config/cloudinary_config.dart';
import 'presigned_image_uploader.dart';

/// يرفع الصورة مباشرة إلى Cloudinary باستخدام unsigned upload preset.
@lazySingleton
class CloudinaryImageUploader {
  CloudinaryImageUploader(@Named('s3Dio') Dio dio) : _dio = dio;

  final Dio _dio;

  Future<UploadedImage> upload({
    required String directory,
    required String fileName,
    required XFile image,
  }) async {
    if (!CloudinaryConfig.isConfigured) {
      throw const FormatException('Cloudinary cloud name is not configured');
    }

    final publicId = '${CloudinaryConfig.folder}/$directory/${_stripExtension(fileName)}';
    final formData = FormData.fromMap({
      'upload_preset': CloudinaryConfig.uploadPreset,
      'public_id': publicId,
      'file': MultipartFile.fromBytes(
        await image.readAsBytes(),
        filename: fileName,
      ),
    });

    final response = await _dio.post<dynamic>(
      CloudinaryConfig.uploadUrl,
      data: formData,
      options: Options(
        contentType: 'multipart/form-data; boundary=${formData.boundary}',
        headers: {'Accept': 'application/json'},
      ),
    );

    final body = _asMap(response.data);
    final secureUrl = body['secure_url']?.toString();
    if (secureUrl == null || secureUrl.isEmpty) {
      throw const FormatException('Cloudinary did not return a secure_url');
    }
    return UploadedImage(
      filePath: '$directory/$fileName',
      publicUrl: secureUrl,
    );
  }

  static String _stripExtension(String name) {
    final dot = name.lastIndexOf('.');
    return dot <= 0 ? name : name.substring(0, dot);
  }

  static Map<String, dynamic> _asMap(dynamic data) {
    if (data is Map<String, dynamic>) return data;
    if (data is String && data.trim().isNotEmpty) {
      final decoded = jsonDecode(data);
      if (decoded is Map<String, dynamic>) return decoded;
    }
    return const {};
  }
}
