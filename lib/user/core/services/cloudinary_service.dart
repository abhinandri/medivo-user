

import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class CloudinaryService {

static const String cloudName = 'dt32inwts';
static const String uploadPreset = 'doctor_certificates_preset';

static Future<String?> uploadProfileImage(File file) async {
  try {
    final uri = Uri.parse(
      "https://api.cloudinary.com/v1_1/$cloudName/image/upload",
    );

    final request = http.MultipartRequest('POST', uri);

    request.fields['upload_preset'] = uploadPreset;
    request.fields['folder'] = 'user_profiles';

    request.files.add(
      await http.MultipartFile.fromPath(
        'file',
        file.path,
      ),
    );

    final response = await request.send();
    final resBody = await response.stream.bytesToString();

    if (response.statusCode == 200) {
      final data = json.decode(resBody);
      return data['secure_url'];
    } else {
      debugPrint('❌ Image upload failed: $resBody');
      return null;
    }
  } catch (e) {
    debugPrint('❌ Image upload exception: $e');
    return null;
  }
}

}
