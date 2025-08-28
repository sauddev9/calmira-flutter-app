import 'dart:io';

import 'package:calmira/utils/constants/colors.dart';
import 'package:calmira/widgets/custom_button/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:calmira/controllers/uploads/upload_controller.dart';
import 'package:calmira/Models/upload/upload_model.dart';

class UploadView extends StatelessWidget {
  const UploadView({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.put(UploadController());
    return Scaffold(
      appBar: AppBar(title: const Text('Upload File')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text('Select file (PDF, JPG, PNG - max 10MB):'),
            const SizedBox(height: 12),
            Obx(() {
              return Row(
                children: [
                  Expanded(
                    child: Text(
                      c.fileName.value.isEmpty
                          ? 'No file selected'
                          : c.fileName.value,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 12),
                  outlinedButton(c),
                ],
              );
            }),
            const SizedBox(height: 24),

            Obx(() => CustomButton(
                  text: 'Upload',
                  isLoading: c.isUploading.value,
                  onTap: () async {
                    final res = await c.upload();
                    if (res['success'] == true) {
                      final uploadResponse = res['data'] as UploadResponse;
                      Get.snackbar(
                        'Success',
                        uploadResponse.message,
                        snackPosition: SnackPosition.BOTTOM,
                        backgroundColor: Colors.green.withOpacity(0.1),
                        colorText: Colors.green,
                      );
                    } else {
                      Get.snackbar(
                        'Error',
                        res['error']?.toString() ?? 'Upload failed',
                        snackPosition: SnackPosition.BOTTOM,
                        backgroundColor: Colors.red.withOpacity(0.1),
                        colorText: Colors.red,
                      );
                    }
                  },
                )),

            const SizedBox(height: 24),
            // Show recent uploads
            const Text(
              'Recent Uploads',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: Obx(() {
                if (c.uploads.isEmpty) {
                  return const Center(
                    child: Text('No recent uploads'),
                  );
                }
                return ListView.builder(
                  itemCount: c.uploads.take(5).length,
                  itemBuilder: (context, index) {
                    final upload = c.uploads[index];
                    return Card(
                      margin: const EdgeInsets.only(bottom: 8),
                      child: ListTile(
                        leading: _buildFileIcon(upload),
                        title: Text(
                          upload.originalFilename,
                          style: const TextStyle(fontWeight: FontWeight.w500),
                        ),
                        subtitle: Text(
                          '${upload.fileSizeFormatted}',
                        ),
                      ),
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }

  Widget outlinedButton(controller) {
    return OutlinedButton(
      style: OutlinedButton.styleFrom(
        side: BorderSide(
            color: AppColors.buttonPrimary,
            width: 1.5), // border color & thickness
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8), // rounded corners
        ),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      ),
      onPressed: controller.pickFile,
      child: const Text(
        'Choose File',
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: AppColors.buttonPrimary, // text color
        ),
      ),
    );
  }

  Widget _buildFileIcon(UploadModel upload) {
    IconData iconData;
    Color iconColor;

    if (upload.isImage) {
      iconData = Icons.image;
      iconColor = Colors.green;
    } else if (upload.isPdf) {
      iconData = Icons.picture_as_pdf;
      iconColor = Colors.red;
    } else {
      iconData = Icons.insert_drive_file;
      iconColor = Colors.blue;
    }

    return CircleAvatar(
      backgroundColor: iconColor.withOpacity(0.1),
      child: Icon(iconData, color: iconColor),
    );
  }

  String _formatDate(DateTime? date) {
    if (date == null) return 'Unknown date';
    return '${date.day}/${date.month}/${date.year}';
  }
}
