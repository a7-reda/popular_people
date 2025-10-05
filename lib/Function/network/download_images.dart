import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:path/path.dart' as path;
import 'dart:io';
import 'package:popular_people/Resources/constant_of_app.dart';
import 'package:flutter/services.dart';

Future<void> downloadImage(BuildContext context, String url) async {
  try {
    var response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      // حفظ في مجلد Download
      Directory directory = Directory("/storage/emulated/0/Download");
      if (!directory.existsSync()) {
        directory.createSync(recursive: true);
      }

      String fileName = path.basename(url);
      String filePath = path.join(directory.path, fileName);

      File file = File(filePath);
      await file.writeAsBytes(response.bodyBytes);

      // تشغيل Media Scanner عشان يظهر في الملفات والتطبيقات
      const MethodChannel channel =
          MethodChannel('com.example.downloadImage/media_scan');
      try {
        await channel.invokeMethod('scanFile', {'path': filePath});
      } catch (e) {
        print("Media scan failed: $e");
      }

      print('Successfully downloaded image to: $filePath');
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(
        'Image saved in Downloads 📂',
        style: TextStyle(
          color: AppColor.green,
          fontWeight: FontWeight.bold,
          fontSize: 20,
        ),
        textAlign: TextAlign.center,
      )));
    } else {
      print('Failed to download image: ${response.statusCode}');
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(
        'Failed to download image',
        style: TextStyle(
          color: AppColor.red,
          fontWeight: FontWeight.bold,
          fontSize: 20,
        ),
        textAlign: TextAlign.center,
      )));
    }
  } catch (e) {
    print('Error downloading image: $e');
  }
}
